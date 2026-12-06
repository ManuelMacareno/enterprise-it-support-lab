# 04. Help Desk y delegación de permisos

## Objetivo

Simular las funciones de un operador de soporte técnico de
primer nivel mediante una cuenta con permisos limitados,
aplicando el principio de mínimo privilegio.

## Configuración

| Parámetro | Valor |
|---|---|
| Cuenta de soporte | helpdesk.tier1 |
| Grupo de seguridad | GG_HelpDesk |
| Nivel de soporte simulado | Tier 1 |
| Herramientas | RSAT y PowerShell |
| Alcance de delegación | Corporate/Employees |

La cuenta de soporte no pertenece al grupo de administradores
del dominio ni al grupo de administradores locales de PC01.

## Permisos delegados

Se configuró la delegación de tareas administrativas sobre
los usuarios ubicados en la unidad organizativa Employees.

Las operaciones contempladas fueron el restablecimiento
de contraseñas y el desbloqueo de cuentas.

## Escenario 1. Restablecimiento de contraseña

Se simuló una solicitud de asistencia de un empleado
que necesitaba recuperar el acceso a su cuenta.

El operador de soporte realizó el restablecimiento de la
contraseña mediante los permisos delegados en Active Directory.

Posteriormente se comprobó que el empleado podía volver
a iniciar sesión correctamente.

## Escenario 2. Desbloqueo de cuenta

Se configuró temporalmente una política granular de
contraseñas para generar un bloqueo controlado.

| Parámetro temporal | Valor |
|---|---|
| Usuario de prueba | hr.user01 |
| Umbral de bloqueo | 5 intentos fallidos |
| Duración del bloqueo | 30 minutos |
| Ventana de observación | 15 minutos |

Se generaron intentos de autenticación incorrectos hasta
provocar el bloqueo de la cuenta.

El operador de Help Desk verificó el estado de la cuenta,
realizó el desbloqueo mediante RSAT y comprobó que el
usuario recuperaba el acceso sin cambiar su contraseña.

## Pruebas de mínimo privilegio

Además de comprobar las operaciones autorizadas, se
realizaron pruebas negativas para verificar los límites
de la delegación.

| Operación | Resultado |
|---|---|
| Restablecer contraseña de empleado | Permitido |
| Desbloquear cuenta de empleado | Permitido |
| Restablecer contraseña fuera del alcance delegado | Denegado |
| Modificar atributos no autorizados | Denegado |

Estas comprobaciones demuestran que el operador puede
realizar las tareas de soporte evaluadas sin disponer
de privilegios administrativos generales.

## Limpieza del entorno

Una vez finalizadas las pruebas se eliminaron la política
granular temporal y la cuenta administrativa de prueba.

Se conservó la cuenta de soporte y su delegación operativa.

## Evidencias

- [Validación de cuenta Help Desk](../evidence/04-helpdesk/39-helpdesk-account-validation.png)
- [Delegación de restablecimiento](../evidence/04-helpdesk/40-helpdesk-password-reset-delegation.png)
- [Delegación de desbloqueo](../evidence/04-helpdesk/41-helpdesk-account-unlock-delegation.png)
- [Validación de restablecimiento](../evidence/04-helpdesk/44-helpdesk-password-reset-validation.png)
- [Recuperación del acceso](../evidence/04-helpdesk/45-password-reset-user-access-recovery.png)
- [Detección de cuenta bloqueada](../evidence/04-helpdesk/48-ad-account-lockout-validation.png)
- [Desbloqueo mediante RSAT](../evidence/04-helpdesk/49-helpdesk-account-unlock-rsat.png)
- [Validación del desbloqueo](../evidence/04-helpdesk/50-helpdesk-account-unlock-validation.png)
- [Restablecimiento no autorizado](../evidence/04-helpdesk/52-helpdesk-unauthorized-password-reset.png)
- [Modificación no autorizada](../evidence/04-helpdesk/53-helpdesk-unauthorized-attribute-modification.png)
- [Limpieza posterior a las pruebas](../evidence/04-helpdesk/54-post-testing-cleanup-validation.png)

## Competencias demostradas

Administración de usuarios, Active Directory, RSAT,
restablecimiento de contraseñas, desbloqueo de cuentas,
diagnóstico de problemas de acceso, delegación administrativa
y aplicación del principio de mínimo privilegio.

## Alcance

Los escenarios fueron ejecutados en un laboratorio personal
con cuentas ficticias. No corresponden a tickets de una
organización real.

[Volver al inicio](../README.md)
