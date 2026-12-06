# INC-012 — Recuperación de archivo eliminado

| Campo | Valor |
|---|---|
| Categoría | Respaldo y recuperación |
| Tipo | Incidente simulado |
| Servidor afectado | FS01 |
| Recurso | Finance |
| Destino de respaldo | DC01 |
| Estado | Resuelto |

## Descripción

Se simuló la eliminación accidental de un archivo
ubicado en un recurso compartido corporativo.

## Impacto

La pérdida de un documento podría impedir
la continuidad de las tareas de un empleado.

## Diagnóstico

Se verificó la ausencia del archivo original
y la disponibilidad de una copia de respaldo.

## Resolución

1. Identificar el archivo afectado.
2. Localizar la copia de respaldo.
3. Verificar la integridad de la copia.
4. Restaurar el archivo en su ubicación original.
5. Calcular el hash SHA-256 del archivo recuperado.
6. Comparar el resultado con el hash original.

## Validación

| Comprobación | Resultado |
|---|---|
| Archivo original eliminado | Confirmado |
| Respaldo disponible | True |
| Archivo restaurado | True |
| Integridad SHA-256 | True |

El contenido recuperado coincide con el original.

La prueba no incluye la recuperación de las ACL
originales ni un escenario de fallo del disco físico.

## Evidencias

- [Integridad del respaldo](../evidence/09-backup-recovery/128-file-backup-integrity-validation.png)
- [Pérdida simulada](../evidence/09-backup-recovery/129-simulated-file-loss-validation.png)
- [Recuperación e integridad](../evidence/09-backup-recovery/130-file-recovery-sha256-validation.png)

[Volver al registro](README.md)
