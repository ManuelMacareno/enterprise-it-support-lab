# 02. Active Directory, DNS y DHCP

## Objetivo

Implementar una infraestructura centralizada de identidades y
servicios de red para una organización ficticia de 50 empleados
distribuidos en cinco departamentos.

## Controlador de dominio

| Parámetro | Configuración |
|---|---|
| Servidor | DC01 |
| Sistema operativo | Windows Server 2025 Standard |
| Dirección IP | 192.168.50.10 |
| Dominio DNS | corp.example.test |
| Nombre NetBIOS | CORP |
| Nivel funcional del dominio | Windows Server 2016 |
| Nivel funcional del bosque | Windows Server 2016 |

## Servicios implementados

- Active Directory Domain Services.
- DNS integrado con Active Directory.
- DHCP autorizado en el dominio.
- Kerberos.
- DFS Replication (DFSR).

## Organización de Active Directory

Se implementó una estructura de unidades organizativas para
separar empleados, equipos, servidores, grupos y cuentas
administrativas.

- Corporate
  - Admin Accounts
  - Disabled Accounts
  - Employees
    - IT
    - HR
    - Finance
    - Sales
    - Operations
  - Groups
  - Servers
  - Service Accounts
  - Workstations

## Aprovisionamiento de usuarios

Se automatizó la creación de 50 cuentas de usuario mediante
PowerShell, asignando a cada empleado su departamento y su
grupo de seguridad correspondiente.

| Departamento | Usuarios | Grupo |
|---|---:|---|
| IT | 5 | GG_IT |
| Recursos Humanos | 5 | GG_HR |
| Finanzas | 8 | GG_Finance |
| Ventas | 12 | GG_Sales |
| Operaciones | 20 | GG_Operations |
| **Total** | **50** | |

La pertenencia a estos grupos permite administrar los permisos
sobre recursos compartidos y la asignación de unidades de red.

## DNS

Se configuraron y validaron las zonas DNS del dominio,
incluyendo la resolución directa e inversa.

Las estaciones de trabajo y los servidores miembros utilizan
DC01 como servidor DNS para localizar los servicios de dominio.

## DHCP

Se instaló y autorizó el servicio DHCP de Windows Server.

Se configuró un ámbito de direccionamiento dinámico y sus
correspondientes opciones de red, incluyendo puerta de enlace,
servidor DNS y dominio.

El proceso DHCP DORA fue capturado y analizado mediante Wireshark:

1. Discover.
2. Offer.
3. Request.
4. Acknowledge.

## Validación

- Comprobación de los servicios principales del controlador de dominio.
- Validación de resolución DNS.
- Verificación de concesiones DHCP.
- Comprobación del aprovisionamiento de usuarios.
- Verificación de pertenencia a grupos de seguridad.
- Validación del estado de DFSR.

## Observaciones técnicas

Durante las comprobaciones iniciales se detectó una advertencia
relacionada con certificados para autenticación PKINIT.

El laboratorio no implementa una infraestructura de clave pública
ni autenticación mediante tarjetas inteligentes. La advertencia
se documentó sin presentar el diagnóstico como completamente
libre de incidencias.

## Evidencias

- [Instalación de AD DS](../evidence/02-active-directory/09-adds-role-installed.png)
- [Zonas DNS](../evidence/02-active-directory/11-dns-zones.png)
- [Autorización DHCP](../evidence/02-active-directory/17-dhcp-server-authorization.png)
- [Análisis DHCP DORA](../evidence/03-workstation/25-dhcp-dora-wireshark.png)
- [Estructura organizativa](../evidence/02-active-directory/31-ad-organizational-structure-validation.png)
- [Aprovisionamiento de usuarios](../evidence/02-active-directory/33-bulk-user-provisioning-results.png)
- [Validación de usuarios y grupos](../evidence/02-active-directory/34-user-counts-and-group-membership-validation.png)
- [Validación final de DFSR](../evidence/02-active-directory/55-dfsr-final-health-validation.png)
- [Validación final de DC01](../evidence/10-final-validation/132-final-domain-controller-validation.png)

## Competencias demostradas

Active Directory, administración de identidades, PowerShell,
DNS, DHCP, Kerberos, gestión de usuarios y grupos, diagnóstico
de servicios y análisis de tráfico de red.

## Limitaciones

El dominio dispone de un único controlador de dominio.
No se implementó redundancia de servicios ni replicación
entre múltiples controladores.

[Volver al inicio](../README.md)
