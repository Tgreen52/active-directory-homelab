Import-Module ActiveDirectory

# Create Department OUs
$departments = @("IT", "HR", "Finance", "Sales", "Marketing", "Operations")

foreach ($dept in $departments) {
    New-ADOrganizationalUnit `
        -Name $dept `
        -Path "DC=homelab,DC=local" `
        -Description "$dept Department"
    Write-Host "Created OU: $dept" -ForegroundColor Green
}

# Create Department Security Groups
foreach ($dept in $departments) {
    New-ADGroup `
        -Name "$dept-Users" `
        -GroupScope Global `
        -GroupCategory Security `
        -Path "OU=$dept,DC=homelab,DC=local" `
        -Description "All $dept department users"
    Write-Host "Created group: $dept-Users" -ForegroundColor Green
}

# Create Department Users
$deptUsers = @{
    "IT"          = @("Alice Chen", "Bob Kumar")
    "HR"          = @("Carol White", "Dan Foster")
    "Finance"     = @("Eve Nakamura", "Frank Osei")
    "Sales"       = @("Grace Patel", "Henry Moore")
    "Marketing"   = @("Isla Torres", "Jack Brennan")
    "Operations"  = @("Karen Lima", "Leo Petrov")
}

foreach ($dept in $deptUsers.Keys) {
    foreach ($fullName in $deptUsers[$dept]) {
        $parts    = $fullName -split " "
        $first    = $parts[0]
        $last     = $parts[1]
        $username = ($first[0] + $last).ToLower()

        New-ADUser `
            -Name $fullName `
            -GivenName $first `
            -Surname $last `
            -SamAccountName $username `
            -UserPrincipalName "$username@homelab.local" `
            -AccountPassword (ConvertTo-SecureString "Password123!" -AsPlainText -Force) `
            -Enabled $true `
            -Path "OU=$dept,DC=homelab,DC=local"

        Add-ADGroupMember -Identity "$dept-Users" -Members $username
        Write-Host "Created $username in $dept" -ForegroundColor Green
    }
}

Write-Host "All done!" -ForegroundColor Cyan