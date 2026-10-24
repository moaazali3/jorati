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
  sm: 8dp
  DEFAULT: 16dp
  md: 24dp
  lg: 32dp
  full: 9999px
spacing:
  gutter: 16dp
  margin: 20dp
  margin-mobile: 16dp
  space-xs: 6dp
  space-sm: 12dp
  space-md: 18dp
  space-lg: 24dp
  space-xl: 36dp
  space-2xl: 48dp
---

# Design System: Serene Medical Care

## Overview

This design system is tailored specifically for older adults managing chronic and daily medication regimens on Android devices, built with an uncompromising Arabic-first (RTL) foundation and seamless English (LTR) parity. The visual personality balances calming clinical authority with warm, approachable human care.

The design movement synthesizes **High-Contrast Minimalism** with **Tactile Functional Softness**:
- **Clarity over decorative density:** Zero cognitive clutter. Every layout decision prioritizes high visibility, instant legibility, and predictable muscle memory.
- **Physical touch comfort:** Generous touch targets (48px to 56px minimum), physical pill-shaped boundaries, soft elevations, and prominent status confirmations to combat tremors or visual impairments.
- **Bi-directional dignity:** Visual flow, iconography, card alignments, and temporal timelines are designed natively for right-to-left (RTL) Arabic reading patterns, mirroring naturally into LTR without layout collapse.

## Colors

The palette balances soothing medical tones with WCAG AAA-compliant contrast ratios against soft cream and stark white surfaces.

- **Primary (`#005F49` / `#0D7A5F`):** Deep emerald medical green. Anchors core headers, primary action buttons, key timestamps, and selected states.
- **Secondary (`#10B981` / `#006C49`):** Vibrant emerald for active intake states, dose confirmations, and progress completion rings.
- **Tertiary (`#005888` / `#0369A1`):** Deep calming blue for clinical notes, caregiver link badges, and non-urgent schedule indicators.
- **Neutral Dark (`#131B2E` / `#0F172A`):** Deep slate delivering crisp legibility without the harsh glare of pure black.
- **Surfaces (`#FAF8FF` / `#F8FAF9` / `#FFFFFF`):** Warm clinical canvas. Cards sit on pure white against the soft off-white backdrop with subtle borders (`#E2E8F0`).
- **Status Accents:**
  - `status-success` (`#10B981`): Confirmed taken dose.
  - `status-warning` (`#F59E0B`): Upcoming dose within 30 minutes, or low inventory threshold.
  - `status-danger` / `status-overdue` (`#EF4444` / `#991B1B`): Immediate alert for missed or overdue medication.

## Typography

Typography prioritizes extreme legibility for senior eyes and flawless dual-script rendering. `Noto Sans` (with companion `Noto Sans Arabic` in Flutter) is selected for its tall x-height, open counters, clear diacritic rendering (Tashkeel compatibility), and distinct letterform separation.

- **Baseline Scale:** Base body text starts at `18px` (`body-lg`) rather than 14–16px, ensuring comfortable reading at default Android display scales.
- **Line Heights:** Set generously (1.4x to 1.6x) to avoid diacritic crowding in Arabic script.

## Shapes & Buttons

- **Pill Geometry (9999px):** Primary action buttons, dose tags, intake chips, and filter selectors feature full capsule radii (pill-shaped).
- **Cards & Dialogs:** Large container corners soften to 24px–28px radii with 1px subtle borders (`#E2E8F0`).
- **Touch Distances:** Visual elements maintain at least 18px separation between clickable siblings to prevent accidental triggers.

