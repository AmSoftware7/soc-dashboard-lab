<# 
Simulate authentication noise for LAB ONLY.
This does NOT attack real systems. It tries a harmless network connection with wrong creds to generate failed auth logs.
Run as standard user on your LAB Windows VM.
#>

$target = "localhost"
$tries = 10

Write-Host "Generating failed auth-like events (LAB ONLY)..."

for ($i = 1; $i -le $tries; $i++) {
    try {
        # Attempt to map an IPC$ share with a wrong password (will fail and log)
        cmd /c "net use \\$target\IPC$ wrongpass /user:fakeuser" | Out-Null
    } catch {
        # ignore
    }
    Start-Sleep -Milliseconds 500
}
Write-Host "Done."
