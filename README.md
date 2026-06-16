# AutoShield

AutoShield is a Linux System Administration Automation Toolkit designed to simplify common administrative tasks through Bash scripting and a web-based interface. The project provides centralized management for user administration, backups, process monitoring, storage monitoring, firewall management, and system reporting.

## Features

### User Management

* Create, modify, and delete Linux users
* Manage user accounts efficiently

### Backup Management

* Automate backup operations
* Reduce manual intervention in data protection tasks

### Process Monitoring

* Monitor running processes
* Detect and manage resource-intensive processes

### Storage Guard

* Monitor disk usage and storage availability
* Generate alerts for low disk space conditions

### Firewall Guard

* Manage and monitor firewall configurations
* Improve system security through automated checks

### Reporting

* Generate system reports for administrative analysis
* Provide consolidated system information

### Web-Based Interface

* Interactive UI built using HTML, CSS, and JavaScript
* Python CGI integration for executing administration modules

## Technologies Used

* Linux (RHEL 9)
* Bash Scripting
* Python
* HTML
* CSS
* JavaScript
* CGI

## Project Structure

AutoShield/
├── autoshield.sh
├── modules/
│   ├── backup.sh
│   ├── firewall_guard.sh
│   ├── process_monitor.sh
│   ├── report.sh
│   ├── storage_guard.sh
│   └── user_mgmt.sh
└── autoshield-ui/

## How to Run

1. Clone the repository
2. Navigate to the UI directory:
3. cd autoshield-ui
4. Start the CGI-enabled Python server:
5. python3 -m http.server 8080 --cgi
6. Open the application in your browser:
http://:8080

## Future Enhancements

* Email notifications
* Automated scheduling using cron jobs
* Dashboard analytics
* Advanced security monitoring
* Integration with monitoring tools
