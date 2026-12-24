# Define authorized departmental groups
$accessPolicy = @{
    HR      = "HR-Users"
    IT      = "IT-Users"
    Finance = "Finance-Users"
    Sales   = "Sales-Users"
}

# Define the six test employees
$testUsers = @(
    "David Brown",
    "Devon Long",
    "Gianna Davis",
    "Jessica Miller",
    "Mike Williams",
    "Sarah Small"
)

# Retrieve employee information
$users = Get-MgUser -All `
    -Property Id,DisplayName,Department,AccountEnabled `
    -ErrorAction Stop |
    Where-Object {
        $_.DisplayName -in $testUsers
    }

# Retrieve departmental security groups
$groups = Get-MgGroup -All `
    -Property Id,DisplayName,SecurityEnabled `
    -ErrorAction Stop |
    Where-Object {
        $_.DisplayName -in $accessPolicy.Values `
        -and $_.SecurityEnabled
    }

# Validate the lab inventory
if (@($users).Count -ne 6 -or
    @($groups).Count -ne 4) {
    throw "Unexpected lab inventory. Review users and groups."
}

# Store group membership information
$memberships = @{}

foreach ($group in $groups) {
    $memberships[$group.DisplayName] = @(
        Get-MgGroupMemberAsUser `
            -GroupId $group.Id `
            -All -Property Id `
            -ErrorAction Stop |
        Select-Object -ExpandProperty Id
    )
}

# Audit each employee
foreach ($user in $users) {

    $expected = $accessPolicy[$user.Department]

    $actual = @(
        foreach ($group in $groups) {
            if ($memberships[$group.DisplayName] -contains $user.Id) {
                $group.DisplayName
            }
        }
    )

    $findings = @()

    if ($user.AccountEnabled -eq $false) {
        $expected = $null

        if ($actual.Count -gt 0) {
            $findings += "Disabled account retains access"
        }
    }
    elseif (-not $expected) {
        $findings += "Department requires review"
    }
    else {
        if ($actual -notcontains $expected) {
            $findings += "Missing required access"
        }

        if ($actual | Where-Object { $_ -ne $expected }) {
            $findings += "Excess access"
        }
    }

    if ($findings.Count -eq 0) {
        $findings += "Compliant"
    }

    [PSCustomObject]@{
        Employee = $user.DisplayName
        Department = $user.Department
        Enabled = $user.AccountEnabled
        ExpectedGroup = $expected
        ActualGroups = $actual -join ", "
        Status = $findings -join "; "
    }
}