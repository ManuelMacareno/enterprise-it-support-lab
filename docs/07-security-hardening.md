# 07. Fortalecimiento de seguridad

## Objetivo

Mejorar la configuración de seguridad del dominio
y de las estaciones de trabajo mediante políticas
centralizadas y controles verificables.

## Política de contraseñas

Se respaldaron las GPO existentes antes de modificar
la política de seguridad del dominio.

| Parámetro | Antes | Después |
|---|---|---|
| Longitud mínima | 7 caracteres | 14 caracteres |
| Complejidad | Habilitada | Habilitada |
| Historial | 24 contraseñas | 24 contraseñas |
| Antigüedad mínima | 1 día | 1 día |
| Antigüedad máxima | 42 días | Sin expiración periódica |
| Cifrado reversible | Deshabilitado | Deshabilitado |

La configuración elimina la expiración periódica
obligatoria de contraseñas, manteniendo controles
de longitud, complejidad e historial.

## Política de bloqueo de cuentas

| Parámetro | Antes | Después |
|---|---|---|
| Umbral de bloqueo | 0 intentos | 10 intentos |
| Duración | 10 minutos | 15 minutos |
| Ventana de observación | 10 minutos | 15 minutos |

La configuración busca limitar los intentos repetidos
de autenticación incorrecta.

Estos valores corresponden a decisiones de diseño
del laboratorio y deben adaptarse a los requisitos
de seguridad de cada organización.

## Seguridad de estaciones de trabajo

| Parámetro | Valor |
|---|---|
| GPO | GPO-Workstations-SecurityBaseline |
| Alcance | Corporate/Workstations |
| Bloqueo por inactividad | 900 segundos |
| Mostrar último usuario | Deshabilitado |
| UAC | Habilitado |
| Elevación de usuario estándar | Solicitar credenciales |
| Escritorio seguro | Habilitado |

## Auditoría avanzada

Se configuró la auditoría de eventos de inicio de
sesión y administración de cuentas de usuario,
incluyendo operaciones exitosas y fallidas.

También se habilitó la precedencia de las
subcategorías de auditoría avanzada sobre la
configuración de auditoría tradicional.

## Validación funcional

- Comprobación de las políticas efectivas del dominio.
- Verificación de la aplicación de GPO en PC01.
- Consulta de valores efectivos de seguridad.
- Validación de auditoría mediante auditpol.
- Comprobación del escritorio seguro de UAC.
- Generación controlada de un inicio de sesión fallido.
- Consulta de eventos de seguridad 4624 y 4625.
- Comprobación del bloqueo por inactividad.

## Resultados

Se verificó la aplicación de las configuraciones
de seguridad evaluadas y el registro de eventos
de autenticación.

Los eventos exitosos observados incluyen tipos
de inicio de sesión asociados al desbloqueo y
a credenciales almacenadas en caché.

## Evidencias

- [Política inicial de contraseñas](../evidence/07-security-hardening/92-domain-password-policy-before-hardening.png)
- [Respaldo previo de GPO](../evidence/07-security-hardening/93-pre-hardening-gpo-backup.png)
- [Configuración de bloqueo](../evidence/07-security-hardening/95-gpo-domain-account-lockout-configuration.png)
- [Política final del dominio](../evidence/07-security-hardening/96-domain-password-policy-after-hardening.png)
- [Vinculación de GPO](../evidence/07-security-hardening/97-gpo-workstation-security-baseline-ou-link.png)
- [Configuración efectiva](../evidence/07-security-hardening/102-workstation-effective-security-settings.png)
- [Auditoría avanzada efectiva](../evidence/07-security-hardening/103-workstation-effective-advanced-audit-policy.png)
- [Escritorio seguro de UAC](../evidence/07-security-hardening/104-workstation-uac-secure-desktop-validation.png)
- [Eventos de autenticación](../evidence/07-security-hardening/106-workstation-security-logon-events-validation.png)
- [Bloqueo por inactividad](../evidence/07-security-hardening/107-workstation-inactivity-lock-validation.png)

## Competencias demostradas

Administración de políticas de seguridad, hardening
de Windows, gestión de contraseñas, auditoría,
UAC y validación de configuraciones efectivas.

## Limitaciones

La configuración constituye una línea base de seguridad
personalizada para el laboratorio.

No representa una certificación de cumplimiento CIS,
NIST, ISO 27001 ni una auditoría integral de seguridad.

[Volver al inicio](../README.md)
