# 09. Respaldo y recuperación

## Objetivo

Implementar mecanismos de respaldo y comprobar la
recuperación efectiva de configuraciones y archivos
ante escenarios controlados de pérdida de información.

## Respaldo del controlador de dominio

Se instaló Windows Server Backup en DC01 y se incorporó
un disco virtual dedicado al almacenamiento de respaldos.

| Parámetro | Valor |
|---|---|
| Servidor | DC01 |
| Herramienta | Windows Server Backup |
| Tipo de respaldo | System State |
| Volumen de destino | F: |
| Etiqueta | ADBackup |
| Capacidad virtual | 40 GiB |

El respaldo se realizó antes de extender el esquema
de Active Directory para implementar Windows LAPS.

Se verificó la finalización del respaldo y su
disponibilidad en el catálogo de recuperación.

## Respaldo de políticas de grupo

Se realizaron respaldos de las GPO antes de modificar
las configuraciones de seguridad y posteriormente
al finalizar la implementación.

El respaldo final incluye las cinco GPO operativas:

- Default Domain Policy.
- Default Domain Controllers Policy.
- GPO-Employees-DriveMaps.
- GPO-Workstations-SecurityBaseline.
- GPO-Workstations-WindowsLAPS.

## Escenario 1. Recuperación de una GPO

Se creó una GPO independiente, sin vincularla a ninguna
unidad organizativa, para realizar una prueba controlada.

| Etapa | Valor de configuración |
|---|---:|
| Configuración original | 100 |
| Configuración modificada | 999 |
| Configuración restaurada | 100 |

Se respaldó la política original, se modificó su valor
y posteriormente se ejecutó Restore-GPO.

La comprobación final confirmó que el valor restaurado
coincidía con el original.

La GPO de prueba fue eliminada al finalizar el escenario.

## Escenario 2. Recuperación de archivo eliminado

Se creó un archivo de prueba en el recurso Finance
de FS01 y se respaldó en el volumen F: de DC01.

El procedimiento incluyó:

1. Creación del archivo original.
2. Cálculo del hash SHA-256.
3. Copia del archivo al destino de respaldo.
4. Verificación de integridad de la copia.
5. Eliminación controlada del archivo original.
6. Restauración desde el respaldo.
7. Comparación de los hashes original y restaurado.

## Resultados

| Comprobación | Resultado |
|---|---|
| Respaldo System State | Exitoso |
| Catálogo de recuperación | Verificado |
| Respaldo final de cinco GPO | Exitoso |
| Restauración de GPO de prueba | Exitosa |
| Eliminación simulada de archivo | Confirmada |
| Restauración de archivo | Exitosa |
| Integridad SHA-256 | Verificada |

## Evidencias

- [Prerrequisitos del respaldo](../evidence/09-backup-recovery/110-dc01-system-state-backup-prerequisites.png)
- [Respaldo System State](../evidence/09-backup-recovery/111-dc01-system-state-backup-success.png)
- [Catálogo de recuperación](../evidence/09-backup-recovery/112-dc01-system-state-backup-catalog.png)
- [Respaldo final de GPO](../evidence/09-backup-recovery/125-post-hardening-gpo-backup.png)
- [Configuración original de GPO](../evidence/09-backup-recovery/126-gpo-recovery-test-baseline.png)
- [Restauración de GPO](../evidence/09-backup-recovery/127-gpo-backup-restoration-validation.png)
- [Integridad del respaldo de archivo](../evidence/09-backup-recovery/128-file-backup-integrity-validation.png)
- [Pérdida simulada](../evidence/09-backup-recovery/129-simulated-file-loss-validation.png)
- [Restauración e integridad SHA-256](../evidence/09-backup-recovery/130-file-recovery-sha256-validation.png)
- [Inventario final de respaldos](../evidence/09-backup-recovery/131-final-backup-inventory.png)

## Competencias demostradas

Windows Server Backup, respaldo de Active Directory,
administración y recuperación de GPO, recuperación
de archivos, PowerShell y validación de integridad.

## Limitaciones

Los discos virtuales de respaldo se encuentran en
el mismo dispositivo físico que las máquinas virtuales.

No se implementó una estrategia de respaldo 3-2-1.

El respaldo System State es anterior a Windows LAPS
y no se realizó una restauración completa de AD.

La recuperación de archivos se efectuó mediante copia
y restauración del contenido, sin evaluar la
restauración de las ACL originales.

No se establecieron objetivos formales de RPO y RTO.

[Volver al inicio](../README.md)
