# Auditoria de la politica de contrasenas del dominio.
# Los valores esperados corresponden al laboratorio.

#Requires -Version 5.1
#Requires -Modules ActiveDirectory

$ErrorActionPreference = "Stop"

$Policy = Get-ADDefaultDomainPasswordPolicy

$Checks = @(
    @{
        Setting = "Minimum password length"
        Expected = 14
        Actual = $Policy.MinPasswordLength
    }
    @{
        Setting = "Password complexity"
        Expected = $true
        Actual = $Policy.ComplexityEnabled
    }
    @{
        Setting = "Password history"
        Expected = 24
        Actual = $Policy.PasswordHistoryCount
    }
    @{
        Setting = "Minimum password age (days)"
        Expected = 1
        Actual = $Policy.MinPasswordAge.TotalDays
    }
    @{
        Setting = "Maximum password age (days)"
        Expected = 0
        Actual = $Policy.MaxPasswordAge.TotalDays
    }
    @{
        Setting = "Reversible encryption"
        Expected = $false
        Actual = $Policy.ReversibleEncryptionEnabled
    }
    @{
        Setting = "Lockout threshold"
        Expected = 10
        Actual = $Policy.LockoutThreshold
    }
    @{
        Setting = "Lockout duration (minutes)"
        Expected = 15
        Actual = $Policy.LockoutDuration.TotalMinutes
    }
    @{
        Setting = "Observation window (minutes)"
        Expected = 15
        Actual = $Policy.LockoutObservationWindow.TotalMinutes
    }
)

Write-Host "=== DOMAIN PASSWORD POLICY AUDIT ===" -ForegroundColor Cyan

$Results = foreach ($Check in $Checks) {
    [pscustomobject]@{
        Setting   = $Check.Setting
        Expected  = $Check.Expected
        Actual    = $Check.Actual
        Compliant = ($Check.Expected -eq $Check.Actual)
    }
}

$Results | Format-Table -AutoSize

$Passed = @($Results | Where-Object Compliant).Count

Write-Host "`n=== SUMMARY ===" -ForegroundColor Cyan
Write-Host "Checks passed: $Passed/$($Results.Count)"
