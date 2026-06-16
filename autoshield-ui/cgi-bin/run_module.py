#!/usr/bin/env python3

import cgi
import subprocess
import os

print("Content-Type: text/plain\n")

form = cgi.FieldStorage()
module = form.getvalue("module")
action = form.getvalue("action")

# Module names exactly matching JS
modules_map = {
    "process_service": "/opt/autoshield/modules/process_monitor.sh",
    "storage": "/opt/autoshield/modules/storage_guard.sh",
   # "firewall": "/opt/autoshield/modules/firewall_guard.sh",
    "backup": "/opt/autoshield/modules/backup.sh"
}

def run_cmd(cmd):
    try:
        result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
        output = result.stdout if result.returncode == 0 else f"❌ Error:\n{result.stderr}"
        print(output)
    except Exception as e:
        print(f"❌ Exception:\n{e}")

# Handle Add/Delete User and Report
if action:
    if action == "add_user":
        username = form.getvalue("username")
        group = form.getvalue("group")
        password = form.getvalue("password")
        if username and group and password:
            os.system(f"groupadd -f {group}")
            os.system(f"useradd -m -g {group} {username}")
            os.system(f"echo '{username}:{password}' | chpasswd")
            print(f"✅ User '{username}' added to group '{group}'")
        else:
            print("❌ Missing username, group, or password")

    elif action == "delete_user":
        username = form.getvalue("username")
        if username:
            os.system(f"userdel -r {username}")
            print(f"🗑️ User '{username}' deleted successfully")
        else:
            print("❌ No username provided")

    elif action == "generate_report":
        report_file = "/var/log/autoshield/daily_report.txt"
        if os.path.exists(report_file):
            with open(report_file, "r") as f:
                print(f.read())
        else:
            print("❌ Report file not found.")

# Handle module buttons
elif module:
    if module == "user_group":
        print("✅ User & Group Management module. Use Add/Delete forms below.")
    elif module == "audit":
        print("✅ Click 'Generate Report' to view full report below.")
    elif module in modules_map:
        run_cmd(modules_map[module])
    else:
        print("❌ Invalid module")
else:
    print("❌ No module or action specified")

