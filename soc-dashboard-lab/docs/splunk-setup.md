# Splunk Setup (Lab Notes)

1. Install Splunk Enterprise on Ubuntu (management port 8089, web 8000).
2. Generate a Splunk token for API access (Settings → Tokens).
3. Install Universal Forwarder on Windows VMs.
4. Place/merge `configs/splunk_inputs.conf` into `C:\Program Files\SplunkUniversalForwarder\etc\system\local\inputs.conf`.
5. Install Sysmon and apply `configs/sysmon-example.xml`.
6. Verify events are visible in Splunk (Search & Reporting).
7. Create correlation searches (e.g., brute-force, PowerShell).
8. (Optional) Create a saved search that writes “alerts” to `index=main sourcetype=alert`.
