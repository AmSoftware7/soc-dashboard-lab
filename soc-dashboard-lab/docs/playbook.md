# Mini Incident Response Playbook (Lab)

## 1. Detect
- Splunk alert fires on suspicious activity (e.g., failed RDP brute-force, PowerShell script execution).

## 2. Analyze
- Review Sysmon events (Event ID 1: Process Create, 3: Network, 7: Image loaded).
- Inspect Windows Security logs for Logon Failures.
- Map to MITRE ATT&CK (e.g., T1110 Brute Force, T1059 PowerShell).

## 3. Contain
- Isolate the affected VM NIC (disable adapter or disconnect from lab network).
- Stop suspicious process (Task Manager or `Stop-Process`).

## 4. Eradicate
- Remove persistence (scheduled tasks/registry runs).
- Delete artifacts/tools used by attacker.

## 5. Recover
- Restore from a clean snapshot.
- Re-enable network and monitor closely.

## 6. Lessons Learned
- Tune detections and threshold.
- Add new correlation rules and dashboards.
- Document timelines and indicators.
