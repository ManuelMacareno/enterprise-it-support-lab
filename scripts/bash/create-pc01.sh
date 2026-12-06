#!/usr/bin/env bash

set -euo pipefail

virt-install \
  --connect qemu:///system \
  --name PC01 \
  --memory 4096 \
  --vcpus 2 \
  --cpu host-passthrough \
  --machine q35 \
  --boot uefi,firmware.feature0.name=secure-boot,firmware.feature0.enabled=yes,firmware.feature1.name=enrolled-keys,firmware.feature1.enabled=yes \
  --tpm model=tpm-crb,backend.type=emulator,backend.version=2.0 \
  --osinfo win11 \
  --disk path=/srv/it-lab/images/PC01.qcow2,size=64,format=qcow2,bus=virtio \
  --cdrom /srv/it-lab/isos/windows_11_enterprise_ltsc_2024.iso \
  --disk path=/srv/it-lab/isos/virtio-win.iso,device=cdrom,bus=sata \
  --network network=corp-lab,model=virtio \
  --graphics spice \
  --noautoconsole
