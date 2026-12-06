# Scripts de administración y diagnóstico

Esta sección contiene scripts de automatización,
inventario y diagnóstico relacionados con el laboratorio.

## Bash

| Script | Función |
|---|---|
| [create-dc01.sh](bash/create-dc01.sh) | Creación del controlador de dominio |
| [create-fs01.sh](bash/create-fs01.sh) | Creación del servidor de archivos |
| [create-pc01.sh](bash/create-pc01.sh) | Creación de la estación de trabajo |

Los scripts Bash requieren Fedora o un entorno Linux
compatible con KVM/QEMU, libvirt y virt-install.

Se deben revisar las rutas de almacenamiento, medios
de instalación y recursos asignados antes de ejecutarlos.

## PowerShell

| Script | Función |
|---|---|
| [Get-ADInventory.ps1](powershell/Get-ADInventory.ps1) | Inventario y validación de usuarios |
| [Get-ADUserDiagnostics.ps1](powershell/Get-ADUserDiagnostics.ps1) | Diagnóstico de cuentas de usuario |
| [Test-WorkstationHealth.ps1](powershell/Test-WorkstationHealth.ps1) | Diagnóstico de conectividad y dominio |
| [Test-DomainPasswordPolicy.ps1](powershell/Test-DomainPasswordPolicy.ps1) | Auditoría de políticas de contraseñas |

## Requisitos

- Windows PowerShell 5.1.
- Módulo ActiveDirectory cuando corresponda.
- Herramientas RSAT para administración remota.
- Permisos adecuados para cada operación.
- Conectividad con la infraestructura del dominio.

## Seguridad

Los scripts de PowerShell publicados en esta sección
realizan consultas y comprobaciones de diagnóstico.

No contienen contraseñas incorporadas, no restablecen
credenciales ni modifican políticas de seguridad.

Los scripts Bash de creación de máquinas virtuales sí
realizan cambios en el entorno de virtualización.

## Estado de validación

Los scripts PowerShell fueron reconstruidos y organizados
a partir de procedimientos ejecutados durante el laboratorio.

Las operaciones originales cuentan con evidencias de
validación. Las versiones consolidadas de los scripts
requieren pruebas individuales antes de su uso operativo.

[Volver al inicio](../README.md)
