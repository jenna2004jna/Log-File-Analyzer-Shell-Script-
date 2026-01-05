# Log File Analyzer

A simple Bash-based log analysis tool that scans log files to identify ERROR and WARNING messages, counts them, and generates a readable analysis report. This project demonstrates practical usage of `grep`, `awk`, and `sed` for real-world log monitoring and reporting.

## Table of Contents

- [Project Objective](#project-objective)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)
- [Installation](#installation)
- [Usage](#usage)
- [Sample Output](#sample-output)
- [How It Works](#how-it-works)
- [Key Commands Explained](#key-commands-explained)
- [Safety & Tips](#safety--tips)
- [Future Enhancements](#future-enhancements)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

## Project Objective

- Analyze system or application log files.
- Identify `ERROR` and `WARNING` entries.
- Count occurrences and generate a timestamped report.
- Teach text-processing utilities (`grep`, `awk`, `sed`) in Bash.

## Features

- Case-insensitive search for ERROR and WARNING.
- Counts total errors and warnings.
- Outputs matched entries and a summary into `log_report.txt`.
- Works with any text log file (e.g., `/var/log/syslog`, application logs).
- Simple, dependency-free Bash implementation.

## Prerequisites

- Linux, macOS, or WSL (Ubuntu) with Bash.
- Standard utilities: `grep`, `awk`, `sed`, `date`.
- Read permission on the log file(s) you want to analyze.

## Project Structure

Log-File-Analyzer/
│
├── log_analyzer.sh     # Log analysis script (executable)
├── syslog              # Sample log file (input) — optional
├── log_report.txt      # Generated analysis report (output)
└── README.md           # Project documentation

## Installation

1. Clone or download the repository:
```bash
git clone https://github.com/your-username/Log-File-Analyzer.git
cd Log-File-Analyzer
```

2. Make the analyzer executable:
```bash
chmod +x log_analyzer.sh
```

## Usage

Run the script with a log file (defaulting to `syslog` if none provided):

```bash
# Using default sample file
./log_analyzer.sh

# Analyze a specific log file and write report to log_report.txt
./log_analyzer.sh /var/log/syslog

# Show help
./log_analyzer.sh --help
```

By default the script will:
- Search for "error" and "warning" (case-insensitive).
- Save matched lines under separate sections in `log_report.txt`.
- Append a summary with counts and a timestamp.

## Sample Output (log_report.txt)

Log Analysis Report - Mon Jan 5 22:30:10 IST 2026  
------------------------------  

ERROR Messages:
Jan 5 21:10:22 system error disk failure
Jan 5 21:15:44 kernel error memory issue

WARNING Messages:
Jan 5 21:20:10 warning high cpu usage

Summary:
Total Errors: 2
Total Warnings: 1

## How It Works

1. Determine input log file (argument or default sample).
2. Use `grep -i` to extract lines containing "error" and "warning".
3. Optionally pipe through `sed` to normalize text (e.g., uppercase the label).
4. Use `awk` to count matched lines.
5. Write the timestamped report to `log_report.txt` (create/overwrite or append, depending on script behavior).

A minimal flow inside the script:
```bash
echo "Log Analysis Report - $(date)" > "$REPORT"
grep -i "error" "$LOGFILE" > /tmp/errors
grep -i "warning" "$LOGFILE" > /tmp/warnings
awk 'END {print NR}' /tmp/errors   # count errors
awk 'END {print NR}' /tmp/warnings # count warnings
# format and save to $REPORT
```

## Key Commands Explained

- grep
  - `grep -i "error" /var/log/syslog` — case-insensitive search for "error".
- awk
  - `awk 'END {print NR}' file` — prints the number of lines (records) matched.
- sed
  - `sed 's/error/ERROR/g'` — transform text for readability or normalization.
- date
  - `date` — used to timestamp the report.

## Safety & Tips

- Always test the analyzer on a copy or on sample logs before running on production logs.
- Use absolute paths when scheduling or automating the script (cron/systemd).
- Ensure the script runs under a user with appropriate read permissions for the target log files.
- For large logs, consider streaming and memory-efficient operations (avoid loading entire huge files into memory).
- If analyzing system logs like `/var/log/syslog`, run the script with appropriate permissions (or read rotated logs).

## Future Enhancements

- Filter logs by date/time range (supports `--since` / `--until`).
- Support multiple files or directories (recursive search).
- Colored or HTML-formatted reports for easier reading.
- Real-time monitoring mode using `tail -F` with `grep --line-buffered`.
- Send email or Slack alerts when critical error thresholds are exceeded.
- Export structured reports in CSV or JSON for downstream processing.
- Add unit tests and sample logs for CI.

## Contributing

Contributions are welcome:
1. Fork the repository.
2. Create a feature branch: `git checkout -b feature-name`
3. Make changes and test locally.
4. Open a pull request describing your changes.
## Author

Jenna  
ECE | Embedded Systems | Linux & Automation Enthusiast
