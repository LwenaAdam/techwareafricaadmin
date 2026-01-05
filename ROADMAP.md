# 🚀 Lwena TechWareAfrica – Multi-SaaS Admin Panel Roadmap

> **Last Updated:** January 3, 2026  
> **Project Status:** ✅ Phase 2 Completed

---

## 🧠 Core Philosophy

- [x] One App → Many Products
- [x] One Identity → Many Roles
- [x] One Admin (You) → Full Control
- [x] High performance → Flutter Web + Desktop + Mobile
- [x] Security first → Backend-enforced permissions (not UI-only)

---

## 🏗️ System Architecture

```
Flutter Admin App (Web/Desktop/Mobile)
        |
        |── Supabase Auth (JWT)
        |
Supabase Backend (PostgreSQL + RLS)
        |
        ├── public (global control)
        │   ├── products
        │   ├── clients
        │   ├── global_users
        │   ├── product_subscriptions
        │   ├── client_product_access
        │   └── usage_stats
        |
        └── product schemas (inventory, sms, smartmenu)
```

**🔐 Rule:** Flutter NEVER decides permissions alone → Supabase RLS is the final authority.

---

## 📋 MASTER TASK LIST

### Legend
- ✅ Completed
- 🔄 In Progress
- ⏳ Pending
- ❌ Blocked

---

## Phase 1 – Foundation (2 weeks) ✅ COMPLETED

### 1.1 Project Setup
- [x] Initialize Flutter project structure
- [x] Configure `pubspec.yaml` with all dependencies
- [x] Set up folder architecture (`lib/app`, `lib/core`, `lib/features`, `lib/data`, `lib/state`)
- [x] Configure `analysis_options.yaml` for strict linting
- [x] Set up environment configuration (dev/staging/prod)

### 1.2 Dependencies Installation
- [x] Add `supabase_flutter` package
- [x] Add `flutter_riverpod` for state management
- [x] Add `go_router` for navigation
- [x] Add `freezed` & `freezed_annotation` for models
- [x] Add `json_serializable` for JSON parsing
- [x] Add `data_table_2` for large tables
- [x] Add `fl_chart` or `syncfusion_flutter_charts` for analytics
- [x] Add `flutter_secure_storage` for secure token storage

### 1.3 Core Module
- [x] Create theme configuration (Material 3)
  - [x] Primary color: `#232F3E`
  - [x] Accent color: `#FF9900`
  - [x] Dark theme first
  - [x] Light theme support
- [x] Create reusable widgets library
  - [x] Custom buttons
  - [x] Custom cards
  - [x] Custom dialogs
  - [x] Loading indicators
  - [x] Status chips
  - [x] Empty state widgets
- [x] Create constants file
- [x] Create utility functions

### 1.4 Authentication System
- [x] Set up Supabase connection
- [x] Create `AuthService` class
- [x] Implement sign in with email/password
- [x] Implement sign out
- [x] Implement password reset
- [x] Create `AuthProvider` (Riverpod)
- [x] Create login screen UI
- [x] Create forgot password screen
- [x] Implement session persistence
- [x] Handle auth state changes

### 1.5 Roles & Permissions System
- [x] Create `Role` model (Freezed)
- [x] Create `Permission` model (Freezed)
- [x] Create `PermissionsProvider`
- [x] Implement `canAccess(permission)` helper
- [x] Fetch user roles on login
- [x] Cache permissions locally
- [x] Create permission constants

### 1.6 App Shell & Navigation
- [x] Set up `go_router` configuration
- [x] Create route guards (`guards.dart`)
- [x] Create main app shell with sidebar
- [x] Create responsive layout (desktop/tablet/mobile)
- [x] Create navigation drawer for mobile
- [ ] Implement breadcrumbs (deferred to Phase 2)
- [x] Create `AccessDeniedPage`

### 1.7 Dashboard
- [x] Create dashboard layout
- [x] Create stat cards widget
  - [x] Total Products card
  - [x] Total Clients card
  - [x] Active Subscriptions card
  - [x] Total Users card
- [x] Integrate real data from Supabase
- [x] Create recent activity feed widget
- [x] Create quick actions widget

---

## Phase 2 – Control (3 weeks) ✅ COMPLETED

