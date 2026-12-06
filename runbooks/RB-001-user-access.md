# RB-001 — Recuperación de acceso de usuarios

## Objetivo

Diagnosticar problemas de acceso de usuarios de Active
Directory y recuperar el servicio cuando corresponda.

## Requisitos

- Herramientas RSAT.
- Conectividad con el dominio.
- Cuenta de soporte con permisos delegados.
- Solicitud de soporte autorizada.

## Diagnóstico inicial

1. Identificar al usuario afectado.
2. Verificar su identidad según el procedimiento autorizado.
3. Registrar el mensaje de error.
4. Consultar el estado de la cuenta.
5. Comprobar si el problema afecta a otros usuarios.

## Consulta mediante PowerShell

    Get-ADUser -Identity hr.user01 -Properties LockedOut,PasswordExpired,Enabled

También puede utilizarse el script Get-ADUserDiagnostics.ps1.

## Resolución según el diagnóstico

| Estado | Acción |
|---|---|
| Cuenta bloqueada | Desbloquear mediante permisos delegados |
| Contraseña olvidada | Restablecer previa autorización |
| Contraseña vencida | Gestionar el cambio correspondiente |
| Cuenta deshabilitada | Verificar autorización y escalar |
| Cuenta sin anomalías | Investigar conectividad y autenticación |

## Desbloqueo de cuenta

    Unlock-ADAccount -Identity hr.user01

No restablecer la contraseña si el desbloqueo es suficiente.

## Restablecimiento de contraseña

Utilizar Active Directory Users and Computers mediante
una cuenta con permisos delegados.

No registrar contraseñas en tickets, scripts, capturas
ni archivos de documentación.

## Validación

- Comprobar el estado actualizado de la cuenta.
- Solicitar al usuario que verifique el inicio de sesión.
- Confirmar la recuperación del acceso.
- Documentar y cerrar la solicitud.

## Escalamiento

Escalar cuando se detecten bloqueos recurrentes,
cuentas privilegiadas, operaciones fuera del alcance
delegado o posibles incidentes de seguridad.

## Referencias internas

- [Script de diagnóstico](../scripts/powershell/Get-ADUserDiagnostics.ps1)
- [INC-002: Restablecimiento](../incidents/INC-002-password-reset.md)
- [INC-003: Cuenta bloqueada](../incidents/INC-003-account-lockout.md)
- [Delegación de Help Desk](../docs/04-helpdesk.md)

[Volver al catálogo](README.md)
