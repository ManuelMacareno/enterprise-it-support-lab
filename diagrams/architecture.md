# Arquitectura del laboratorio

## Topología de infraestructura

```mermaid
flowchart TD
    WAN["Internet / Red doméstica"]

    subgraph HOST["Host Fedora KDE - KVM/QEMU"]
        NET["Red corp-lab - virbr50<br/>192.168.50.0/24<br/>Gateway: 192.168.50.1<br/>NAT"]

        DC["DC01<br/>Windows Server 2025 Standard<br/>192.168.50.10<br/>AD DS, DNS, DHCP, GPO, LAPS"]

        FS["FS01<br/>Windows Server 2025 Core<br/>192.168.50.20<br/>SMB, NTFS, AGDLP, WinRM"]

        PC["PC01<br/>Windows 11 Enterprise LTSC<br/>Direccionamiento DHCP<br/>RSAT, Help Desk, GPO, LAPS"]

        NET --- DC
        NET --- FS
        NET --- PC
    end

    WAN --- NET

    classDef network fill:#e2e8f0,stroke:#64748b,color:#0f172a
    classDef server fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef storage fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef client fill:#ede9fe,stroke:#7c3aed,color:#4c1d95

    class WAN,NET network
    class DC server
    class FS storage
    class PC client
```

## Inventario de máquinas virtuales

| Equipo | Sistema operativo | vCPU | RAM | Función |
|---|---|---:|---:|---|
| DC01 | Windows Server 2025 Standard | 2 | 4 GiB | Controlador de dominio |
| FS01 | Windows Server 2025 Core | 2 | 2 GiB | Servidor de archivos |
| PC01 | Windows 11 Enterprise LTSC 2024 | 2 | 4 GiB | Estación de trabajo y soporte |

## Direccionamiento de red

| Parámetro | Configuración |
|---|---|
| Red virtual | corp-lab |
| Bridge | virbr50 |
| Subred | 192.168.50.0/24 |
| Máscara | 255.255.255.0 |
| Puerta de enlace | 192.168.50.1 |
| Controlador de dominio | 192.168.50.10 |
| Servidor de archivos | 192.168.50.20 |
| Servidor DNS | 192.168.50.10 |
| Servidor DHCP | 192.168.50.10 |
| Rango DHCP | 192.168.50.100 - 192.168.50.199 |
| Dominio | corp.example.test |
| Nombre NetBIOS | CORP |
| Conectividad externa | NAT mediante libvirt |

## Dependencias de servicios

```mermaid
flowchart LR
    PC["PC01"]
    DC["DC01"]
    FS["FS01"]

    PC -->|"DNS, DHCP, Kerberos, LDAP"| DC
    PC -->|"SMB - TCP 445"| FS
    FS -->|"DNS y autenticación de dominio"| DC
    DC -->|"Administración remota WinRM"| FS
```

## Organización corporativa

El dominio representa una organización ficticia de 50 empleados
distribuidos en cinco departamentos.

| Departamento | Usuarios |
|---|---:|
| IT | 5 |
| Recursos Humanos | 5 |
| Finanzas | 8 |
| Ventas | 12 |
| Operaciones | 20 |
| **Total** | **50** |

## Plataforma de virtualización

- Sistema anfitrión: Fedora KDE Plasma.
- Procesador: AMD Ryzen 5 3600.
- Memoria física: 16 GB.
- Hipervisor: KVM/QEMU.
- Administración: libvirt, virsh y Virt-manager.
- Almacenamiento dedicado: SSD de 240 GB nominales.
- Pool de almacenamiento: it-lab.
- Formato de discos virtuales: QCOW2.
- Controladores paravirtualizados: VirtIO.
- SELinux: Enforcing.

## Alcance y limitaciones

La infraestructura fue implementada con fines educativos y de
demostración de competencias de soporte técnico corporativo.

El entorno cuenta con un único controlador de dominio, no dispone
de alta disponibilidad y los respaldos permanecen en el mismo
dispositivo físico de almacenamiento.

No representa una infraestructura productiva ni una implementación
completa de recuperación ante desastres.

## Evidencias relacionadas

- [Validación del hipervisor](../evidence/10-final-validation/135-final-hypervisor-validation.png)
- [Validación del controlador de dominio](../evidence/10-final-validation/132-final-domain-controller-validation.png)
- [Validación del servidor de archivos](../evidence/10-final-validation/133-final-file-server-validation.png)
- [Validación de la estación de trabajo](../evidence/10-final-validation/134-final-workstation-validation.png)