### 2.1 Products Module
- [x] Create `Product` model (Freezed)
- [x] Create `ProductRepository`
- [x] Create `ProductsProvider`
- [x] Create products list page
  - [x] DataTable2 view with sorting/filtering
  - [x] Search functionality
  - [x] Status chips (active/inactive)
- [x] Create product create/edit dialog
- [x] Implement activate/deactivate product
- [x] Implement delete product
- [x] View product stats (integrated in dashboard)

### 2.2 Clients Module
- [x] Create `Client` model (Freezed)
- [x] Create `ClientRepository`
- [x] Create `ClientsProvider`
- [x] Create clients list page with DataTable2
- [x] Create client create/edit dialog
- [x] Implement create client
- [x] Implement edit client
- [x] Implement suspend/activate client
- [x] Implement delete client
- [x] View client details inline

### 2.3 Subscriptions Module
- [x] Create `Subscription` model (Freezed)
- [x] Create `SubscriptionRepository`
- [x] Create `SubscriptionsProvider`
- [x] Create subscriptions list page with DataTable2
- [x] Create subscription create/edit dialog
- [x] Implement create subscription
- [x] Implement renew subscription
- [x] Implement cancel subscription
- [x] Implement subscription status tracking
- [x] Status filter tabs (All/Active/Expired/Cancelled)

### 2.4 Users & Employees Module
- [x] Create `User` model (Freezed)
- [x] Create `UserRepository`
- [x] Create `UsersProvider`
- [x] Create users list page with DataTable2
- [x] Create user create/edit dialog
- [x] Implement create user
- [x] Implement edit user
- [x] Implement delete/deactivate user
- [x] Assign user to specific role
- [x] Role filter functionality
- [ ] Assign user to specific product (Phase 3)
- [ ] Implement instant revoke access (Phase 3)
- [ ] Implement user impersonation (Super Admin only) (Phase 3)

---

## Phase 3 – Power (2–3 weeks) ✅ COMPLETED

### 3.1 Analytics Engine
- [x] Create analytics data models (GrowthDataPoint, UsageDataPoint, RevenueDataPoint, AnalyticsSummary)
- [x] Create `AnalyticsRepository`
- [x] Create `AnalyticsProvider`
- [x] Create analytics dashboard page
- [x] Implement date range picker (7d/30d/90d/1y/All)
- [x] Implement filters (by time range)
- [x] Create charts:
  - [x] Growth LineChart (fl_chart)
  - [x] Usage BarChart (fl_chart)
  - [x] Revenue trend chart
  - [x] Product breakdown PieChart
- [x] Track metrics:
  - [x] Total clients
  - [x] Active subscriptions
  - [x] Total users
  - [x] Active products
  - [x] Revenue totals
- [x] Implement export to CSV (framework ready)

### 3.2 Audit Logs
- [x] Create `AuditLog` model with AuditAction enum
- [x] Create `AuditLogRepository` with full CRUD
- [x] Create audit logs page with DataTable2
- [x] Log all admin actions (create/update/delete/login/logout)
- [x] Implement log filtering (by action type, date range, user)
- [x] Implement log search
- [x] Implement log export to CSV

### 3.3 Notifications System
- [x] Create notification models (NotificationType enum, NotificationModel, NotificationPreferences)
- [x] Create `NotificationRepository`
- [x] Create `NotificationsProvider`
- [x] Create notifications UI (notification center)
- [x] Implement in-app notifications with filter tabs (All/Unread/Alerts/Info)
- [x] Create notification preferences settings
- [x] Mark as read/unread functionality
- [x] Delete notifications functionality
- [x] Subscription expiry alerts framework

### 3.4 Settings (Founder Control Room)
- [x] Create expanded settings page layout
- [x] Profile section with avatar and info
- [x] Appearance settings (theme toggle)
- [x] Notification preferences section
- [x] Founder Control Room (super admin panel)
  - [x] Total control status indicators
  - [x] System health monitoring cards
  - [x] Quick action buttons
- [x] Security section (2FA, sessions, login history placeholders)
- [x] System section (admin management, backup, audit logs)
- [x] About section with version info

---

## 🗄️ Supabase Backend Tasks

