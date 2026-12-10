
#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Running Linux Security Audit tests..."

# Test 1: Check Bash syntax
bash -n "$SCRIPT_DIR/audit.sh"
echo "PASS: Bash syntax is valid"

# Run the audit and capture its output
output=$(bash "$SCRIPT_DIR/audit.sh")

# Test 2: Verify all seven audit sections
for section in \
    "OPERATING SYSTEM" \
    "FIREWALL STATUS" \
    "SSH SERVICE STATUS" \
    "LISTENING NETWORK PORTS" \
    "SENSITIVE FILE PERMISSIONS" \
    "PASSWORD AGING SETTINGS" \
    "SELINUX STATUS"
do
    if grep -Fq "$section" <<< "$output"; then
        echo "PASS: $section"
    else
        echo "FAIL: Missing $section"
        exit 1
    fi
done

# Test 3: Verify audit completion
if grep -Fq "SECURITY AUDIT COMPLETE" <<< "$output"; then
    echo "PASS: Audit completed"
else
    echo "FAIL: Audit incomplete"
    exit 1
fi

echo ""
echo "All 9 checks passed successfully!"
