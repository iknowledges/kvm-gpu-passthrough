#!/bin/bash
set -x

sleep 5

systemctl stop gdm3

echo 0 > /sys/class/vtconsole/vtcon0/bind
echo 0 > /sys/class/vtconsole/vtcon1/bind

echo efi-framebuffer.0 > /sys/bus/platform/drivers/efi-framebuffer/unbind

sleep 10

modprobe -r nvidia_uvm
modprobe -r nvidia_drm
modprobe -r nvidia_modeset
modprobe -r nvidia
modprobe -r drm_kms_helper
modprobe -r i2c_nvidia_gpu
modprobe -r drm

virsh nodedev-detach pci_0000_01_00_0
virsh nodedev-detach pci_0000_01_00_1

#modprobe vfio_virqfd
modprobe vfio_pci
modprobe vfio_iommu_type1
modprobe vfio
