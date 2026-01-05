#!/bin/bash

# Build and test script for TechWareAfrica Admin
# This script performs a complete build and local testing before deployment

set -e  # Exit on any error

echo "=========================================="
echo "TechWareAfrica Admin - Build & Deploy"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Step 1: Check Flutter
echo -e "${BLUE}[1/6]${NC} Checking Flutter installation..."
if ! command -v flutter &> /dev/null; then
    echo -e "${RED}✗ Flutter not found. Please install Flutter.${NC}"
    exit 1
fi
FLUTTER_VERSION=$(flutter --version | head -n 1)
echo -e "${GREEN}✓ $FLUTTER_VERSION${NC}"
echo ""

# Step 2: Clean previous builds
echo -e "${BLUE}[2/6]${NC} Cleaning previous builds..."
flutter clean
rm -rf build/
echo -e "${GREEN}✓ Cleaned${NC}"
echo ""

# Step 3: Get dependencies
echo -e "${BLUE}[3/6]${NC} Getting dependencies..."
flutter pub get
echo -e "${GREEN}✓ Dependencies updated${NC}"
echo ""

# Step 4: Run code generation
echo -e "${BLUE}[4/6]${NC} Running code generation..."
dart run build_runner build --delete-conflicting-outputs
echo -e "${GREEN}✓ Code generation complete${NC}"
echo ""

# Step 5: Analyze code
echo -e "${BLUE}[5/6]${NC} Analyzing code..."
ANALYSIS_RESULT=$(flutter analyze 2>&1 | grep -c "error" || echo "0")
if [ "$ANALYSIS_RESULT" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $ANALYSIS_RESULT errors. Please fix before deployment.${NC}"
    flutter analyze
    exit 1
else
    echo -e "${GREEN}✓ No critical errors${NC}"
fi
echo ""

# Step 6: Build web
echo -e "${BLUE}[6/6]${NC} Building Flutter web (release mode)..."
flutter build web --release

if [ -d "build/web" ]; then
    echo -e "${GREEN}✓ Build successful!${NC}"
    echo ""
    
    # Show build stats
    ARTIFACT_SIZE=$(du -sh build/web/ | cut -f1)
    FILE_COUNT=$(find build/web -type f | wc -l)
    
    echo -e "${GREEN}Build Statistics:${NC}"
    echo "  Build directory: $(pwd)/build/web"
    echo "  Total size: $ARTIFACT_SIZE"
    echo "  Total files: $FILE_COUNT"
    echo ""
    
    echo -e "${GREEN}=========================================="
    echo "Build Complete - Ready for Deployment!"
    echo "==========================================${NC}"
    echo ""
    echo "Next steps:"
    echo "  1. Test locally: flutter run -d chrome"
    echo "  2. Deploy to Netlify: git push origin main"
    echo "  3. Check deployment: https://app.netlify.com"
    echo ""
else
    echo -e "${RED}✗ Build failed. Check errors above.${NC}"
    exit 1
fi
