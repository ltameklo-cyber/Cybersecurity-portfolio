
# Linux Security Audit

## Overview

A Bash-based security auditing tool developed to
review foundational Linux security configurations
and identify areas requiring further investigation.

This project demonstrates practical skills in Linux
security, system administration, security monitoring,
and automated testing.

## Features

- Identify the Linux operating system
- Check firewall service status
- Check SSH service status
- Identify listening network ports
- Review sensitive file permissions
- Review default password aging settings
- Check SELinux enforcement status
- Generate a security audit report

## Technologies Used

- Bash scripting
- Fedora Linux
- VMware Workstation
- Git and GitHub
- systemctl
- ss
- stat
- grep

## Project Structure

- audit.sh - Main security audit script
- test_audit.sh - Automated validation script
- README.md - Project documentation
- reports/sample-audit-report.md - Sanitized findings

## How to Run

From the repository root:

```bash
chmod +x linux-security-audit/audit.sh
./linux-security-audit/audit.sh
```

## Automated Testing

```bash
bash linux-security-audit/test_audit.sh
```

The validation script performs nine checks covering
Bash syntax, seven audit sections, and the audit
completion message.

Test results: 9 out of 9 checks passed.

## Security Audit Report

[View Security Audit Report](./reports/sample-audit-report.md)

The report includes security findings, preliminary
risk assessments, and recommendations.

## Skills Demonstrated

- Linux security auditing
- Bash scripting and automation
- Network service investigation
- File permission analysis
- Security risk assessment
- Technical documentation
- Automated testing
- Sensitive data protection
- Version control

## Security and Privacy

The audit performs read-only security checks and
does not modify system configurations.

Raw audit reports are excluded from version control
to prevent unnecessary exposure of system information.

Only sanitized findings are published.

## Limitations

This project is a foundational security assessment
designed for a Fedora Linux environment.

Automated checks validate script syntax and output
structure, not the accuracy of every security finding.

This tool is not a comprehensive vulnerability scanner.

## Future Improvements

- Automated risk classification
- JSON report generation
- Improved error handling
- Additional security configuration checks
- Support for other Linux distributions
