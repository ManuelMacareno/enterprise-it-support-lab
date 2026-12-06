# Enterprise IT Support Lab

![Estado](https://img.shields.io/badge/Estado-Completado-success)
![Windows Server](https://img.shields.io/badge/Windows_Server-2025-0078D4)
![Windows](https://img.shields.io/badge/Windows_11-Enterprise_LTSC-0078D4)
![PowerShell](https://img.shields.io/badge/PowerShell-Automatización-5391FE)
![Fedora](https://img.shields.io/badge/Fedora-KVM%2FQEMU-294172)

## Descripción

Laboratorio práctico de infraestructura y soporte técnico corporativo,
implementado desde cero para simular el entorno informático de una
organización de 50 empleados distribuidos en cinco departamentos.

El proyecto abarca la implementación, administración, resolución de
incidentes, seguridad y recuperación de servicios en un entorno
Windows centralizado sobre una plataforma de virtualización Linux.

Su objetivo es demostrar competencias prácticas aplicables a
posiciones de Soporte Técnico, Help Desk y Service Desk.

## Resultados del proyecto

| Indicador | Resultado |
|---|---:|
| Máquinas virtuales operativas | 3 |
| Empleados simulados | 50 |
| Departamentos | 5 |
| Recursos compartidos SMB | 6 |
| Políticas de grupo operativas | 5 |
| Pruebas de restauración exitosas | 2 |
| Capturas de evidencia recopiladas | 136 |

## Arquitectura

```mermaid
flowchart TD
    HOST["Fedora KDE - KVM/QEMU"]
    NET["corp-lab - 192.168.50.0/24"]

    HOST --> NET

    NET --- DC["DC01<br/>Windows Server 2025<br/>AD DS, DNS, DHCP"]
    NET --- FS["FS01<br/>Windows Server Core<br/>SMB, NTFS"]
    NET --- PC["PC01<br/>Windows 11 Enterprise LTSC<br/>RSAT, Help Desk"]

    classDef host fill:#e2e8f0,stroke:#64748b,color:#0f172a
    classDef server fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef storage fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef client fill:#ede9fe,stroke:#7c3aed,color:#4c1d95

    class HOST,NET host
    class DC server
    class FS storage
    class PC client
```

Dominio corporativo: `corp.example.test`.

[Consultar arquitectura detallada](diagrams/architecture.md)

## Tecnologías utilizadas

| Área | Tecnologías |
|---|---|
| Sistemas operativos | Windows Server 2025, Windows Server Core, Windows 11 Enterprise LTSC, Fedora |
| Virtualización | KVM/QEMU, libvirt, Virt-manager, VirtIO |
| Identidades | Active Directory Domain Services, LDAP, Kerberos |
| Redes | TCP/IP, DNS, DHCP, NAT, Wireshark |
| Administración | PowerShell, Bash, RSAT, WinRM |
| Recursos compartidos | SMB, NTFS, AGDLP |
| Seguridad | GPO, Windows LAPS, UAC, auditoría de eventos |
| Recuperación | Windows Server Backup, System State, SHA-256 |

## Competencias demostradas

### Soporte técnico y Help Desk

- Incorporación de equipos a un dominio corporativo.
- Administración de cuentas de usuario y grupos de seguridad.
- Restablecimiento de contraseñas y desbloqueo de cuentas.
- Delegación de permisos de Help Desk bajo el principio de mínimo privilegio.
- Diagnóstico de problemas de autenticación y acceso.
- Administración remota mediante RSAT y PowerShell.

### Infraestructura y redes

- Implementación de Active Directory, DNS y DHCP.
- Configuración de direccionamiento IP y redes virtuales.
- Análisis del proceso DHCP DORA mediante Wireshark.
- Administración de servidores Windows con y sin interfaz gráfica.
- Validación de servicios, conectividad y pertenencia al dominio.

### Gestión de recursos corporativos

- Aprovisionamiento masivo de 50 cuentas mediante PowerShell.
- Organización de usuarios y equipos mediante unidades organizativas.
- Implementación de permisos NTFS y SMB mediante el modelo AGDLP.
- Asignación automática de unidades de red mediante GPO.
- Validación de accesos autorizados y denegados.

### Seguridad informática

- Fortalecimiento de políticas de contraseñas y bloqueo de cuentas.
- Configuración centralizada de seguridad en estaciones de trabajo.
- Auditoría de eventos de autenticación.
- Implementación de Windows LAPS con almacenamiento cifrado en Active Directory.
- Validación del acceso autorizado y rotación de contraseñas administrativas.

### Respaldo y recuperación

- Respaldo del estado del sistema del controlador de dominio.
- Respaldo y restauración de políticas de grupo.
- Recuperación de archivos eliminados.
- Verificación de integridad mediante hashes SHA-256.

## Resolución de incidentes

Durante la implementación se diagnosticaron problemas técnicos reales
del laboratorio y se ejecutaron escenarios controlados de soporte.

| Caso | Actividad realizada |
|---|---|
| Conectividad DHCP | Diagnóstico de direccionamiento y disponibilidad del servicio |
| Autenticación de dominio | Verificación del acceso de usuarios corporativos |
| Restablecimiento de contraseña | Recuperación del acceso mediante permisos delegados |
| Cuenta bloqueada | Diagnóstico, desbloqueo y validación del acceso |
| Asignación de unidades de red | Corrección de la configuración de segmentación por grupos en GPO |
| Modificación incorrecta de GPO | Restauración desde un respaldo |
| Eliminación accidental de archivo | Recuperación y comprobación de integridad SHA-256 |

[Consultar documentación de incidentes](incidents/README.md)

## Evidencias destacadas

### Active Directory y aprovisionamiento de usuarios

![Validación de usuarios y grupos](evidence/02-active-directory/34-user-counts-and-group-membership-validation.png)

### Delegación de permisos de Help Desk

[Validación de restablecimiento de contraseña](evidence/04-helpdesk/44-helpdesk-password-reset-validation.png)

[Validación de desbloqueo de cuenta](evidence/04-helpdesk/50-helpdesk-account-unlock-validation.png)

[Prueba de operación no autorizada](evidence/04-helpdesk/52-helpdesk-unauthorized-password-reset.png)

### Seguridad y recursos compartidos

[Validación de acceso denegado entre departamentos](evidence/05-file-server/76-cross-department-access-denied.png)

[Corrección de segmentación de unidades de red](evidence/06-group-policy/87-gpo-targeting-sid-remediation-validation.png)

[Validación de políticas de seguridad](evidence/07-security-hardening/102-workstation-effective-security-settings.png)

[Validación de rotación de contraseña Windows LAPS](evidence/08-windows-laps/124-windows-laps-password-rotation-validation.png)

### Recuperación de servicios y archivos

[Restauración de una GPO](evidence/09-backup-recovery/127-gpo-backup-restoration-validation.png)

[Recuperación de archivo mediante SHA-256](evidence/09-backup-recovery/130-file-recovery-sha256-validation.png)

### Validación final de infraestructura

![Validación final de DC01](evidence/10-final-validation/132-final-domain-controller-validation.png)

[Servidor de archivos FS01](evidence/10-final-validation/133-final-file-server-validation.png)

[Estación de trabajo PC01](evidence/10-final-validation/134-final-workstation-validation.png)

[Hipervisor KVM/QEMU](evidence/10-final-validation/135-final-hypervisor-validation.png)

## Documentación técnica

| Sección | Documento |
|---|---|
| 01. Infraestructura y virtualización | [Consultar](docs/01-infrastructure.md) |
| 02. Active Directory, DNS y DHCP | [Consultar](docs/02-active-directory.md) |
| 03. Estación de trabajo | [Consultar](docs/03-workstation.md) |
| 04. Help Desk y delegación | [Consultar](docs/04-helpdesk.md) |
| 05. Servidor de archivos | [Consultar](docs/05-file-server.md) |
| 06. Políticas de grupo | [Consultar](docs/06-group-policy.md) |
| 07. Fortalecimiento de seguridad | [Consultar](docs/07-security-hardening.md) |
| 08. Windows LAPS | [Consultar](docs/08-windows-laps.md) |
| 09. Respaldo y recuperación | [Consultar](docs/09-backup-recovery.md) |
| 10. Validación final | [Consultar](docs/10-final-validation.md) |

## Herramientas y procedimientos de soporte

El repositorio incluye recursos reutilizables para tareas
de administración, diagnóstico y soporte técnico.

- [Scripts Bash y PowerShell](scripts/README.md)
- [Procedimientos operativos de soporte](runbooks/README.md)
- [Registro de incidentes](incidents/README.md)

## Estructura del repositorio

```text
enterprise-it-support-lab/
├── config/       # Configuración de infraestructura
├── diagrams/     # Arquitectura y topología
├── docs/         # Documentación técnica
├── evidence/     # Evidencias de implementación y validación
├── incidents/    # Casos de soporte y resolución de incidentes
├── runbooks/     # Procedimientos operativos
├── scripts/
│   ├── bash/
│   └── powershell/
├── .gitignore
└── README.md
```

## Alcance y limitaciones

Este proyecto constituye un laboratorio personal con usuarios y
datos ficticios. No corresponde a una infraestructura productiva
ni representa experiencia laboral en una organización real.

El entorno utiliza un único controlador de dominio y no implementa
alta disponibilidad. Los respaldos permanecen en el mismo dispositivo
físico de almacenamiento.

Se verificó el respaldo del estado del sistema de Active Directory,
pero no se realizó una restauración completa del controlador de
dominio. Dicho respaldo es anterior a la implementación de Windows LAPS.

Las pruebas de recuperación de archivos verificaron la integridad
del contenido, no la restauración completa de sus permisos originales.

## Autor

Manuel Macareno

Técnico Superior en Desarrollo de Software y estudiante de
Licenciatura en Tecnologías Digitales.

- Microsoft Certified: Azure Fundamentals (AZ-900).
- Inglés C1 Advanced (EF SET).
- Orientación profesional: Soporte Técnico, Help Desk y Service Desk.
- Buenos Aires, Argentina.
