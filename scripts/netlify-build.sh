#!/bin/bash

# Netlify build script for Flutter web app
# This script sets up Flutter and builds the web version

set -e  # Exit on error

echo "=========================================="
echo "Netlify Flutter Web Build"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check if Flutter is already installed
if ! command -v flutter &> /dev/null; then
    echo -e "${BLUE}[1/6] Installing Flutter...${NC}"
    
    # Create flutter cache directory
    export FLUTTER_ROOT=/tmp/flutter_cache
    mkdir -p $FLUTTER_ROOT
    
    # Install Flutter
    cd $FLUTTER_ROOT
    git clone https://github.com/flutter/flutter.git -b stable .
    export PATH="$FLUTTER_ROOT/bin:$PATH"
    
    # Pre-warm Flutter
    flutter config --enable-web
    flutter precache --web
    
    echo -e "${GREEN}✓ Flutter installed${NC}"
    echo ""
else
    echo -e "${YELLOW}✓ Flutter already available${NC}"
    echo ""
fi

# Verify Flutter
echo -e "${BLUE}[2/6] Verifying Flutter installation...${NC}"
flutter --version
dart --version
echo -e "${GREEN}✓ Verified${NC}"
echo ""

# Navigate to project
echo -e "${BLUE}[3/6] Preparing project...${NC}"
cd /opt/build/repo
ls -la
echo -e "${GREEN}✓ In project directory${NC}"
echo ""

# Get dependencies
echo -e "${BLUE}[4/6] Getting dependencies...${NC}"
flutter pub get
echo -e "${GREEN}✓ Dependencies installed${NC}"
echo ""

# Run code generation
echo -e "${BLUE}[5/6] Running code generation...${NC}"
dart run build_runner build --delete-conflicting-outputs || {
    echo -e "${YELLOW}⚠ Code generation skipped or partial${NC}"
}
echo ""

# Build web
echo -e "${BLUE}[6/6] Building Flutter web (release mode)...${NC}"
flutter build web --release --dart-define=SUPABASE_URL=$SUPABASE_URL --dart-define=SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY
echo -e "${GREEN}✓ Build complete${NC}"
echo ""

# Verify build output
if [ -d "build/web" ]; then
    echo -e "${GREEN}=========================================="
    echo "Build successful!"
    echo "==========================================${NC}"
    echo ""
    echo "Build artifacts:"
    ls -lh build/web/ | head -20
else
    echo -e "${YELLOW}⚠ Warning: build/web directory not found${NC}"
    exit 1
fi
