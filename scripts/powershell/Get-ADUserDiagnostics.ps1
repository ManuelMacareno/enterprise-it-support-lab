# Diagnostico de cuentas de usuario para Help Desk.
# No modifica atributos ni contrasenas.

#Requires -Version 5.1
#Requires -Modules ActiveDirectory

param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Username
)

$ErrorActionPreference = "Stop"

$Properties = @(
    "LockedOut"
    "PasswordExpired"
    "PasswordLastSet"
    "PasswordNeverExpires"
    "LastLogonDate"
    "BadPwdCount"
    "AccountExpirationDate"
    "Department"
)

try {
    $User = Get-ADUser -Identity $Username -Properties $Properties

    Write-Host "=== USER ACCOUNT DIAGNOSTICS ===" -ForegroundColor Cyan

    $User | Select-Object `
        Name,
        SamAccountName,
        UserPrincipalName,
        Department,
        Enabled,
        LockedOut,
        PasswordExpired,
        PasswordLastSet,
        PasswordNeverExpires,
        LastLogonDate,
        BadPwdCount,
        AccountExpirationDate |
        Format-List

    Write-Host "=== DIAGNOSTIC FINDINGS ===" -ForegroundColor Cyan

    $Issues = @()

    if (-not $User.Enabled) {
        $Issues += "Account is disabled"
    }

    if ($User.LockedOut) {
        $Issues += "Account is locked"
    }

    if ($User.PasswordExpired) {
        $Issues += "Password is expired"
    }

    if ($User.AccountExpirationDate -and
        $User.AccountExpirationDate -lt (Get-Date)) {
        $Issues += "Account has expired"
    }

    if ($Issues.Count -eq 0) {
        Write-Host "No account-state issues detected" -ForegroundColor Green
    }
    else {
        $Issues | ForEach-Object {
            Write-Warning $_
        }
    }
}
catch {
    Write-Error "Account query failed: $($_.Exception.Message)"
}
