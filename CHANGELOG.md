# Changelog

## [0.3.0] — Boot Experience Update

### Follow-up correction
- Boot animation packaging now writes PNG frames to the ZIP in numeric filename order. Automated checks validate archive entry order and frame count.

### Fixed
- Added Android boot animation asset generation; earlier releases displayed a boot feature card without shipping an animation.
- Removed the empty skip_mount marker so KernelSU can mount the module's systemless overlay.
- Updated the WebUI to discover the installed module directory and call the documented synchronous KernelSU ksu.exec bridge.
- Added working WebUI controls for RealUI configuration backup, restore and reset.

### Added
- CI-generated 480×960 monochrome RealUI boot animation at system/media/bootanimation.zip.
- Build-time archive validation and executable permissions for module shell scripts.
- Feature status now distinguishes the included boot animation from unfinished feature handlers.

### Compatibility
- Boot animation playback still requires testing on each Realme firmware; some vendors use a different boot animation path.
- No performance, battery, network or visual modification handlers are claimed as implemented.

## [0.2.0] — Intelligence Update

### Added
- Read-only device capability report for identity, kernel and common system interface presence.
- Conservative feature engine that reports configured states without invoking unfinished handlers.
- RealUI configuration recovery commands: backup, restore and reset.
- Expanded boot and manual diagnostic reports.
- Refreshed KernelSU WebUI Intelligence Center.

## [0.1.0] — Foundation

### Added
- Initial KernelSU module structure and metadata.
- Device and Android build-property detection.
- Basic Realme family identification.
- Diagnostic logging and manual report action.
- KernelSU WebUI foundation dashboard.
- Conservative feature configuration.
- GitHub Actions build and release workflows.
