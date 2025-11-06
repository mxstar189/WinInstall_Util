# WinInstall_Util - Detailed Instructions

This guide provides step-by-step instructions for setting up and using WinInstall_Util to create custom, updated Windows 10 installation media.

## Prerequisites

### Software Requirements

- Windows 10/11 (64-bit)
- Python 3.8+ (download from python.org)
- Windows ADK (Assessment and Deployment Kit) - for oscdimg.exe
  - Download from: [https://docs.microsoft.com/en-us/windows-hardware/get-started/adk-install](https://docs.microsoft.com/en-us/windows-hardware/get-started/adk-install)
  - Install the "Deployment Tools" component
- Administrator privileges (required for DISM operations)

### Hardware Requirements

- At least 20GB free disk space for temporary files
- USB drive (8GB+) for bootable media (optional)

## Initial Setup

### 1. Clone or Download the Repository

```bash
git clone https://github.com/mxstar189/WinInstall_Util.git
cd WinInstall_Util
```

### 2. Set Up Virtual Environment

```bash
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

### 3. Run as Administrator

**Important:** The PowerShell scripts require elevated privileges.

- **Option A:** Right-click VS Code → "Run as administrator"
- **Option B:** Open PowerShell as admin, navigate to project folder

### 4. Start the Web Interface

```bash
python run.py
```

Open [http://localhost:5000](http://localhost:5000) in your browser.

## Configuration

### 1. Access Configuration

- Click "Edit Config" on the home page
- Update the following paths (use absolute Windows paths):

| Field | Description | Example |
|-------|-------------|---------|
| IsoPath | Path to your clean Windows 10 ISO | `D:\ISOs\Win10_Clean.iso` |
| UpdateDir | Directory containing .msu/.cab update files | `C:\Updates\Win10` |
| WorkDir | Temporary working directory | `C:\Temp\WinInstall` |
| MountDir | Mount point for ISO | `C:\Mount\Win10` |
| OutputIso | Where to save the updated ISO | `D:\ISOs\Win10_Updated.iso` |
| OscdimgPath | Path to oscdimg.exe from ADK | `C:\Program Files (x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\Oscdimg\oscdimg.exe` |
| UsbDrive | Drive letter for USB (with colon) | `E:` |

### 2. Obtain Update Files

Download the latest Windows 10 updates:

- Cumulative Update (.msu)
- Servicing Stack Update (.msu or .cab)
- Optional: Other security/hotfix updates

Sources:

- [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/)
- [UUP Dump](https://uupdump.net/)

Place all files in your UpdateDir.

## Usage

### Step 1: Configure Paths

Set all paths in the web interface as described above.

### Step 2: Integrate Updates

- Click "Integrate Updates"
- The process will:
  - Extract your ISO
  - Mount the install.wim
  - Add all update packages
  - Clean up the image
  - Rebuild the ISO

This may take 10-30 minutes depending on update size.

### Step 3: Build USB (Optional)

- Insert USB drive
- Update UsbDrive in config (e.g., `F:`)
- Click "Build USB"
- **Warning:** This will format the USB drive!

## Post-Installation Setup

After installing Windows from your updated ISO:

### Disable Windows Update

1. Open Group Policy Editor (`gpedit.msc`)
2. Navigate to: Computer Configuration → Administrative Templates → Windows Components → Windows Update
3. Set "Configure Automatic Updates" to "Disabled"

### Disable Telemetry Services

Run these commands in an elevated PowerShell:

```powershell
Stop-Service DiagTrack
Set-Service DiagTrack -StartupType Disabled
Stop-Service dmwappushservice
Set-Service dmwappushservice -StartupType Disabled
```

### Optional: Block Microsoft Domains

Add to hosts file (`C:\Windows\System32\drivers\etc\hosts`):

```text
0.0.0.0 windowsupdate.microsoft.com
0.0.0.0 update.microsoft.com
```

## Troubleshooting

See `docs/TROUBLESHOOTING.md` for common issues.

## File Structure

```text
WinInstall_Util/
├── app/                    # Flask web application
│   ├── templates/          # HTML templates
│   ├── static/             # CSS, JS files
│   └── routes.py           # Web routes
├── scripts/                # PowerShell scripts
│   ├── config.json         # Configuration file
│   ├── integrate_updates.ps1
│   └── build_usb.ps1
├── docs/                   # Documentation
├── venv/                   # Virtual environment (created)
├── run.py                  # Flask startup
├── requirements.txt        # Python dependencies
└── README.md               # Quick start guide
```

## Security Notes

- This tool requires administrator privileges for DISM operations
- Keep your repository private if it contains sensitive configurations
- The web interface runs locally only (localhost:5000)
- No data is sent over the internet
