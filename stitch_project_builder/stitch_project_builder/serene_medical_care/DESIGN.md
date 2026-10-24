---
name: Serene Medical Care
colors:
  surface: '#faf8ff'
  surface-dim: '#d2d9f4'
  surface-bright: '#faf8ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f3ff'
  surface-container: '#eaedff'
  surface-container-high: '#e2e7ff'
  surface-container-highest: '#dae2fd'
  on-surface: '#131b2e'
  on-surface-variant: '#3e4944'
  inverse-surface: '#283044'
  inverse-on-surface: '#eef0ff'
  outline: '#6e7a74'
  outline-variant: '#bdc9c2'
  surface-tint: '#006c53'
  primary: '#005f49'
  on-primary: '#ffffff'
  primary-container: '#0d7a5f'
  on-primary-container: '#a8ffdf'
  inverse-primary: '#7cd8b8'
  secondary: '#006c49'
  on-secondary: '#ffffff'
  secondary-container: '#6cf8bb'
  on-secondary-container: '#00714d'
  tertiary: '#005888'
  on-tertiary: '#ffffff'
  tertiary-container: '#1971a9'
  on-tertiary-container: '#e2efff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#98f4d3'
  primary-fixed-dim: '#7cd8b8'
  on-primary-fixed: '#002117'
  on-primary-fixed-variant: '#00513e'
  secondary-fixed: '#6ffbbe'
  secondary-fixed-dim: '#4edea3'
  on-secondary-fixed: '#002113'
  on-secondary-fixed-variant: '#005236'
  tertiary-fixed: '#cde5ff'
  tertiary-fixed-dim: '#94ccff'
  on-tertiary-fixed: '#001d32'
  on-tertiary-fixed-variant: '#004b74'
  background: '#faf8ff'
  on-background: '#131b2e'
  surface-variant: '#dae2fd'
  surface-cream: '#F8FAF9'
  surface-white: '#FFFFFF'
  status-success: '#10B981'
  status-warning: '#F59E0B'
  status-danger: '#EF4444'
  status-overdue: '#991B1B'
  border-subtle: '#E2E8F0'
typography:
  display-lg:
    fontFamily: Noto Sans
    fontSize: 34px
    fontWeight: '700'
    lineHeight: 44px
  display-lg-mobile:
    fontFamily: Noto Sans
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 38px
  headline-lg:
    fontFamily: Noto Sans
    fontSize: 26px
    fontWeight: '700'
    lineHeight: 36px
  headline-lg-mobile:
    fontFamily: Noto Sans
    fontSize: 22px
    fontWeight: '700'
    lineHeight: 32px
  headline-md:
    fontFamily: Noto Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 30px
  body-xl:
    fontFamily: Noto Sans
    fontSize: 20px
    fontWeight: '500'
    lineHeight: 32px
  body-lg:
    fontFamily: Noto Sans
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Noto Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 26px
  label-lg:
    fontFamily: Noto Sans
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 26px
  label-md:
    fontFamily: Noto Sans
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 24px
  label-sm:
    fontFamily: Noto Sans
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
rounded:
  sm: 0.5rem
  DEFAULT: 1rem
  md: 1.5rem
  lg: 2rem
  xl: 3rem
  full: 9999px
spacing:
  gutter: 1rem
  margin: 1.25rem
  margin-mobile: 1rem
  space-xs: 0.375rem
  space-sm: 0.75rem
  space-md: 1.125rem
  space-lg: 1.5rem
  space-xl: 2.25rem
  space-2xl: 3rem
---

## Brand & Style

This design system is tailored specifically for older adults managing chronic and daily medication regimens on Android devices, built with an uncompromising Arabic-first (RTL) foundation and seamless English (LTR) parity. The visual personality balances calming clinical authority with warm, approachable human care. It eliminates visual friction, reduces cognitive fatigue, and instills immediate confidence during critical daily health routines.

The design movement synthesizes **High-Contrast Minimalism** with **Tactile Functional Softness**:
- **Clarity over decorative density:** Zero cognitive clutter. Every layout decision prioritizes high visibility, instant legibility, and predictable muscle memory.
- **Physical touch comfort:** Generous touch targets (48px to 56px minimum), physical pill-shaped boundaries, soft elevations, and prominent status confirmations to combat tremors or visual impairments.
- **Bi-directional dignity:** Visual flow, iconography, card alignments, and temporal timelines are designed natively for right-to-left (RTL) Arabic reading patterns, mirroring naturally into LTR without layout collapse.

## Colors

The palette balances soothing medical tones with WCAG AAA-compliant contrast ratios against soft cream and stark white surfaces. 

- **Primary (`#0D7A5F`):** Deep emerald medical green. Anchors core headers, primary action buttons, key timestamps, and selected states. Provides maximum contrast against light surfaces.
- **Secondary (`#10B981`):** Lighter vibrant emerald. Used for active intake states, dose confirmations, progress completion rings, and success badges.
- **Tertiary (`#0369A1`):** Deep calming blue. Reserved for informational clinical notes, caregiver link badges, and non-urgent schedule indicators.
- **Neutral (`#0F172A`):** Deep slate. Delivers crisp legibility without the harsh glare of pure `#000000`. Body copy sits on this tone to preserve eye comfort for older readers.
- **Surfaces (`#F8FAF9` / `#FFFFFF`):** Warm clinical canvas that avoids clinical sterility while keeping contrast crisp. Cards sit on pure white against the soft off-white backdrop.
- **Status Accents:**
  - `status-success` (`#10B981`): Confirmed taken dose.
  - `status-warning` (`#F59E0B`): Upcoming dose within 30 minutes, or low inventory threshold.
  - `status-danger` / `status-overdue` (`#EF4444` / `#991B1B`): Immediate alert for missed or overdue medication.