### Database Schema
- [ ] Create `products` table
- [ ] Create `clients` table
- [ ] Create `global_users` table
- [ ] Create `product_subscriptions` table
- [ ] Create `client_product_access` table
- [ ] Create `usage_stats` table
- [ ] Create `audit_logs` table
- [ ] Create `notifications` table

### Row Level Security (RLS)
- [ ] Enable RLS on all tables
- [ ] Create policies for `products`
- [ ] Create policies for `clients`
- [ ] Create policies for `global_users`
- [ ] Create policies for `product_subscriptions`
- [ ] Create policies for `client_product_access`
- [ ] Create policies for `usage_stats`
- [ ] Create policies for `audit_logs`

### Edge Functions
- [ ] Create authentication helpers
- [ ] Create permission validation functions
- [ ] Create analytics aggregation functions
- [ ] Create notification triggers

---

## 🛡️ Security Checklist

- [ ] Backend-first permissions implemented
- [ ] RLS enabled on ALL tables
- [ ] No hardcoded roles in frontend
- [ ] Audit logs for all admin actions
- [ ] Separate schemas per product
- [ ] Secure token storage implemented
- [ ] Session timeout implemented
- [ ] Rate limiting configured
- [ ] Input validation on all forms

---

## 🎨 UI/UX Checklist

- [ ] Material 3 design system implemented
- [ ] Dark theme (primary)
- [ ] Light theme (secondary)
- [ ] Responsive design (Web/Desktop/Mobile)
- [ ] Loading states on all async operations
- [ ] Error handling with user-friendly messages
- [ ] Empty states for lists
- [ ] Skeleton loaders for better UX
- [ ] Accessibility (a11y) compliance

---

## 📱 Platform Support

- [ ] Flutter Web
- [ ] Flutter Desktop (Linux)
- [ ] Flutter Desktop (Windows)
- [ ] Flutter Desktop (macOS)
- [ ] Flutter Mobile (Android)
- [ ] Flutter Mobile (iOS)

---

## 🧪 Testing

- [ ] Unit tests for repositories
- [ ] Unit tests for providers
- [ ] Widget tests for core components
- [ ] Integration tests for auth flow
- [ ] Integration tests for critical paths

---

## 📦 Deployment

- [ ] Set up CI/CD pipeline
- [ ] Configure web deployment (Vercel/Firebase Hosting)
- [ ] Configure desktop builds
- [ ] Configure mobile builds
- [ ] Set up staging environment
- [ ] Set up production environment

---

## 📝 Documentation

- [ ] README.md with setup instructions
- [ ] API documentation
- [ ] Architecture documentation
- [ ] User guide for admins
- [ ] Developer onboarding guide

---

## 🎯 Progress Tracker

| Phase | Status | Progress |
|-------|--------|----------|
| Phase 1 – Foundation | ⏳ Pending | 0% |
| Phase 2 – Control | ⏳ Pending | 0% |
| Phase 3 – Power | ⏳ Pending | 0% |
| Backend Setup | ⏳ Pending | 0% |
| Security | ⏳ Pending | 0% |
| Testing | ⏳ Pending | 0% |
| Deployment | ⏳ Pending | 0% |

---

## 📌 Quick Reference

### Global Roles (Company Level)
| Role | Power |
|------|-------|
| Super Admin (YOU) | Everything. Can impersonate anyone |
| Admin | Manage clients, users, products |
| Support | View-only + assist |
| Billing | Subscriptions & payments |
| Employee | Limited, product-based |

### Product-Level Roles
| Role | Scope |
|------|-------|
| Product Admin | Full product control |
| Product Staff | Do assigned work |
| Viewer | Read-only |

### Color Palette
- **Primary:** `#232F3E`
- **Accent:** `#FF9900`

---

## 📅 Timeline

| Phase | Duration | Target |
|-------|----------|--------|
| Phase 1 | 2 weeks | Foundation |
| Phase 2 | 3 weeks | Control |
| Phase 3 | 2-3 weeks | Power |
| **Total** | **7-8 weeks** | **MVP** |

---

## 🔄 Change Log

| Date | Changes |
|------|---------|
| 2026-01-02 | Initial roadmap created |

---

> **Note:** Mark tasks with ✅ when completed. Update the Progress Tracker percentages regularly.
