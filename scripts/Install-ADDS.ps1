# Install Active Directory
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

# Promote to Domain Controller
Install-ADDSForest `
  -DomainName "homelab.local" `
  -DomainNetbiosName "HOMELAB" `
  -InstallDns:$true `
  -SafeModeAdministratorPassword `
    (ConvertTo-SecureString "P@ssword123!" -AsPlainText -Force) `
  -Force:$true