## Typography

Typography prioritizes extreme legibility for senior eyes and flawless dual-script rendering. `Noto Sans` (with companion `Noto Sans Arabic` in Flutter) is selected for its tall x-height, open counters, clear diacritic rendering (Tashkeel compatibility), and distinct letterform separation.

- **Baseline Scale:** Base body text starts at `18px` (`body-lg`) rather than the conventional 14–16px, ensuring comfortable reading at default Android display scales without squinting.
- **Line Heights:** Set generously (1.4x to 1.6x) to avoid diacritic crowding in Arabic script and prevent lines from blurring together.
- **Numerals:** Support localized Eastern Arabic Numerals (٠، ١، ٢، ٣) and Western numerals dynamically, maintaining tabular alignment across medication dosage metrics (e.g., "500 mg" / "٥٠٠ ملغ").

## Layout & Spacing

The layout is built on a single-column, bottom-anchored fluid grid designed for single-thumb Android accessibility:
- **Vertical Stack Priority:** Content adheres to a strict single-column flow on mobile viewports. Avoid dense multi-column layouts that require horizontal scanning.
- **Thumb Zone Anchor:** Critical recurring triggers ("Take Dose", "Snooze", "Confirm") live pinned to the bottom 40% of the screen within comfortable reach.
- **Touch Distances:** Visual elements must maintain at least `space-md` (18px) separation between clickable siblings to prevent accidental triggers by users with hand tremors.
- **Breakpoints:**
  - Mobile (`< 600dp`): Single column, full-width cards, margins set to `margin-mobile` (16px).
  - Tablet (`600dp - 1024dp`): Max content constraint of `680dp` centered on canvas with `margin` (20px) to prevent over-extended text scan lines.

## Elevation & Depth

To avoid optical ambiguity, elevation relies on clean surface layering paired with soft, tinted ambient shadows:
- **Surface Elevation:**
  - Base canvas: `surface-cream` (`#F8FAF9`).
  - Medication cards & sheets: `surface-white` (`#FFFFFF`) with a 1.5px structural border in `#E2E8F0`.
- **Shadow Tone:** Soft, diffused shadows tinted with deep slate (`rgba(15, 23, 42, 0.06)`), 8px blur, 3px vertical offset. No harsh black drop shadows.
- **Modal & Alarm States:** Actionable alarm takeovers use an opaque backdrop overlay (`rgba(15, 23, 42, 0.45)`) to focus complete visual attention on the scheduled medicine intake.

## Shapes

Shape language draws directly from pharmaceutical metaphors, utilizing soft, organic pill and capsule silhouettes:
- **Pill Geometry (`roundedness: 3`):** Primary action buttons, dose tags, intake chips, and filter selectors feature full capsule radii (pill-shaped), offering an unmistakable affordance of clickability.
- **Cards & Dialogs:** Large container corners soften to 24px–28px radii, eliminating sharp corners and creating a welcoming, non-intimidating visual experience.

## Components

### Buttons
- **Primary ("Take Medicine"):** Full-width or expansive pill shape, minimum height `56px`. Solid fill in `#0D7A5F` with stark white text. Prominent accompanying icon (Checkmark) positioned on the leading edge (right for Arabic, left for English).
- **Secondary ("Snooze / 15 Mins"):** Outlined pill button, minimum height `52px`, 2px solid border in `#0D7A5F`, text in `#0D7A5F`, background in `surface-white`.
- **Destructive / Missed ("Skip Dose"):** Soft pill button with transparent surface, text in `#991B1B`, subtle border on focus.

### Medication Cards
- **Structure:** Rounded container (24px) in pure white with a distinct 6px vertical status bar along the starting edge (right edge in RTL, left edge in LTR) indicating current intake state (Green = Taken, Amber = Due Soon, Red = Overdue).
- **Content Hierarchy:**
  1. Time & Dose Status in `label-lg` bold (e.g., "08:00 AM — Due Now").
  2. Medicine trade name in `headline-lg-mobile` (`#0F172A`).
  3. Dosage, instruction, and pill shape description in `body-lg` (e.g., "1 Tablet with water after breakfast").
  4. Instant action row anchored at the bottom of the card.

### Chips & Filters
- Minimum height `44px` with `16px` horizontal padding. Selected chips feature a filled emerald tone (`#0D7A5F`) with white text; unselected chips use soft gray borders (`#CBD5E1`) over white with `#0F172A` text.

### Inputs & Dosage Pickers
- **Text Inputs:** Large touch box (height `60px`), `18px` font size, 2px borders that transition to deep emerald on focus. 
- **Time/Date Pickers:** Large scroll drums or direct tap buttons with distinct hour/minute blocks of at least `64x64px`.

### Selection Controls (Checkboxes & Radios)
- Oversized `32x32px` touch targets enclosed within a minimum `52px` interactive bounding box. High-contrast check marks in white over primary green when active.

### Notification Banner / Alert Header
- High-urgency persistent banner spanning the top or bottom of the screen with a contrasting background, clear audible/vibration status indicator, and single-tap intake confirmation.