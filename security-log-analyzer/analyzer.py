
from collections import Counter
from pathlib import Path

# Find the sample log file
log_file = Path(__file__).parent / "sample-logs" / "auth.log"

successful_logins = 0
failed_logins = 0
failed_ips = Counter()

# Read and analyze each log entry
with log_file.open("r", encoding="utf-8") as file:
    for line in file:
        fields = line.strip().split()

        if len(fields) < 6:
            continue

        event = fields[3]
        ip_address = fields[5].removeprefix("ip=")

        if event == "login_success":
            successful_logins += 1

        elif event == "login_failed":
            failed_logins += 1
            failed_ips[ip_address] += 1

# Display the results
print("===== SECURITY LOG ANALYSIS =====")
print(f"Total successful logins: {successful_logins}")
print(f"Total failed logins: {failed_logins}")

print("\n===== SECURITY ALERTS =====")

alerts_found = False

for ip, count in sorted(failed_ips.items()):
    if count >= 3:
        print(f"ALERT: {ip} had {count} failed login attempts")
        alerts_found = True

if not alerts_found:
    print("No suspicious repeated login attempts detected.")

