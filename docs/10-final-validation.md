# 10. Validación final de infraestructura

## Objetivo

Verificar el estado operativo de la infraestructura
después de completar las fases de implementación,
administración, seguridad y recuperación.

## Controlador de dominio DC01

| Servicio | Estado |
|---|---|
| Active Directory Domain Services | Running |
| DNS | Running |
| DHCP Server | Running |
| Netlogon | Running |
| Kerberos Key Distribution Center | Running |
| DFS Replication | Running |
| Active Directory Web Services | Running |

## Inventario de Active Directory

| Indicador | Resultado |
|---|---:|
| Empleados | 50 |
| Equipos de dominio | 3 |
| Políticas de grupo | 5 |

## Servidor de archivos FS01

| Comprobación | Resultado |
|---|---|
| Canal seguro con el dominio | True |
| Administración remota Kerberos | Correcta |
| Servicio SMB | Running |
| Volumen CorporateData | Healthy |
| Sistema de archivos | NTFS |
| Recursos compartidos | 6 |
| Access Based Enumeration | Habilitada |

## Estación de trabajo PC01

| Comprobación | Resultado |
|---|---|
| Pertenencia al dominio | True |
| Canal seguro con el dominio | True |
| Resolución DNS de DC01 | 192.168.50.10 |
| Resolución DNS de FS01 | 192.168.50.20 |
| Conectividad SMB TCP 445 | True |

## Plataforma de virtualización

Se verificó el funcionamiento simultáneo de las
tres máquinas virtuales mediante virsh.

| Componente | Estado |
|---|---|
| DC01 | Running |
| FS01 | Running |
| PC01 | Running |
| Red corp-lab | Activa y persistente |
| Pool it-lab | Activo |

## Consumo de recursos

La infraestructura completa se ejecutó sobre un
equipo con Ryzen 5 3600 y 16 GB de RAM.

Durante la comprobación final se observaron
aproximadamente 89 GiB de almacenamiento utilizado
y 131 GiB disponibles en el SSD del laboratorio.

Estos valores representan una medición puntual,
no una prueba de rendimiento bajo carga.

## Resumen de resultados

| Área | Estado |
|---|---|
| Virtualización | Validada |
| Identidades y servicios de red | Validados |
| Autenticación de usuarios | Validada |
| Delegación de Help Desk | Validada |
| Recursos SMB y permisos | Validados |
| Asignación de unidades mediante GPO | Validada |
| Configuraciones de seguridad evaluadas | Validadas |
| Windows LAPS | Validado |
| Restauración de GPO | Validada |
| Recuperación de archivo | Validada |

## Evidencias finales

- [Inventario de respaldos](../evidence/09-backup-recovery/131-final-backup-inventory.png)
- [Controlador de dominio](../evidence/10-final-validation/132-final-domain-controller-validation.png)
- [Servidor de archivos](../evidence/10-final-validation/133-final-file-server-validation.png)
- [Estación de trabajo](../evidence/10-final-validation/134-final-workstation-validation.png)
- [Hipervisor](../evidence/10-final-validation/135-final-hypervisor-validation.png)

## Conclusión

El laboratorio permitió implementar y administrar una
infraestructura corporativa simulada, integrando
servicios de identidad, redes, almacenamiento,
seguridad y soporte técnico.

Además de la configuración de servicios, se
ejecutaron pruebas de acceso autorizado y denegado,
resolución de incidentes y recuperación de información.

Los resultados demuestran las competencias prácticas
evaluadas dentro del alcance del laboratorio.

## Limitaciones generales

- Un único host físico.
- Un único controlador de dominio.
- Una única estación de trabajo.
- Ausencia de alta disponibilidad.
- Respaldos sobre el mismo dispositivo físico.
- Restauración completa de AD no evaluada.
- Ausencia de pruebas de carga y escalabilidad.
- Ausencia de una auditoría integral de seguridad.

El entorno fue desarrollado con fines educativos
y de demostración profesional, utilizando usuarios
y datos ficticios.

[Volver al inicio](../README.md)
