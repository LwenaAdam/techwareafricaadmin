# 🚀 Lwena TechWareAfrica – Multi-SaaS Admin Panel Roadmap

> **Last Updated:** January 2, 2026  
> **Project Status:** � Phase 1 Completed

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

## Phase 2 – Control (3 weeks)

### 2.1 Products Module
- [ ] Create `Product` model (Freezed)
- [ ] Create `ProductRepository`
- [ ] Create `ProductsProvider`
- [ ] Create products list page
  - [ ] Grid view (desktop)
  - [ ] List view (mobile)
  - [ ] Status chips (active/inactive)
- [ ] Create product detail page
- [ ] Implement activate/deactivate product
- [ ] View product stats
- [ ] View product users
- [ ] View product revenue (optional)

### 2.2 Clients Module
- [ ] Create `Client` model (Freezed)
- [ ] Create `ClientRepository`
- [ ] Create `ClientsProvider`
- [ ] Create clients list page with DataTable2
- [ ] Create client detail page
- [ ] Implement create client
- [ ] Implement edit client
- [ ] Implement suspend/activate client
- [ ] Assign products to client
- [ ] View client team members
- [ ] View client usage stats
- [ ] **Power Rule:** Suspended client = auto lock all users

### 2.3 Subscriptions Module
- [ ] Create `Subscription` model (Freezed)
- [ ] Create `SubscriptionRepository`
- [ ] Create `SubscriptionsProvider`
- [ ] Create subscriptions list page
- [ ] Create subscription detail page
- [ ] Implement create subscription
- [ ] Implement renew subscription
- [ ] Implement cancel subscription
- [ ] Implement subscription status tracking
- [ ] Create subscription expiry alerts

### 2.4 Users & Employees Module
- [ ] Create `User` model (Freezed)
- [ ] Create `UserRepository`
- [ ] Create `UsersProvider`
- [ ] Create users list page
- [ ] Create user detail page
- [ ] Implement create user
- [ ] Implement edit user
- [ ] Implement delete/deactivate user
- [ ] Assign user to specific product
- [ ] Assign user to specific role
- [ ] Implement instant revoke access
- [ ] Implement user impersonation (Super Admin only)

---

## Phase 3 – Power (2–3 weeks)

### 3.1 Analytics Engine
- [ ] Create analytics data models
- [ ] Create `AnalyticsRepository`
- [ ] Create `AnalyticsProvider`
- [ ] Create analytics dashboard page
- [ ] Implement date range picker
- [ ] Implement filters (product, client, user)
- [ ] Create charts:
  - [ ] Growth LineChart
  - [ ] Usage BarChart
  - [ ] Revenue chart (optional)
- [ ] Track metrics:
  - [ ] SMS sent
  - [ ] API calls
  - [ ] Orders
  - [ ] Storage usage
  - [ ] Login activity
- [ ] Implement export to CSV
- [ ] Implement export to PDF

### 3.2 Audit Logs
- [ ] Create `AuditLog` model
- [ ] Create `AuditLogRepository`
- [ ] Create audit logs page
- [ ] Log all admin actions
- [ ] Implement log filtering
- [ ] Implement log search
- [ ] Implement log export

### 3.3 Notifications System
- [ ] Create notification models
- [ ] Create `NotificationService`
- [ ] Create notifications UI
- [ ] Implement in-app notifications
- [ ] Implement email notifications (via Supabase Edge Functions)
- [ ] Create notification preferences

### 3.4 Settings (Founder Control Room)
- [ ] Create settings page layout
- [ ] Add/manage admins
- [ ] Platform branding settings
- [ ] API keys management
- [ ] Notification settings
- [ ] Backup settings
- [ ] View audit logs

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
