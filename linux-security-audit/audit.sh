
#!/bin/bash

echo "======================================"
echo "       LINUX SECURITY AUDIT"
echo "======================================"

echo "Audit date: $(date)"

echo ""
echo "===== 1. OPERATING SYSTEM ====="
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "===== 2. FIREWALL STATUS ====="
systemctl is-active firewalld

echo ""
echo "===== 3. SSH SERVICE STATUS ====="
systemctl is-active sshd

echo ""
echo "===== 4. LISTENING NETWORK PORTS ====="
ss -tuln

echo ""
echo "===== 5. SENSITIVE FILE PERMISSIONS ====="
stat -c '%a %U %G %n' /etc/passwd /etc/shadow

echo ""
echo "===== 6. PASSWORD AGING SETTINGS ====="
grep -E '^[[:space:]]*PASS_(MAX_DAYS|MIN_DAYS|WARN_AGE)' /etc/login.defs

echo ""
echo "===== 7. SELINUX STATUS ====="
if command -v getenforce >/dev/null 2>&1; then
    getenforce
else
    echo "SELinux status unavailable"
fi

echo ""
echo "======================================"
echo "       SECURITY AUDIT COMPLETE"
echo "======================================"
