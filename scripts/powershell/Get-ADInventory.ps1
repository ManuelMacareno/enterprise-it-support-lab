# Inventario de usuarios y grupos de Active Directory.
# Ejecutar en DC01 o desde un equipo con RSAT.

#Requires -Version 5.1
#Requires -Modules ActiveDirectory

$ErrorActionPreference = "Stop"

$Domain = Get-ADDomain
$Base = "OU=Employees,OU=Corporate,$($Domain.DistinguishedName)"

$Departments = [ordered]@{
    IT         = 5
    HR         = 5
    Finance    = 8
    Sales      = 12
    Operations = 20
}

Write-Host "=== ACTIVE DIRECTORY INVENTORY ===" -ForegroundColor Cyan

$Users = @(Get-ADUser -Filter * -SearchBase $Base)

[pscustomobject]@{
    Domain        = $Domain.DNSRoot
    TotalUsers    = $Users.Count
    EnabledUsers  = @($Users | Where-Object Enabled).Count
    DisabledUsers = @($Users | Where-Object { -not $_.Enabled }).Count
    Computers     = @(Get-ADComputer -Filter *).Count
} | Format-List

Write-Host "=== DEPARTMENT VALIDATION ===" -ForegroundColor Cyan

$Results = foreach ($Department in $Departments.Keys) {
    $OU = "OU=$Department,$Base"
    $Group = "GG_$Department"

    $DepartmentUsers = @(Get-ADUser -Filter * -SearchBase $OU)
    $Members = @(Get-ADGroupMember -Identity $Group)

    $Missing = @(
        $DepartmentUsers | Where-Object {
            $_.DistinguishedName -notin $Members.DistinguishedName
        }
    )

    [pscustomobject]@{
        Department = $Department
        Expected   = $Departments[$Department]
        Actual     = $DepartmentUsers.Count
        Missing    = $Missing.Count
        Valid      = (
            $DepartmentUsers.Count -eq $Departments[$Department] -and
            $Missing.Count -eq 0
        )
    }
}

$Results | Format-Table -AutoSize
