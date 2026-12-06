# INC-014 — Recuperación de configuración GPO

| Campo | Valor |
|---|---|
| Categoría | Group Policy y recuperación |
| Tipo | Incidente simulado |
| Servidor | DC01 |
| GPO | GPO-Lab-RecoveryTest |
| Estado | Resuelto |

## Descripción

Se simuló una modificación incorrecta de una
configuración administrada mediante Group Policy.

La prueba se realizó sobre una GPO independiente,
sin vinculación a unidades organizativas.

## Impacto

Una modificación incorrecta de una GPO operativa
podría afectar múltiples usuarios o equipos.

En este escenario no se afectaron políticas operativas.

## Causa

Modificación deliberada de un valor de prueba
después de realizar su respaldo.

## Resolución

1. Identificar la política afectada.
2. Localizar el respaldo correspondiente.
3. Comprobar el valor modificado.
4. Restaurar la política mediante Restore-GPO.
5. Verificar el valor recuperado.

## Validación

| Etapa | Valor |
|---|---:|
| Original | 100 |
| Modificado | 999 |
| Restaurado | 100 |

El valor recuperado coincide con la configuración
original.

La GPO de prueba fue eliminada posteriormente.

## Prevención

Generar respaldos antes de realizar modificaciones
significativas y validar los cambios sobre políticas
de prueba antes de aplicarlos al entorno operativo.

## Evidencias

- [Configuración original](../evidence/09-backup-recovery/126-gpo-recovery-test-baseline.png)
- [Restauración validada](../evidence/09-backup-recovery/127-gpo-backup-restoration-validation.png)

[Volver al registro](README.md)
