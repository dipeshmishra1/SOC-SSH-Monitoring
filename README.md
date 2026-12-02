# SSH Authentication Monitoring & Brute Force Detection

## Project Overview

This project demonstrates a basic Security Operations Center (SOC) workflow for monitoring SSH authentication logs, detecting suspicious login activities, identifying possible brute-force attempts, and analyzing security events using Splunk Enterprise.

The project was developed in an Ubuntu Linux environment as a practical cybersecurity learning project.

## Project Objectives

- Monitor SSH authentication logs.
- Identify failed and successful SSH login attempts.
- Analyze source IP addresses.
- Detect possible brute-force activity using Bash scripting.
- Search and investigate authentication events using Splunk.
- Create a security monitoring dashboard.
- Prepare a SOC incident investigation report.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Ubuntu Linux | Operating system and lab environment |
| Splunk Enterprise | Log analysis and security monitoring |
| Bash Scripting | Automated brute-force detection |
| SPL | Searching and analyzing security events |
| SSH | Authentication monitoring |
| GitHub | Project documentation and portfolio |

## Project Structure

SOC-SSH-Monitoring/
│
├── README.md
├── screenshot-1.png
├── screenshot-2.png
├── screenshot-3.png
├── detect_bruteforce.sh
├── incident-report.txt
└── ssh_queries.spl

*Note: Screenshots are stored directly in the repository root.*

## Project Implementation

### 1. SSH Log Collection
Collected SSH authentication logs from Ubuntu:

`/var/log/auth.log`

The logs were uploaded to Splunk Enterprise for analysis.

### 2. Authentication Log Analysis
Analyzed:
- Failed SSH login attempts
- Successful SSH logins
- Source IP addresses
- Authentication activity

### 3. Automated Brute Force Detection

Developed a Bash script named `detect_bruteforce.sh`.

The script:
- Reads SSH authentication logs.
- Counts failed and successful login attempts.
- Extracts source IP addresses.
- Groups failed attempts by IP.
- Generates an alert when an IP reaches 5 or more failed attempts.

### 4. Splunk Monitoring

Used Splunk Search Processing Language (SPL) to investigate SSH authentication events.

Created a dashboard with two panels:

- Failed SSH Login Attempts by Source IP
- Successful SSH Logins by Source IP

### 5. Incident Investigation

Prepared an incident report based on the available authentication evidence.

## Investigation Findings

Based on the analyzed Splunk events:

| Finding | Result |
|---|---|
| Failed Login Attempts | 16 |
| Successful Login Attempts | 7 |
| Observed Source IP | 127.0.0.1 |
| External Attacker Identified | No |
| Brute Force Confirmed | No |

All observed authentication events originated from localhost (`127.0.0.1`).

A simulated test using the documentation IP `192.0.2.10` generated a possible brute-force alert after 5 failed attempts.

**Important:** The simulated test was performed using sample log entries. It does not represent a real external attack.

## Skills Demonstrated

- Linux System Administration
- SSH Authentication Monitoring
- Linux Log Analysis
- Bash Scripting
- Splunk Enterprise
- SPL Query Development
- Security Event Investigation
- Basic Threat Detection
- SOC Incident Reporting

## Future Improvements

- Integrate Wazuh SIEM.
- Implement real-time SSH monitoring.
- Develop additional detection rules.
- Analyze suspicious network traffic.
- Expand SOC investigation capabilities.

## Disclaimer

This project was developed for educational and authorized cybersecurity lab purposes. Simulated log entries were used to test the brute-force detection functionality.

## Author

** Dipesh Mishra**

