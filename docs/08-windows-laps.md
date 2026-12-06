# 08. Windows LAPS

## Objetivo

Implementar una solución centralizada para administrar
las contraseñas de las cuentas administrativas locales
de las estaciones de trabajo.

Windows Local Administrator Password Solution permite
gestionar y rotar estas credenciales, reduciendo los
riesgos asociados a contraseñas administrativas
compartidas o reutilizadas.

## Requisitos previos

- Active Directory operativo.
- Nivel funcional compatible con cifrado de contraseñas.
- Módulo de PowerShell de Windows LAPS disponible.
- Cuenta administrativa local habilitada en PC01.
- Respaldo previo del estado del sistema de DC01.

## Implementación

Se realizó la extensión del esquema de Active Directory
para incorporar los atributos necesarios de Windows LAPS.

Posteriormente se delegaron los permisos requeridos para
que los equipos de la OU Workstations pudieran actualizar
sus propios atributos de contraseña.

Se revisaron los permisos extendidos asociados a la
lectura de las credenciales administradas.

## Configuración

| Parámetro | Valor |
|---|---|
| GPO | GPO-Workstations-WindowsLAPS |
| Alcance | Corporate/Workstations |
| Destino de respaldo | Active Directory |
| Cuenta administrada | LocalAdmin |
| Longitud | 24 caracteres |
| Complejidad | Caracteres variados con legibilidad mejorada |
| Vigencia | 30 días |
| Cifrado | Habilitado |
| Descifrado autorizado | Domain Admins |
| Protección de expiración | Habilitada |
| Gestión automática de cuenta | No configurada |

## Validación del procesamiento

Se aplicaron las políticas correspondientes en PC01
y se inició el procesamiento de Windows LAPS.

Se consultaron los eventos operativos del servicio
y los metadatos de la contraseña almacenada en AD.

La información obtenida confirmó el almacenamiento
cifrado y el descifrado autorizado de la credencial.

## Control de acceso

| Prueba | Resultado |
|---|---|
| Consulta autorizada de metadatos | Correcta |
| Origen de contraseña | EncryptedPassword |
| Estado de descifrado autorizado | Success |
| Elevación con cuenta LocalAdmin | Correcta |
| Consulta desde Help Desk Tier 1 | Sin contraseña devuelta |

La prueba de Help Desk confirmó que la consulta
realizada no devolvió la contraseña administrada.

No se registró un mensaje explícito de denegación,
por lo que el resultado se documenta como ausencia
de devolución de la credencial.

## Rotación de contraseña

Se inició una rotación manual mediante Reset-LapsPassword.

Posteriormente se compararon los metadatos anteriores
y posteriores de la contraseña almacenada en AD.

Se verificaron el cambio de la fecha de actualización,
la nueva expiración y el almacenamiento cifrado.

## Evidencias

- [Prerrequisitos del dominio](../evidence/08-windows-laps/108a-windows-laps-prerequisites.png)
- [Módulo Windows LAPS](../evidence/08-windows-laps/108b-windows-laps-module-validation.png)
- [Extensión del esquema](../evidence/08-windows-laps/113-windows-laps-schema-extension-validation.png)
- [Permisos de equipos](../evidence/08-windows-laps/114-windows-laps-computer-self-permission.png)
- [Auditoría de permisos](../evidence/08-windows-laps/115-windows-laps-extended-rights-audit.png)
- [Configuración de GPO](../evidence/08-windows-laps/117-windows-laps-gpo-policy-settings.png)
- [Procesamiento de políticas](../evidence/08-windows-laps/119-windows-laps-policy-processing-events.png)
- [Almacenamiento cifrado](../evidence/08-windows-laps/120-windows-laps-encrypted-password-backup.png)
- [Acceso administrativo autorizado](../evidence/08-windows-laps/121-windows-laps-authorized-administrative-access.png)
- [Consulta desde cuenta no autorizada](../evidence/08-windows-laps/122-windows-laps-unauthorized-password-retrieval.png)
- [Rotación de contraseña](../evidence/08-windows-laps/124-windows-laps-password-rotation-validation.png)

## Competencias demostradas

Windows LAPS, administración de credenciales,
Active Directory, extensión de esquema, delegación
de permisos, GPO, cifrado y rotación de contraseñas.

## Limitaciones

La solución se implementó sobre una única estación
de trabajo. No se evaluó el despliegue masivo.

La rotación se verificó mediante metadatos y eventos,
sin realizar una prueba de autenticación utilizando
la contraseña anterior.

No se publican contraseñas administrativas ni valores
de credenciales recuperadas.

[Volver al inicio](../README.md)
