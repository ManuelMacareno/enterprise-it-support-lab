# INC-006 — Equipo sin dirección DHCP

| Campo | Valor |
|---|---|
| Categoría | Conectividad de red |
| Tipo | Incidente técnico |
| Equipo afectado | FS01 |
| Servicio | DHCP |
| Estado | Resuelto |

## Descripción

Durante la configuración inicial de FS01 se detectó
que el servidor no obtenía una dirección IP válida
mediante DHCP.

El equipo presentaba direccionamiento APIPA.

## Impacto

La configuración impedía la conectividad normal
con los servicios de la red corporativa.

## Diagnóstico

Se revisó la configuración de red y la disponibilidad
del servidor encargado de proporcionar concesiones DHCP.

## Causa raíz

DC01, responsable del servicio DHCP del laboratorio,
no se encontraba en ejecución.

## Resolución

Se inició DC01 y se comprobó nuevamente la
conectividad de FS01.

Posteriormente se configuró el direccionamiento
estático previsto para el servidor de archivos.

## Validación

FS01 quedó operativo con la dirección 192.168.50.20
y fue incorporado al dominio corporativo.

## Prevención

Verificar la disponibilidad de los servicios DHCP
y DNS antes de iniciar la configuración de nuevos
equipos del dominio.

## Evidencias

- [Configuración de red de FS01](../evidence/05-file-server/61-fs01-static-network-configuration.png)
- [Incorporación al dominio](../evidence/05-file-server/62-fs01-domain-join.png)
- [Validación final](../evidence/10-final-validation/133-final-file-server-validation.png)

Las evidencias muestran la configuración posterior
y el estado operativo final. No incluyen una captura
específica del direccionamiento APIPA original.

[Volver al registro](README.md)
