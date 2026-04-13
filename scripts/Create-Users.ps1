# Import Active Directory Module
Import-Module ActiveDirectory

# Import users from CSV
$users = Import-Csv "C:\scripts\users.csv"

foreach ($user in $users) {
    
    # Check if user already exists
    if (Get-ADUser -Filter {SamAccountName -eq $user.Username} -ErrorAction SilentlyContinue) {
        Write-Host "User $($user.Username) already exists - skipping" -ForegroundColor Yellow
    }
    else {
        # Create the user
        New-ADUser `
            -Name "$($user.FirstName) $($user.LastName)" `
            -GivenName $user.FirstName `
            -Surname $user.LastName `
            -SamAccountName $user.Username `
            -UserPrincipalName "$($user.Username)@homelab.local" `
            -AccountPassword (ConvertTo-SecureString $user.Password -AsPlainText -Force) `
            -Enabled $true `
            -Path "CN=Users,DC=homelab,DC=local"

        Write-Host "Created user: $($user.Username)" -ForegroundColor Green
    }
}

Write-Host "Done!" -ForegroundColor Cyan