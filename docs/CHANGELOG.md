# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/SemVer).

## [1.0.0] - 2025-11-05

### Added

- Initial release of WinInstall_Util
- Flask web interface for running PowerShell scripts
- Configurable paths via web UI (config.json)
- PowerShell scripts for integrating Windows updates into ISO and building bootable USB
- Support for Windows 10 ISO customization
- Administrator privilege handling for DISM operations
- Virtual environment setup with requirements.txt
- Documentation in docs/ folder

### Features

- Integrate latest cumulative and servicing stack updates into Windows 10 ISO
- Generate updated ISOs without needing Windows Update post-install
- Build bootable USB drives from updated ISOs
- Web-based configuration management
- Clean image optimization with DISM cleanup
- Version-controlled project structure

### Technical Details

- Flask web app with routes for task execution and config editing
- JSON-based configuration for easy editing
- PowerShell scripts using DISM for image mounting and package integration
- oscdimg.exe for ISO rebuilding
- Gitignored large files (ISOs, work directories)
