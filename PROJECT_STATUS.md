# OrbitX Unified Portal - Project Documentation

## 🚀 Overview
OrbitX ek unified ecosystem hai jo do major platforms ko ek saath lata hai:
1. **LMS (Learning Management System)**: Naya Next.js based platform for training & assessments.
2. **OrbitX Transfer (Transfer X)**: Aapka original operational portal jo static HTML/JS par based hai.

---

## 🏗️ Technical Architecture

### 1. Frontend Stack
- **Framework**: Next.js 15+ (Turbopack enabled)
- **Styling**: Tailwind CSS (v4)
- **Animations**: Framer Motion (Micro-interactions & transitions)
- **Icons**: Lucide React
- **Rich Text**: `react-simple-wysiwyg` (React 19 compatible)
- **Theme**: **Deep Charcoal & Action Mint** (#10B981) - High contrast, technical "Cockpit Dense" UI.
- **Global Scale**: 90% (Reduced for professional, minimal feel).

### 2. Backend Stack (Proposed/In-Progress)
- **Platform**: Supabase
- **Database**: PostgreSQL (Relational)
- **Auth**: Supabase Auth (Role-based)
- **Storage**: Supabase Storage (For media/videos)

---

## 🛠️ Project Status & Current Phase

### ✅ Completed UI/UX Overhaul
1. **Branding**: "OrbitX LMS by Mabsood" identity integrated.
2. **Technical UI**: Satoshi & JetBrains Mono fonts for a technical/lab aesthetic.
3. **Sidebar**: Dynamic navigation with active states and hover scaling.
4. **Header**: Professional profile dropdown with role switching (Super Admin to Agent View).
5. **Global Updates**: Restored and functional. Supports inline "Acknowledge" workflow with embedded PKT expansion.
6. **Training Library**: Technical grid layout for videos with "PKT-Linked" badges.
7. **PKT Engine (Manual)**: Rich Text Editor integration, Weightage field update, and Question Synthesis UI.
8. **Bulk Ingestion**: Reusable `UploadModal` with drag-and-drop support for CSV/Excel.
9. **Archive Engine**: New history section for deployed/draft PKTs.
10. **Custom Notification System**: Replaced native browser `alert()` with a modern, English-language **Toast Notification system**.
11. **Strict Validation**: Mandatory 4-option and correct answer logic enforced for PKT creation.
12. **Transfer X Theme Update**: Updated the legacy `transfer.html` to match the **Deep Charcoal & Action Mint** theme.
13. **Command Center Refactor**: Renamed "Trainer Command Center" to **"Command Center"** and added a **"Back to Hub"** button for better navigation.
14. **Global Hub Navigation Fix**: Relocated the **"Back to Hub"** button to the sidebar bottom and corrected the redirect link to the **Unified Hub (`/`)**.
15. **Unified Hub Redesign**: Redesigned the main entry page (`src/app/page.tsx`) with the **Deep Charcoal & Action Mint** theme.
16. **Demo Data Clearance**: Cleared all mock data (PKTs, Updates, Training videos) from the dashboard to prepare for real production data. Added empty state UI for all sections.
17. **Management Sub-tabs**: Added **"Published"** sub-tabs to the **Updates** and **Training** sections for centralized content management.
18. **Content Management Actions**: Implemented **Delete** and **Download Data** functionality for all published items (PKTs, Updates, Videos) in the Command Center.
19. **SQL Schema Preparation**: Designed the **Supabase SQL schema** for `assessments`, `updates`, and `training_modules` to support status tracking and assignment metadata.
20. **Command Center Streamline**: Removed the Command Center entry from the profile dropdown (kept sidebar access) and removed the deprecated "Assign Test To" workflow from Test Engine UI.
21. **Live PKT Deploy (Supabase)**: PKT deploy now inserts into `assessments` in Supabase and immediately appears in **Published Tests** without refresh.
22. **Lint + Type Safety**: Standardized lint workflow using ESLint (flat config), resolved dependency mismatches, and removed `any` types across LMS core screens.
23. **Auth Gate (Login First)**: Added a strict login-first flow using middleware cookies. After login: **LMS-only users** land on `/lms`, **Transfer-access users** land on `/` (Hub). Unauthorized access to `/transfer.html` is blocked.
24. **New Login UI (OrbitX Theme)**: Redesigned `/login` to match Deep Charcoal + Action Mint (glass + grid + mint glow) and kept errors inside the site UI.
25. **Full Codebase Audit**: Completed a full review of all core modules (Hub, LMS, Login, Command Center, Supabase) to ensure implementation matches documentation.
26. **AI Handover Rule**: Enforced a strict rule that every AI working on this project must update this file with major changes without being asked.
27. **Access Control Authorization**: Fixed the "Provision Access ID" logic in the Command Center. It now correctly calls Supabase Auth to create new users with assigned roles.
28. **RTM Role Integration**: Added "RTM" as a new privilege tier in the database schema and UI dropdowns.
29. **Supabase Error Handling**: Implemented `try-catch` blocks for all Supabase network requests to handle "Failed to fetch" errors gracefully and show informative toast notifications.
30. **Revoke Access Engine**: Added a new security section to the Command Center to terminate and remove user identities (profiles) by email.
31. **Login Password Toggle**: Added eye icon to the login page for toggling password visibility.
32. **Tab Styling Update**: Active tabs in the Command Center (Manual, Bulk, Published) now use a subtle grey background (`bg-slate-100`) instead of white, as per user preference.
33. **Email Rate Limit Handling**: Documented the "EMAIL RATE LIMIT EXCEEDED" error which occurs due to Supabase's default security constraints (3 emails/hour on free tier).
34. **Login UI Theme Sync**: Updated login input boxes to use `bg-slate-900/50` with `emerald-500` borders to match the dark OrbitX theme.
35. **Bulk Revoke Access**: Added a "Bulk Revoke via Ingestion" button with a downloadable sample format in the Command Center.
36. **Active Identity Directory**: Implemented a searchable user list in the Command Center showing Name, Email, Role, and Active status with a quick delete option.
37. **Fixed Search Icon Bug**: Resolved `ReferenceError: Search is not defined` by adding the missing import for the Search icon from `lucide-react`.
38. **Command Center Restructure**: 
    - Moved **Identity Directory** into **Access Control** as a dedicated sub-section named **Users**.
    - Simplified Access Control tabs to: **Users**, **Authorize Access**, and **Security Core**.
    - Integrated **Bulk Provisioning** (Upload & Sample) directly into the **Authorize Access** panel.
    - Integrated **Bulk Termination** (Upload & Sample) directly into the **Security Core** panel.
    - Removed the redundant **Bulk Ingestion** top-level tab and its sub-modes in the Test Engine for a cleaner hierarchy.
40. **Consistent Security UI**: Added eye icon toggle to the "Authorize Access" password field in the Command Center, matching the login portal's security aesthetic.
41. **Local Server Restoration**: Fixed the "nothing is opening" error by correctly identifying the project root and launching the Next.js dev server on **localhost:3000**.
42. **JSX Syntax Fix**: Resolved a ternary expression error in `TrainerDashboard.tsx` that was causing build failures by refactoring nested ternaries into cleaner logical `&&` blocks.

### 🏗️ Current Focus: Production Data Readiness
- **Authentication First**: OrbitX Transfer is currently running without authentication; auth will be implemented first, then all remaining Supabase-connected features will be finalized.
- **Production Parity (Vercel)**: `https://blinkit-ops.vercel.app/` is the active Transfer system with Supabase connected. All local development must stay deployment-compatible (same env vars, same tables, no breaking schema or UI flows).
- **Supabase Integration**: Live publish/deploy requires authenticated sessions + RLS policies (especially for `assessments`, `updates`, `training_modules`). Current deploy errors are surfaced to users with the exact Supabase error message.
- **Real-time Stats**: Integrating completion metrics into the trainer dashboard.
- **Data Export**: Implementing CSV/Excel generation for "Download Data" actions.
- **Role-Based Redirection**: Refined the login logic to redirect users based on their `has_transfer_access` attribute in the `profiles` table.

---

## 🛠️ Database Schema (Supabase)
`supabase_schema.sql` update (New Columns/Tables):
- `profiles`: Added `has_transfer_access` (boolean) and updated `role` check to include **'RTM'**.
- `assessments`: Added `status` ('draft', 'deployed'), `assigned_to` ('pkt', 'update', 'training'), `target_id`.
- `updates`: Added `status` ('published'), `linked_pkt_id`.
- `training_modules`: Added `status` ('published'), `linked_pkt_id`, `duration`.
- `submissions`: Tracking of agent attempts and scores.

---

## 💡 AI Handover & Development Rules
1. **Hinglish Communication**: Always communicate in a mix of Hindi and English.
2. **English-Only UI**: All frontend labels, messages, and notifications must be in English.
3. **No Legacy Touches**: `/transfer.html` is legacy code; theme updates are done, but backend structure must remain unchanged.
4. **App Directory**: All new LMS development happens in `/src/app/lms`.
5. **Design System**: Follow the "Deep Charcoal & Action Mint" theme. Use high-contrast borders and subtle shadows.
6. **Scale**: Maintain the 90% global UI scale.
7. **AUTO-UPDATE STATUS**: You MUST update `PROJECT_STATUS.md` after every significant change. Do not wait for the user to ask. Read this file at the start of every session.

---

## ⏳ Pending / Next Steps
- **Timer Security**: Anti-refresh and auto-submit logic for active assessments.
- **Real-time Analytics**: Dashboard stats for trainers (Completion rates, average scores).
- **Supabase Policies**: Finalize RLS policies so trainers/admins can insert/update/delete `assessments`, `updates`, `training_modules` safely.
- **Sample Downloads**: Generating dynamic CSV/Excel templates for bulk uploads.
- **Download Data Logic**: Implement actual CSV generation for analytics.
