# 06. Políticas de grupo y unidades de red

## Objetivo

Centralizar la asignación de unidades de red corporativas
mediante políticas de grupo, evitando configuraciones
manuales en las estaciones de trabajo.

## Configuración

| Parámetro | Valor |
|---|---|
| GPO | GPO-Employees-DriveMaps |
| Alcance | Corporate/Employees |
| Configuración | User Configuration |
| Mecanismo | Group Policy Preferences |
| Segmentación | Item-level Targeting |

## Asignación de recursos

| Grupo de seguridad | Unidad | Recurso |
|---|---|---|
| Todos los empleados | P: | Public |
| GG_IT | S: | IT |
| GG_HR | S: | HR |
| GG_Finance | S: | Finance |
| GG_Sales | S: | Sales |
| GG_Operations | S: | Operations |

La unidad P: proporciona acceso al recurso público.
La unidad S: corresponde al departamento del usuario.

La asignación automática no sustituye los permisos
NTFS y SMB configurados en FS01.

## Incidente de asignación de unidades

Durante las pruebas se detectaron inconsistencias
en la aplicación de las unidades departamentales.

Se analizaron los filtros de segmentación por grupos
y la configuración XML de Group Policy Preferences.

El diagnóstico identificó problemas en los nombres
de los grupos y en sus identificadores SID.

## Resolución

- Revisión de los filtros Item-level Targeting.
- Selección de los grupos mediante el selector de Active Directory.
- Corrección de las referencias a los grupos de seguridad.
- Verificación de los SID configurados.
- Actualización y comprobación de las políticas.
- Validación mediante cuentas de los cinco departamentos.

## Resultados

| Departamento | Unidad P: | Unidad S: |
|---|---|---|
| IT | Correcta | Correcta |
| HR | Correcta | Correcta |
| Finance | Correcta | Correcta |
| Sales | Correcta | Correcta |
| Operations | Correcta | Correcta |

Se comprobó la asignación de ambas unidades y el
acceso a los documentos correspondientes.

El incidente INC-005 se dio por resuelto después
de las comprobaciones funcionales.

## Evidencias

- [Vinculación de la GPO](../evidence/06-group-policy/79-gpo-drive-maps-ou-link.png)
- [Segmentación por grupo](../evidence/06-group-policy/80-gpo-finance-drive-item-level-targeting.png)
- [Configuración de unidades](../evidence/06-group-policy/81-gpo-corporate-drive-maps-configuration.png)
- [Aplicación de políticas](../evidence/06-group-policy/82-gpo-drive-maps-policy-applied.png)
- [Corrección de SID](../evidence/06-group-policy/87-gpo-targeting-sid-remediation-validation.png)
- [Validación de IT](../evidence/06-group-policy/88-gpo-it-drive-mapping-validation.png)
- [Validación de Sales](../evidence/06-group-policy/89-gpo-sales-drive-mapping-validation.png)
- [Validación de Operations](../evidence/06-group-policy/90-gpo-operations-drive-mapping-validation.png)
- [Validación posterior de HR](../evidence/06-group-policy/91-gpo-hr-post-remediation-validation.png)

## Competencias demostradas

Administración de GPO, Group Policy Preferences,
segmentación por grupos de seguridad, análisis de SID,
asignación de unidades de red y resolución de incidentes.

[Volver al inicio](../README.md)
