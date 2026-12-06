# 01. Infraestructura y virtualización

## Objetivo

Implementar una plataforma de virtualización para simular un entorno
corporativo Windows sobre un sistema anfitrión Linux, aprovechando
los recursos de una computadora personal.

## Entorno utilizado

| Componente | Configuración |
|---|---|
| Sistema anfitrión | Fedora KDE Plasma |
| Procesador | AMD Ryzen 5 3600 |
| Memoria RAM | 16 GB |
| Almacenamiento dedicado | SSD de 240 GB nominales |
| Hipervisor | KVM/QEMU |
| Administración | libvirt, virsh y Virt-manager |
| Formato de discos | QCOW2 |
| Controladores virtuales | VirtIO |

## Implementación

- Validación de virtualización asistida por hardware.
- Configuración del entorno KVM/QEMU y libvirt.
- Creación de un pool de almacenamiento dedicado al laboratorio.
- Configuración de una red virtual NAT denominada corp-lab.
- Implementación de tres máquinas virtuales.
- Instalación de controladores VirtIO.
- Automatización de la creación de máquinas virtuales mediante Bash.

## Configuración de red

| Parámetro | Valor |
|---|---|
| Red virtual | corp-lab |
| Bridge | virbr50 |
| Subred | 192.168.50.0/24 |
| Gateway | 192.168.50.1 |
| Modo de conexión | NAT |

La infraestructura utiliza una red virtual dedicada. El servicio
DHCP de Windows Server asumió la asignación dinámica de direcciones
durante la implementación del dominio.

## Validación

Se comprobó el funcionamiento simultáneo de las tres máquinas
virtuales, la disponibilidad de la red virtual y el estado del
pool de almacenamiento.

La plataforma permitió implementar el laboratorio completo sin
necesidad de adquirir hardware adicional.

## Evidencias

- [Validación inicial del hipervisor](../evidence/01-infrastructure/01-hypervisor-validation.txt)
- [Hardware virtual de DC01](../evidence/01-infrastructure/04-dc01-virtual-hardware.png)
- [Instalación de VirtIO](../evidence/01-infrastructure/05-dc01-virtio-driver.png)
- [Validación final de infraestructura](../evidence/10-final-validation/135-final-hypervisor-validation.png)

## Competencias demostradas

Virtualización, administración Linux, configuración de redes,
gestión de almacenamiento, instalación de sistemas operativos
y automatización mediante Bash.

## Limitaciones

Todas las máquinas virtuales se ejecutan sobre un único host físico.
El entorno no implementa alta disponibilidad ni redundancia de hardware.

[Volver al inicio](../README.md)
