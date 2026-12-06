# 03. Estación de trabajo corporativa

## Objetivo

Implementar una estación de trabajo Windows integrada al dominio
corporativo para simular las actividades habituales de los empleados
y del personal de soporte técnico.

## Configuración

| Parámetro | Valor |
|---|---|
| Equipo | PC01 |
| Sistema operativo | Windows 11 Enterprise LTSC 2024 |
| Dominio | corp.example.test |
| Direccionamiento | DHCP |
| DNS | 192.168.50.10 |
| Unidad organizativa | Corporate/Workstations |

## Implementación

- Creación de la máquina virtual mediante KVM/QEMU.
- Instalación de Windows 11 y controladores VirtIO.
- Configuración de conectividad mediante DHCP.
- Incorporación de la estación al dominio.
- Ubicación del objeto de equipo en la OU Workstations.
- Instalación de herramientas RSAT.
- Validación de autenticación con usuarios del dominio.

## Herramientas de administración

Se instalaron las herramientas RSAT para administrar recursos
de Active Directory desde la estación de trabajo.

Esto permite realizar tareas de soporte sin necesidad de
iniciar sesión directamente en el controlador de dominio.

Durante la instalación se detectó un estado pendiente de
finalización, resuelto mediante el reinicio del equipo y
la posterior comprobación de las herramientas instaladas.

## Validación

| Prueba | Resultado |
|---|---|
| Obtención de dirección mediante DHCP | Correcto |
| Incorporación al dominio | Correcto |
| Autenticación de usuarios corporativos | Correcto |
| Instalación de RSAT | Correcto |
| Canal seguro con el dominio | True |
| Resolución DNS de DC01 y FS01 | Correcto |
| Conectividad SMB mediante TCP 445 | True |

## Evidencias

- [Hardware virtual](../evidence/03-workstation/20-pc01-virtual-hardware.png)
- [Controladores VirtIO](../evidence/03-workstation/21-pc01-virtio-storage-driver.png)
- [Configuración DHCP](../evidence/03-workstation/23-pc01-dhcp-configuration.png)
- [Incorporación al dominio](../evidence/03-workstation/26-pc01-domain-join.png)
- [Pertenencia al dominio](../evidence/03-workstation/27-pc01-domain-membership-validation.png)
- [Autenticación de usuario](../evidence/03-workstation/37-domain-user-authentication.png)
- [Instalación de RSAT](../evidence/03-workstation/38-rsat-installation-validation.png)
- [Validación final](../evidence/10-final-validation/134-final-workstation-validation.png)

## Competencias demostradas

Instalación y configuración de Windows, controladores,
conectividad de red, incorporación de equipos al dominio,
diagnóstico de autenticación y administración mediante RSAT.

[Volver al inicio](../README.md)
