# INC-002 — Restablecimiento de contraseña

| Campo | Valor |
|---|---|
| Categoría | Identidades y autenticación |
| Tipo | Solicitud de soporte simulada |
| Nivel | Help Desk Tier 1 |
| Usuario | sales.user01 |
| Operador | helpdesk.tier1 |
| Equipo | PC01 |
| Estado | Resuelto |

## Descripción

Se simuló una solicitud de recuperación de acceso
mediante el restablecimiento de la contraseña de
un empleado del departamento Sales.

## Impacto

El escenario representa la imposibilidad de utilizar
los recursos corporativos mientras el usuario no
disponga de credenciales válidas.

## Diagnóstico

Se identificó la cuenta de Active Directory y se
comprobó que pertenecía a la unidad organizativa
incluida en el alcance de delegación de Help Desk.

## Resolución

1. Acceder a las herramientas de administración con
   la cuenta helpdesk.tier1.
2. Localizar la cuenta sales.user01.
3. Restablecer la contraseña mediante los permisos delegados.
4. Comprobar el resultado de la operación.
5. Validar el inicio de sesión del usuario.

## Validación

El usuario recuperó el acceso correctamente.

La operación fue realizada sin utilizar una cuenta
de administrador del dominio.

## Evidencias

- [Restablecimiento](../evidence/04-helpdesk/43-helpdesk-password-reset-success.png)
- [Validación](../evidence/04-helpdesk/44-helpdesk-password-reset-validation.png)
- [Recuperación de acceso](../evidence/04-helpdesk/45-password-reset-user-access-recovery.png)

[Volver al registro](README.md)
