
# Linux Security Audit Report

## Executive Summary

A foundational security audit was conducted on a
Fedora Linux virtual machine using a custom Bash
script.

The objective was to review system security controls,
identify potential areas of concern, and recommend
appropriate security improvements.

## Audit Scope

- Operating system identification
- Firewall status
- SSH service status
- Listening network ports
- Sensitive file permissions
- Password aging settings
- SELinux status

## Security Findings

### Finding 1: Firewall

Status: Active
Risk: Low

The firewall service is running. Individual firewall
rules require additional review.

Recommendation:
Regularly review firewall rules and permitted services.

### Finding 2: SSH Service

Status: Inactive
Risk: Low

The SSH service is not currently running.

Recommendation:
Keep unnecessary remote access services disabled.

### Finding 3: Listening Network Ports

Status: Review Required
Risk: Undetermined

Multiple listening network sockets were identified.
TCP port 27500 was associated with the passimd process.

Recommendation:
Verify the installed package and confirm that all
listening services are necessary and authorized.

### Finding 4: Sensitive File Permissions

Status: Restricted
Risk: Low

/etc/passwd permissions: 644
/etc/shadow permissions: 000

Both files are owned by root.

Recommendation:
Maintain restricted permissions and monitor
unauthorized changes.

### Finding 5: Password Aging

Status: Policy Review Required

PASS_MAX_DAYS: 99999
PASS_MIN_DAYS: 0
PASS_WARN_AGE: 7

Recommendation:
Review password policies against organizational
requirements and modern authentication guidance.

### Finding 6: SELinux

Status: Enforcing
Risk: Low

SELinux is actively enforcing access control policies.

Recommendation:
Maintain enforcing mode and investigate policy
violations when necessary.

## Conclusion

The audit identified several positive security
controls, including an active firewall, restricted
sensitive file permissions, and SELinux enforcement.

Further investigation of listening services and
authentication policies is recommended.

## Limitations

This audit is a foundational security assessment,
not a comprehensive vulnerability scan or penetration
test. Risk classifications are preliminary.

## Privacy Notice

This report is a sanitized summary of a laboratory
security assessment. Private network addresses and
unnecessary system identifiers have been excluded.

