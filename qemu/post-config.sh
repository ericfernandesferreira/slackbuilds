#!/bin/bash

# Modo definitivo
install -Dm644 post-config/vfio.conf /etc/modprobe.d/vfio.conf
echo "/sbin/modprobe vfio-pci" >> /etc/rc.d/rc.modules.local

# Modo dinâmico
install -Dm755 post-config/kvm-bind.sh /etc/libvirt/hooks/kvm-bind.sh
install -Dm755 post-config/qemu /etc/libvirt/hooks/qemu
