import subprocess, os, json
from flask import Blueprint, render_template, request, redirect, url_for, flash

main = Blueprint('main', __name__)

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
SCRIPTS = os.path.join(BASE_DIR, "scripts")

def run_powershell(script_name):
    ps_script = os.path.join(SCRIPTS, script_name)
    process = subprocess.Popen(
        ["powershell", "-ExecutionPolicy", "Bypass", "-File", ps_script],
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True
    )
    output, _ = process.communicate()
    return output

@main.route("/")
def index():
    return render_template("index.html")

@main.route("/run/<task>")
def run_task(task):
    if task not in ["integrate_updates.ps1", "build_usb.ps1"]:
        flash("Invalid task.")
        return redirect(url_for("main.index"))
    output = run_powershell(task)
    return render_template("index.html", log=output)

@main.route("/config", methods=["GET", "POST"])
def config():
    config_path = os.path.join(SCRIPTS, "config.json")
    if request.method == "POST":
        config_data = {
            "IsoPath": request.form["IsoPath"],
            "UpdateDir": request.form["UpdateDir"],
            "WorkDir": request.form["WorkDir"],
            "MountDir": request.form["MountDir"],
            "OutputIso": request.form["OutputIso"],
            "OscdimgPath": request.form["OscdimgPath"],
            "UsbDrive": request.form["UsbDrive"]
        }
        with open(config_path, "w") as f:
            json.dump(config_data, f, indent=4)
        flash("Config updated!")
        return redirect(url_for("main.config"))
    else:
        with open(config_path, "r") as f:
            config_data = json.load(f)
        return render_template("config.html", config=config_data)