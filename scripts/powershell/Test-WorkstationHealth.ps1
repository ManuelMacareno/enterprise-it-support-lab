# Diagnostico de estaciones de trabajo Windows.
# Ejecutar como administrador local o del dominio.

#Requires -Version 5.1
#Requires -RunAsAdministrator

param(
    [string]$DomainController = "dc01.corp.example.test",
    [string]$FileServer = "fs01.corp.example.test"
)

$Computer = Get-CimInstance Win32_ComputerSystem

if ($Computer.DomainRole -notin @(0, 1)) {
    throw "Run this script on a workstation, not a server"
}

Write-Host "=== COMPUTER INFORMATION ===" -ForegroundColor Cyan

$Computer | Format-List Name,Domain,PartOfDomain

Write-Host "=== NETWORK CONFIGURATION ===" -ForegroundColor Cyan

Get-NetIPConfiguration

Write-Host "=== DOMAIN TRUST ===" -ForegroundColor Cyan

if ($Computer.PartOfDomain) {
    try {
        Test-ComputerSecureChannel -ErrorAction Stop
    }
    catch {
        Write-Warning $_.Exception.Message
    }
}
else {
    Write-Warning "Computer is not joined to a domain"
}

Write-Host "=== DNS RESOLUTION ===" -ForegroundColor Cyan

foreach ($Target in @($DomainController, $FileServer)) {
    try {
        Resolve-DnsName -Name $Target -Type A -ErrorAction Stop |
            Select-Object Name,IPAddress |
            Format-Table -AutoSize
    }
    catch {
        Write-Warning "DNS resolution failed for $Target"
    }
}

Write-Host "=== SERVICE CONNECTIVITY ===" -ForegroundColor Cyan

$Tests = @(
    @{ Host = $DomainController; Port = 88; Service = "Kerberos" }
    @{ Host = $DomainController; Port = 389; Service = "LDAP" }
    @{ Host = $FileServer; Port = 445; Service = "SMB" }
)

$Results = foreach ($Test in $Tests) {
    $Reachable = Test-NetConnection `
        -ComputerName $Test.Host `
        -Port $Test.Port `
        -InformationLevel Quiet `
        -WarningAction SilentlyContinue

    [pscustomobject]@{
        Server    = $Test.Host
        Service   = $Test.Service
        Port      = $Test.Port
        Reachable = $Reachable
    }
}

$Results | Format-Table -AutoSize

Write-Host "=== GROUP POLICY SUMMARY ===" -ForegroundColor Cyan

gpresult /r /scope computer
