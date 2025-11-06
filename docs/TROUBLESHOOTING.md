# Troubleshooting

This document covers common issues and solutions when using WinInstall_Util.

## General Issues

### Flask App Won't Start
**Error:** `ModuleNotFoundError` or import errors

**Solution:**
- Ensure virtual environment is activated: `venv\Scripts\activate`
- Install dependencies: `pip install -r requirements.txt`
- Check Python version (3.8+ required)

### Permission Denied Errors
**Error:** DISM operations fail with access denied

**Solution:**
- Run VS Code as Administrator (right-click → "Run as administrator")
- Or run `python run.py` from an elevated PowerShell

### DISM Not Found
**Error:** `'dism' is not recognized`

**Solution:**
- DISM is built into Windows 10/11
- Ensure you're running as Administrator
- Check Windows version (Windows 10 1607+ required)

## ISO and Update Issues

### ISO Mounting Fails
**Error:** Cannot mount install.wim

**Solutions:**
- Ensure ISO path is correct and file exists
- Check available disk space (at least 10GB free)
- Close any applications using the mount directory
- Try a different mount directory

### Update Integration Fails
**Error:** DISM Add-Package fails

**Solutions:**
- Verify update files are valid .msu or .cab files
- Check update compatibility with your Windows 10 version
- Ensure updates are for the correct architecture (x64)
- Try integrating updates one at a time to identify problematic files

### oscdimg.exe Not Found
**Error:** Cannot find oscdimg.exe

**Solutions:**
- Install Windows ADK
- Verify the path in config.json is correct
- Default path: `C:\Program Files (x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\Oscdimg\oscdimg.exe`

## USB Creation Issues

### USB Drive Not Recognized
**Error:** DiskPart cannot find volume

**Solutions:**
- Ensure USB drive is inserted and recognized
- Check drive letter in config.json
- Try a different USB port
- Format USB manually first if needed

### USB Format Fails
**Error:** DiskPart clean/format errors

**Solutions:**
- Close all applications accessing the USB drive
- Use Disk Management to clean the drive manually
- Try a different USB drive
- Ensure drive is not write-protected

## Configuration Issues

### Config Changes Not Applied
**Problem:** Scripts use old config values

**Solution:**
- Save config in web interface
- Restart Flask app if changes don't take effect
- Check config.json file contents

### Invalid Paths
**Error:** File/directory not found

**Solutions:**
- Use absolute paths (e.g., `D:\path\to\file.iso`)
- Ensure directories exist or create them
- Check for typos in paths
- Use forward slashes or escaped backslashes in JSON

## Performance Issues

### Slow Update Integration
**Normal behavior:** Integration can take 10-30 minutes

**Optimizations:**
- Use SSD storage for work directories
- Ensure adequate RAM (8GB+ recommended)
- Close unnecessary applications
- Process fewer updates at once

### Large Temporary Files
**Problem:** WorkDir consumes lots of space

**Solutions:**
- Use a drive with sufficient free space
- Clean up work directories manually after successful runs
- Adjust WorkDir to a different location

## Post-Installation Issues

### Windows Update Still Runs
**Problem:** Updates enabled despite configuration

**Solutions:**
- Verify Group Policy settings
- Check services are disabled
- Use hosts file blocking
- Run post-install script again

### Telemetry Services Restart
**Problem:** DiagTrack service restarts

**Solutions:**
- Set service to Disabled startup type
- Use Group Policy to prevent restarts
- Monitor with Task Manager

## Logs and Debugging

### Viewing Script Output
- All PowerShell output appears in the web interface
- Check Flask console for Python errors
- Enable verbose logging in scripts if needed

### Common Log Messages
- `The system cannot find the file specified` → Check paths
- `Access denied` → Run as Administrator
- `The image is not serviceable` → ISO corruption or wrong version

## Getting Help

If issues persist:
1. Check this troubleshooting guide
2. Review `docs/INSTRUCTIONS.md` for proper setup
3. Verify all prerequisites are met
4. Test with minimal configuration
5. Check Windows Event Viewer for system errors

## Known Limitations

- Requires Windows 10/11 host system
- Administrator privileges mandatory
- Large disk space requirements
- No cross-platform support
- Local-only operation (no cloud features)