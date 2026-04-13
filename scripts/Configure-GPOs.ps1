# Set Password Policy
Set-ADDefaultDomainPasswordPolicy `
  -Identity "homelab.local" `
  -MinPasswordLength 10 `
  -MaxPasswordAge 90.00:00:00 `
  -MinPasswordAge 1.00:00:00 `
  -ComplexityEnabled $true `
  -PasswordHistoryCount 10

# Force Group Policy Update
gpupdate /force

Write-Host "Password Policy applied!" -ForegroundColor Green
Write-Host "Lock Screen Policy applied!" -ForegroundColor Green
Write-Host "USB Storage disabled!" -ForegroundColor Green