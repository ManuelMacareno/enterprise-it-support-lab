# INC-004 — Acceso a recursos compartidos

| Campo | Valor |
|---|---|
| Categoría | Recursos compartidos y permisos |
| Tipo | Validación controlada |
| Servidor | FS01 |
| Departamento | Finance |
| Estado | Verificado |

## Descripción

Se evaluó el acceso de un usuario de Finanzas
a recursos propios, recursos de otros departamentos
y documentos públicos.

## Impacto

Una configuración incorrecta de permisos podría
impedir el trabajo del empleado o permitir el acceso
a información de departamentos no autorizados.

## Diagnóstico

Se comprobaron los grupos de seguridad globales,
los grupos locales de dominio y los permisos
NTFS y SMB asociados a los recursos.

## Causa del acceso denegado

El usuario de Finanzas no pertenece al grupo
autorizado para acceder al recurso HR.

La denegación corresponde al comportamiento
esperado del modelo de seguridad.

## Acciones

1. Verificar la pertenencia a los grupos de seguridad.
2. Comprobar los permisos sobre el recurso.
3. Validar lectura, escritura y eliminación en Finance.
4. Intentar acceder al recurso HR.
5. Comprobar el acceso de solo lectura a Public.

## Validación

Los permisos funcionaron según el diseño establecido.

No fue necesario ampliar privilegios ni modificar
la configuración para permitir accesos no autorizados.

## Evidencias

- [Grupos anidados](../evidence/05-file-server/69-agdlp-nested-group-membership-validation.png)
- [Operaciones autorizadas](../evidence/05-file-server/75-finance-read-write-delete-validation.png)
- [Acceso denegado](../evidence/05-file-server/76-cross-department-access-denied.png)
- [Acceso público de solo lectura](../evidence/05-file-server/77-public-read-only-access-validation.png)

[Volver al registro](README.md)
