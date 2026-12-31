# Changelog

All notable RealUI changes are documented here.

## [0.2.0] — Intelligence Update

### Added
- Read-only device capability report for identity, kernel and common system interface presence.
- Conservative feature engine that reports configured states without invoking unfinished handlers.
- RealUI configuration recovery commands: backup, restore and reset.
- Expanded boot and manual diagnostic reports.
- Refreshed KernelSU WebUI Intelligence Center.

### Safety
- All system-modifying feature flags remain disabled by default.
- Recovery is limited to RealUI's own configuration file.
- Capability presence is not treated as proof that a system modification is safe.

### Not included yet
- No active boot animation, visual, performance, battery or network modification handlers.
- No universal device compatibility claim.

## [0.1.0] — Foundation

### Added
- Initial KernelSU module structure and metadata.
- Device and Android build-property detection.
- Basic Realme family identification.
- Diagnostic logging and manual report action.
- KernelSU WebUI foundation dashboard.
- Conservative feature configuration.
- GitHub Actions build and release workflows.

### Safety
- No universal overclocking or voltage modifications.
- No thermal-protection changes.
- No critical system-file replacement in the foundation release.
