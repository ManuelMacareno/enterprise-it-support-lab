#!/usr/bin/env bash

set -euo pipefail

virt-install \
  --connect qemu:///system \
  --name DC01 \
  --memory 4096 \
  --vcpus 2 \
  --cpu host-passthrough \
  --machine q35 \
  --boot uefi \
  --osinfo win2k25 \
  --disk path=/srv/it-lab/images/DC01.qcow2,size=60,format=qcow2,bus=virtio \
  --cdrom /srv/it-lab/isos/windows_server_2025.iso \
  --disk path=/srv/it-lab/isos/virtio-win.iso,device=cdrom,bus=sata \
  --network network=corp-lab,model=virtio \
  --graphics spice \
  --noautoconsole
