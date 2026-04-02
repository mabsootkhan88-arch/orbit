# Design System: OrbitX Unified Portal

## 1. Visual Theme & Atmosphere
A clean, professional, and academic-airy interface designed for high-density learning and operational management. The mood is calm, trustworthy, and efficient, utilizing a **Light Purple (#D1C4E9)** and **White (#FFFFFF)** foundation with **Light Green (#C8E6C9)** for success states and secondary actions. The layout is card-based and modern, prioritizing content hierarchy and readability.

- **Density:** 5 (Balanced for readability)
- **Variance:** 4 (Predictable and symmetric for ease of use)
- **Motion:** 5 (Fluid CSS transitions, subtle micro-interactions)

## 2. Color Palette & Roles
- **Canvas White** (#FFFFFF) — Primary background and surface color.
- **Brand Lavender** (#D1C4E9) — Primary brand accent for headers, primary CTAs, and focus states.
- **Action Mint** (#C8E6C9) — Secondary action color, success states, and valid completion indicators.
- **Deep Slate** (#334155) — Primary text color for maximum legibility.
- **Muted Lavender** (#F3E8FF) — Subtle background fills for sections and hover states.
- **Soft Border** (rgba(209, 196, 233, 0.4)) — Delicate borders for cards and inputs.

## 3. Typography Rules
- **Display:** Satoshi — Track-tight, Bold (700-900) for headlines. Weight-driven hierarchy.
- **Body:** Satoshi — Regular (400) for content, Medium (500) for UI elements. Relaxed leading (1.6), 65ch max-width.
- **Mono:** JetBrains Mono — For timestamps, timers, and data-heavy metrics.
- **Banned:** Inter, generic system fonts (Arial, Times New Roman). Serif fonts are banned in this dashboard context.

## 4. Component Stylings
- **Buttons:** Tactile, rounded corners (0.75rem). Primary: Brand Lavender fill with Deep Slate text. Secondary: Action Mint fill. Subtle -1px translate on active/press.
- **Cards:** Clean, minimal elevation using soft Lavender-tinted shadows. Border-radius (1rem). Used for LMS modules, PKT questions, and profile summaries.
- **Inputs:** Label above (Satoshi-Bold, 11px, uppercase). Placeholder in Muted Steel. Focus ring in Brand Lavender.
- **Loaders:** Custom skeletal loaders matching the card-based layout. No generic circular spinners.
- **Empty States:** Clean typography with contextual illustrations. Clear "Get Started" or "Upload" calls to action.

## 5. Layout Principles
- **Grid Architecture:** 12-column CSS Grid for dashboards.
- **Gatekeeper Page:** Split-screen or centered card layout for LMS/Transfer selection.
- **Responsive:** Strict single-column collapse below 768px. All touch targets minimum 44px.
- **Max-Width:** Dashboard content contained to 1440px max-width.

## 6. Motion & Interaction
- **Timer Pulse:** Subtle scale animation on the PKT timer as it approaches expiry.
- **Staggered Reveals:** LMS dashboard modules cascade in with a slight vertical offset (20px) on load.
- **Success Shimmer:** Substantial success feedback (Action Mint glow) when a PKT is submitted with 10/10 questions.

## 7. Anti-Patterns (Banned)
- No emojis anywhere.
- No Inter font.
- No pure black (#000000) — use Deep Slate (#334155).
- No neon/outer glow shadows — use soft, diffused lavender tints.
- No AI copywriting clichés ("Elevate", "Seamless", "Unleash").
- No fake data — use `[metric]` or clear placeholders if real data is absent.
- No 3-column equal grids — use asymmetric or staggered layouts to maintain visual interest.
- No overlapping elements — clean spatial separation always.
