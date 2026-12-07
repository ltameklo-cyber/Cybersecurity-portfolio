
# Security Log Analyzer

## Overview

A Python-based cybersecurity project designed to analyze
simulated authentication logs and detect repeated failed
login attempts.

This project demonstrates foundational skills relevant
to Security Operations Center (SOC) analysts.

## Features

- Analyze authentication logs
- Count successful and failed login attempts
- Track failed login attempts by IP address
- Generate alerts for three or more failed attempts
- Validate program output through automated testing

## Technologies Used

- Python 3
- Linux (Fedora)
- Git and GitHub
- Python unittest

## Project Structure

- analyzer.py - Main security analysis program
- test_analyzer.py - Automated test
- sample-logs/auth.log - Simulated authentication logs

## How to Run

From the repository root:

```bash
python3 security-log-analyzer/analyzer.py
```

## Sample Output

```text
===== SECURITY LOG ANALYSIS =====
Total successful logins: 3
Total failed logins: 4

===== SECURITY ALERTS =====
ALERT: 203.0.113.50 had 3 failed login attempts
```

## Automated Testing

```bash
python3 -m unittest discover -s security-log-analyzer -p "test_*.py" -v
```

## Skills Demonstrated

- Security log analysis
- Python programming
- Threat detection fundamentals
- Linux command-line operations
- Automated software testing
- Version control

## Security Note

All authentication records are synthetic.
The IP addresses are reserved for documentation.

Repeated failed logins are a potential security
indicator, not definitive proof of an attack.

## Future Improvements

- Configurable alert thresholds
- Time-based attack detection
- JSON security reports
- Support for additional log formats
- Improved error handling
