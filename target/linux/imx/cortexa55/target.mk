# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2026 OpenWrt.org

ARCH:=aarch64
BOARDNAME:=NXP i.MX with Cortex-A55 (ARM64)
CPU_TYPE:=cortex-a55
KERNELNAME:=Image dtbs
KERNEL_PATCHVER:=6.18

define Target/Description
	Build firmware images for NXP i.MX Cortex-A55 boards.
endef
