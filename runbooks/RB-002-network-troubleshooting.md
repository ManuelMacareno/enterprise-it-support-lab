# RB-002 — Diagnóstico de conectividad de red

## Objetivo

Identificar problemas de direccionamiento, resolución
DNS y conectividad con los servicios corporativos.

## Diagnóstico inicial

Determinar si el problema afecta a una estación,
a varios equipos o a un servicio específico.

Registrar los síntomas antes de modificar la red.

## Paso 1. Configuración IP

    ipconfig /all
    Get-NetIPConfiguration

Verificar dirección IPv4, máscara, puerta de enlace,
servidores DNS y configuración DHCP.

Una dirección APIPA dentro de 169.254.0.0/16 puede
indicar que el equipo no obtuvo una concesión DHCP.

## Paso 2. Resolución DNS

    Resolve-DnsName dc01.corp.example.test
    Resolve-DnsName fs01.corp.example.test

Comprobar que los nombres resuelvan a las direcciones
esperadas dentro de la red corporativa.

## Paso 3. Conectividad con servicios

    Test-NetConnection dc01.corp.example.test -Port 88
    Test-NetConnection dc01.corp.example.test -Port 389
    Test-NetConnection fs01.corp.example.test -Port 445

Estas pruebas comprueban conectividad TCP, pero no
garantizan por sí solas el funcionamiento completo
de los protocolos evaluados.

## Paso 4. Canal seguro

En una estación miembro del dominio, ejecutar con
los permisos administrativos correspondientes:

    Test-ComputerSecureChannel

No utilizar esta comprobación en controladores
de dominio ni reparar automáticamente el canal seguro.

## Interpretación

| Hallazgo | Acción |
|---|---|
| Direccionamiento APIPA | Revisar disponibilidad de DHCP |
| Resolución DNS incorrecta | Revisar servidores DNS configurados |
| Puerto TCP inaccesible | Investigar servicio, red y firewall |
| Canal seguro incorrecto | Investigar y escalar antes de reparar |
| Fallo generalizado | Revisar infraestructura central |

## Validación

Repetir las comprobaciones después de resolver
el problema y verificar el servicio afectado
desde la perspectiva del usuario.

## Referencias internas

- [Script de diagnóstico](../scripts/powershell/Test-WorkstationHealth.ps1)
- [INC-006: Problema DHCP](../incidents/INC-006-dhcp-failure.md)
- [Configuración de estación](../docs/03-workstation.md)
- [Active Directory y redes](../docs/02-active-directory.md)

[Volver al catálogo](README.md)
