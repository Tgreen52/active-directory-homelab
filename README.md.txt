# Active Directory Homelab

A fully functional Active Directory homelab built with VirtualBox and Windows Server 2022.

## What I Built
- Domain Controller (DC01) running Windows Server 2022
- Windows 10 Client (CLIENT01) joined to the domain
- Active Directory with Organizational Units and domain users
- Bulk user creation with PowerShell and CSV
- Group Policy Objects for security

## Technologies Used
- VirtualBox
- Windows Server 2022
- Windows 10
- PowerShell
- Active Directory

## Scripts
| Script | Description |
|---|---|
| Install-ADDS.ps1 | Installs and configures Active Directory |
| Create-Users.ps1 | Bulk creates users from a CSV file |
| Configure-GPOs.ps1 | Configures Group Policy Objects |

## Group Policies Configured
| Policy | Description |
|---|---|
| Password Policy | Minimum 10 chars, 90 day expiry, complexity enabled |
| Lock Screen Policy | Auto locks after 15 minutes of inactivity |
| Disable USB Storage | Prevents users from using USB storage devices |

## Network Setup
- Domain: home