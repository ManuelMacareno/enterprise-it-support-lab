# 05. Servidor de archivos corporativo

## Objetivo

Implementar un servidor de archivos centralizado para
proporcionar acceso a recursos compartidos según el
departamento y las funciones de cada empleado.

## Configuración

| Parámetro | Valor |
|---|---|
| Servidor | FS01 |
| Sistema operativo | Windows Server 2025 Standard Core |
| Dirección IP | 192.168.50.20 |
| Dominio | corp.example.test |
| Unidad organizativa | Corporate/Servers |
| Protocolo de archivos | SMB |
| Sistema de archivos | NTFS |
| Volumen de datos | F: |
| Etiqueta del volumen | CorporateData |

## Implementación

- Instalación de Windows Server Core.
- Instalación de controladores VirtIO.
- Configuración del direccionamiento IP.
- Incorporación al dominio corporativo.
- Administración remota mediante PowerShell y WinRM.
- Configuración de un volumen independiente para datos.
- Implementación de recursos compartidos SMB.

## Modelo de permisos AGDLP

Se utilizó el modelo AGDLP para separar la pertenencia
organizativa de los empleados de los permisos asignados
sobre los recursos compartidos.

| Componente | Función |
|---|---|
| Accounts | Cuentas individuales de empleados |
| Global Groups | Grupos de seguridad departamentales |
| Domain Local Groups | Grupos asociados a recursos |
| Permissions | Permisos NTFS y SMB |

Por ejemplo, los empleados de Finanzas pertenecen al
grupo global GG_Finance, incorporado al grupo local
de dominio DL_Finance_RW.

Los permisos se asignan al grupo asociado al recurso,
evitando administrar permisos individuales para cada empleado.

## Recursos compartidos

| Recurso SMB | Acceso previsto |
|---|---|
| IT | Departamento IT |
| HR | Recursos Humanos |
| Finance | Finanzas |
| Sales | Ventas |
| Operations | Operaciones |
| Public | Todos los empleados |

Los recursos departamentales permiten modificar archivos
a los integrantes autorizados. El recurso Public ofrece
acceso de solo lectura a los empleados.

## Permisos

| Tipo de recurso | SMB | NTFS |
|---|---|---|
| Departamental | Change | Modify |
| Público | Read | Read and Execute |
| Administración autorizada | Full | Full Control |

Se habilitó Access Based Enumeration en los seis
recursos compartidos para limitar la visualización
de archivos y carpetas según los permisos de acceso.

Esta característica no sustituye los permisos NTFS
ni garantiza que los nombres de los recursos SMB
dejen de ser visibles.

## Pruebas funcionales

| Prueba | Resultado |
|---|---|
| Usuario Finance accede a su departamento | Permitido |
| Creación de archivo en Finance | Permitido |
| Lectura y modificación de archivo | Permitido |
| Eliminación de archivo de prueba | Permitido |
| Usuario Finance accede a HR | Denegado |
| Lectura de documentos en Public | Permitido |
| Escritura en Public | Denegado |
| Usuario HR accede a su departamento | Permitido |
| Usuario HR accede a Finance | Denegado |

## Administración remota

Se comprobó la administración de FS01 desde DC01
mediante PowerShell Remoting con autenticación Kerberos.

La instalación Server Core permite administrar el
servidor mediante comandos y herramientas remotas
sin depender de una interfaz gráfica local.

## Validación final

Se verificó el canal seguro con el dominio, el servicio
SMB, el estado saludable del volumen NTFS y los seis
recursos compartidos configurados.

## Evidencias

- [Windows Server Core](../evidence/05-file-server/57-windows-server-core-edition.png)
- [Administración remota](../evidence/05-file-server/64-fs01-powershell-remote-management.png)
- [Volumen de datos](../evidence/05-file-server/65-fs01-data-volume-validation.png)
- [Grupos locales de dominio](../evidence/05-file-server/68-agdlp-domain-local-security-groups.png)
- [Validación de grupos anidados](../evidence/05-file-server/69-agdlp-nested-group-membership-validation.png)
- [Permisos NTFS](../evidence/05-file-server/70-fs01-ntfs-permissions-validation.png)
- [Recursos SMB](../evidence/05-file-server/71-fs01-corporate-smb-shares.png)
- [Permisos SMB](../evidence/05-file-server/72-fs01-smb-share-permissions-validation.png)
- [Operaciones sobre archivos](../evidence/05-file-server/75-finance-read-write-delete-validation.png)
- [Acceso entre departamentos denegado](../evidence/05-file-server/76-cross-department-access-denied.png)
- [Acceso público de solo lectura](../evidence/05-file-server/77-public-read-only-access-validation.png)
- [Validación final de FS01](../evidence/10-final-validation/133-final-file-server-validation.png)

## Competencias demostradas

Windows Server Core, administración remota, PowerShell,
WinRM, Kerberos, SMB, permisos NTFS, grupos de seguridad,
control de acceso y diagnóstico de permisos.

## Limitaciones

El servidor de archivos no dispone de almacenamiento
redundante ni alta disponibilidad. Las pruebas de acceso
se realizaron utilizando cuentas y documentos ficticios.

[Volver al inicio](../README.md)
