# WinInstall_Util

Web-based Windows 10 ISO update and USB builder.

## Setup

1. Clone repo.
2. Create venv:

   ```bash
   python -m venv venv
   venv\Scripts\activate
   pip install -r requirements.txt
   ```

3. Start Flask:

   ```bash
   python run.py
   ```

4. Browse to [http://localhost:5000](http://localhost:5000)  
   Use buttons to run PowerShell scripts.

## Running as Administrator

Since the PowerShell scripts require elevated privileges for DISM operations:

- Right-click on VS Code and select "Run as administrator".
- Alternatively, open a PowerShell terminal as admin and run `python run.py` from there.

## Notes

- Use the "Edit Config" link in the web UI to set ISO, update, and drive paths.
- Run as Administrator if PowerShell scripts need elevated access.
- Output logs are printed directly in the web page.
