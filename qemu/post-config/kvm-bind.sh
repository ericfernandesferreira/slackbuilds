#!/bin/bash

# 1. Parar o NVIDIA Persistenced Daemon
killall nvidia-persistenced 2>/dev/null

# 2. Desacoplar a GPU do console do kernel (VTconsoles), se estiver presa
echo 0 > /sys/class/vtconsole/vtcon1/bind 2>/dev/null

# 3. Descarregar os módulos da NVIDIA na ordem INVERSA da dependência
modprobe -r nvidia_drm 2>/dev/null
modprobe -r nvidia_modeset 2>/dev/null
modprobe -r nvidia 2>/dev/null

# 4. Desacoplar os dispositivos PCI da NVIDIA (com silenciamento de erro se já estiver desvinculado)
echo "0000:01:00.0" > /sys/bus/pci/devices/0000\:01\:00.0/driver/unbind 2>/dev/null
echo "0000:01:00.1" > /sys/bus/pci/devices/0000\:01\:00.1/driver/unbind 2>/dev/null

# 5. Associar e fazer bind ao vfio-pci
echo "vfio-pci" > /sys/bus/pci/devices/0000\:01\:00.0/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000\:01\:00.1/driver_override

echo "0000:01:00.0" > /sys/bus/pci/drivers/vfio-pci/bind
echo "0000:01:00.1" > /sys/bus/pci/drivers/vfio-pci/bind
