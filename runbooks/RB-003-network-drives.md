# RB-003 — Diagnóstico de unidades de red

## Objetivo

Diagnosticar problemas de acceso a recursos SMB
y asignación de unidades mediante Group Policy.

## Configuración esperada del laboratorio

| Unidad | Función |
|---|---|
| P: | Recurso público |
| S: | Recurso departamental |

## Paso 1. Identificar el contexto

- Usuario afectado.
- Departamento.
- Estación de trabajo.
- Unidad de red afectada.
- Mensaje de error.
- Alcance del problema.

## Paso 2. Verificar conectividad

    Resolve-DnsName fs01.corp.example.test
    Test-NetConnection fs01.corp.example.test -Port 445

## Paso 3. Comprobar unidades asignadas

    net use
    Get-SmbMapping

Realizar las comprobaciones desde la sesión del
usuario afectado para evaluar sus asignaciones reales.

## Paso 4. Verificar grupos de seguridad

    whoami /groups

Comprobar la pertenencia a los grupos departamentales
y su correspondencia con los permisos requeridos.

Si la pertenencia a grupos cambió recientemente,
puede ser necesario cerrar y volver a iniciar sesión.

## Paso 5. Comprobar políticas de grupo

    gpresult /r /scope user

Verificar que la GPO correspondiente aparezca
entre las políticas aplicadas al usuario.

Cuando corresponda, actualizar las políticas:

    gpupdate /target:user

## Paso 6. Revisar configuración centralizada

Si el problema persiste, solicitar la revisión
administrativa de los siguientes elementos:

- Vinculación y alcance de la GPO.
- Configuración de Group Policy Preferences.
- Filtros Item-level Targeting.
- Referencias a grupos y SID.
- Permisos SMB y NTFS.

## Interpretación

| Hallazgo | Acción |
|---|---|
| SMB inaccesible | Investigar conectividad y servicio |
| GPO no aplicada | Revisar alcance y filtrado |
| Grupo incorrecto | Verificar pertenencia y autorización |
| Unidad ausente con recurso accesible | Revisar Drive Maps |
| Acceso denegado esperado | No ampliar permisos |

## Validación

Comprobar que las unidades correspondientes estén
disponibles y que el usuario pueda realizar únicamente
las operaciones para las que tiene autorización.

## Escalamiento

No modificar permisos departamentales ni políticas
de grupo sin autorización administrativa.

## Referencias internas

- [INC-004: Acceso a recursos](../incidents/INC-004-share-access.md)
- [INC-005: Asignación de unidades](../incidents/INC-005-drive-mapping.md)
- [Servidor de archivos](../docs/05-file-server.md)
- [Políticas de grupo](../docs/06-group-policy.md)

[Volver al catálogo](README.md)
