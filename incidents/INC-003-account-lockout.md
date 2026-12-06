# INC-003 — Cuenta de dominio bloqueada

| Campo | Valor |
|---|---|
| Categoría | Identidades y autenticación |
| Tipo | Incidente simulado |
| Nivel | Help Desk Tier 1 |
| Usuario | hr.user01 |
| Operador | helpdesk.tier1 |
| Estado | Resuelto |

## Descripción

Se generó un bloqueo controlado de una cuenta de
Active Directory mediante intentos fallidos de
autenticación.

## Impacto

El usuario no puede iniciar sesión ni utilizar
normalmente los recursos corporativos.

## Diagnóstico

Se consultó el estado de bloqueo de la cuenta
mediante las herramientas de Active Directory.

## Causa raíz

Se alcanzó el umbral de cinco intentos incorrectos
establecido mediante una política granular temporal.

## Resolución

1. Identificar la cuenta afectada.
2. Comprobar su estado de bloqueo.
3. Acceder a RSAT con la cuenta de Help Desk.
4. Desbloquear la cuenta mediante permisos delegados.
5. Verificar nuevamente su estado.
6. Comprobar el inicio de sesión.

## Validación

La cuenta fue desbloqueada correctamente y el usuario
recuperó el acceso sin cambiar su contraseña.

La política granular temporal fue eliminada al
finalizar las pruebas.

## Evidencias

- [Cuenta bloqueada](../evidence/04-helpdesk/47-domain-user-account-locked.png)
- [Diagnóstico](../evidence/04-helpdesk/48-ad-account-lockout-validation.png)
- [Desbloqueo mediante RSAT](../evidence/04-helpdesk/49-helpdesk-account-unlock-rsat.png)
- [Validación del desbloqueo](../evidence/04-helpdesk/50-helpdesk-account-unlock-validation.png)
- [Recuperación de acceso](../evidence/04-helpdesk/51-account-unlock-user-access-recovery.png)

[Volver al registro](README.md)
