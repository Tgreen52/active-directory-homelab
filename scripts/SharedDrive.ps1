Import-Module ActiveDirectory

# Create the shared folder
New-Item -Path "C:\SharedDrive" -ItemType Directory
Write-Host "Created SharedDrive folder" -ForegroundColor Green

# Share the folder on the network
New-SmbShare -Name "SharedDrive" `
  -Path "C:\SharedDrive" `
  -FullAccess "HOMELAB\Domain Admins" `
  -ChangeAccess "HOMELAB\Domain Users" `
  -Description "Shared network drive for all domain users"
Write-Host "SharedDrive shared on network" -ForegroundColor Green

# Set NTFS permissions for Domain Users
$acl = Get-Acl "C:\SharedDrive"
$rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
    "HOMELAB\Domain Users","Modify","ContainerInherit,ObjectInherit",
    "None","Allow")
$acl.SetAccessRule($rule)
Set-Acl "C:\SharedDrive" $acl
Write-Host "NTFS permissions set" -ForegroundColor Green

# Verify the share
Get-SmbShare -Name "SharedDrive"

Write-Host "Shared network drive setup complete!" -ForegroundColor Cyan