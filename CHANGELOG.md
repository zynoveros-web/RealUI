# Changelog

## 1.1.0 — Reliability and diagnostics
- Added read-only live monitoring for battery, CPU frequency, memory, uptime and thermal-zone availability.
- Added read-only security/environment indicators.
- Extended boot-completed and manual diagnostic reports.
- Added boot animation path inventory to capability diagnostics.
- Fixed configuration reset so the bundled boot overlay remains enabled by default.
- Updated KernelSU WebUI and CI/release metadata for 1.1.0.
- Kept unfinished tuning and customization features disabled; no unsafe performance or thermal changes are made.
- Physical Realme C55 boot playback remains unverified and must be tested on-device.

## 0.3.0 — Boot foundation
- Added generated monochrome Android boot animation.
- Added systemless boot overlay packaging and archive checks.
- Added device diagnostics and configuration recovery.
- Corrected boot frame archive ordering in the build pipeline.
