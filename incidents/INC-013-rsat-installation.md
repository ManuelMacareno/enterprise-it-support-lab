# INC-013 — Instalación pendiente de RSAT

| Campo | Valor |
|---|---|
| Categoría | Software y herramientas administrativas |
| Tipo | Incidente técnico |
| Equipo | PC01 |
| Componente | RSAT |
| Estado | Resuelto |

## Descripción

Durante la instalación de herramientas RSAT
en Windows 11 se detectó que la operación
permanecía pendiente de finalización.

## Impacto

El personal de soporte no podía utilizar
normalmente las herramientas necesarias para
administrar Active Directory.

## Diagnóstico

Se consultó el estado de instalación de las
capacidades de Windows relacionadas con RSAT.

El componente presentaba el estado InstallPending.

## Resolución

1. Verificar el estado de instalación.
2. Reiniciar la estación de trabajo.
3. Comprobar nuevamente las capacidades instaladas.
4. Validar la disponibilidad de las herramientas.

## Validación

La instalación quedó completada correctamente.

RSAT fue utilizado posteriormente para realizar
tareas de administración y desbloqueo de cuentas.

## Evidencias

- [Validación de instalación](../evidence/03-workstation/38-rsat-installation-validation.png)
- [Uso de RSAT en soporte técnico](../evidence/04-helpdesk/49-helpdesk-account-unlock-rsat.png)

[Volver al registro](README.md)
