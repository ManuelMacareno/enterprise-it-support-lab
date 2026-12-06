# INC-005 — Asignación incorrecta de unidades de red

| Campo | Valor |
|---|---|
| Categoría | Group Policy |
| Tipo | Incidente técnico |
| Equipo afectado | PC01 |
| Servicio | Asignación de unidades de red |
| GPO | GPO-Employees-DriveMaps |
| Estado | Resuelto |

## Descripción

Durante las pruebas de Group Policy Preferences
se detectaron inconsistencias en la asignación
automática de unidades departamentales.

## Impacto

Los empleados podrían no disponer del acceso
directo a sus recursos departamentales mediante
las unidades de red configuradas.

## Diagnóstico

Se revisaron la aplicación de políticas, los grupos
de seguridad de los usuarios y la configuración
XML correspondiente a las preferencias Drive Maps.

## Causa raíz

Se identificaron referencias incorrectas a los
grupos de seguridad y SID ausentes en los filtros
Item-level Targeting.

## Resolución

1. Revisar los filtros de segmentación.
2. Seleccionar los grupos mediante Active Directory.
3. Corregir las referencias a los grupos.
4. Comprobar los SID configurados.
5. Actualizar las políticas de grupo.
6. Validar nuevamente la asignación de unidades.

## Validación

Se comprobó la asignación de P: y S: mediante
usuarios de los cinco departamentos.

También se verificó el acceso a los documentos
correspondientes.

## Prevención

Utilizar el selector de grupos de Active Directory
y verificar las referencias SID antes de desplegar
preferencias de unidades de red.

## Evidencias

- [Configuración de segmentación](../evidence/06-group-policy/80-gpo-finance-drive-item-level-targeting.png)
- [Corrección de SID](../evidence/06-group-policy/87-gpo-targeting-sid-remediation-validation.png)
- [Validación IT](../evidence/06-group-policy/88-gpo-it-drive-mapping-validation.png)
- [Validación Sales](../evidence/06-group-policy/89-gpo-sales-drive-mapping-validation.png)
- [Validación Operations](../evidence/06-group-policy/90-gpo-operations-drive-mapping-validation.png)
- [Validación HR](../evidence/06-group-policy/91-gpo-hr-post-remediation-validation.png)

[Volver al registro](README.md)
