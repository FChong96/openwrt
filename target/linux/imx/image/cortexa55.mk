# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2026 OpenWrt.org

IMX95_SD_KERNEL_PARTSIZE := 64
IMX95_SD_ROOTFS_PARTSIZE := $(CONFIG_TARGET_ROOTFS_PARTSIZE)
IMX95_BOOT_CONTAINER ?= $(TOPDIR)/imx95-frdm-flash.bin

define Build/imx95-boot-img
	rm -rf $@.boot
	mkdir -p $@.boot/extlinux
	$(CP) $(IMAGE_KERNEL) $@.boot/Image
	$(CP) $(KDIR)/image-$(DEVICE_DTS).dtb $@.boot/$(notdir $(DEVICE_DTS)).dtb
	mkimage -A arm64 -O linux -T script -C none -a 0 -e 0 \
		-n 'FRDM-i.MX95 OpenWrt boot' \
		-d $(TOPDIR)/target/linux/imx/image/bootscript-imx95-frdm \
		$@.boot/boot.scr
	$(CP) $(TOPDIR)/target/linux/imx/image/extlinux-imx95-frdm.conf \
		$@.boot/extlinux/extlinux.conf
endef

define Build/imx95-sdcard-img
	SIGNATURE="$(IMG_PART_SIGNATURE)" PARTOFFSET=16M PADDING=1 \
		$(SCRIPT_DIR)/gen_image_generic.sh $@ \
		$(IMX95_SD_KERNEL_PARTSIZE) $@.boot \
		$(IMX95_SD_ROOTFS_PARTSIZE) $(IMAGE_ROOTFS) \
		1024
	rm -rf $@.boot
endef

define Build/imx95-boot-partition
	make_ext4fs -J -L kernel -l $(IMX95_SD_KERNEL_PARTSIZE)M \
		$@ $@.boot
	rm -rf $@.boot
endef

define Build/imx95-rootfs-partition
	dd if=/dev/zero of=$@ bs=1M count=$(IMX95_SD_ROOTFS_PARTSIZE)
	dd if=$(IMAGE_ROOTFS) of=$@ conv=notrunc
endef

define Build/imx95-append-flash
	test -f $(IMX95_BOOT_CONTAINER)
	dd if=$(IMX95_BOOT_CONTAINER) of=$@ bs=1K seek=32 conv=notrunc
endef

define Device/Default
  PROFILES := Default
  FILESYSTEMS := squashfs ext4
  DEVICE_DTS_DIR := $(DTS_DIR)/freescale
  KERNEL_INSTALL := 1
  KERNEL_NAME := Image
  KERNEL := kernel-bin
  IMAGES := sdcard.img.gz boot-partition.img.gz rootfs-partition.img.gz
  IMAGE/sdcard.img.gz := imx95-boot-img | imx95-sdcard-img | gzip
  IMAGE/boot-partition.img.gz := imx95-boot-img | imx95-boot-partition | gzip
  IMAGE/rootfs-partition.img.gz := imx95-rootfs-partition | gzip
endef

define Device/nxp_frdm-imx95
  $(call Device/Default)
  DEVICE_VENDOR := NXP
  DEVICE_MODEL := FRDM-i.MX95
  DEVICE_VARIANT := SD Boot
  DEVICE_DTS := imx95-15x15-frdm
  DEVICE_PACKAGES := kmod-usb3 kmod-usb-net kmod-wireguard wireguard-tools \
	kmod-nxp-wlan nxp-iw612-firmware iw iwinfo \
	-wpad-basic-mbedtls wpad-mbedtls \
	ucode luci luci-compat luci-i18n-base-zh-cn \
	luci-i18n-firewall-zh-cn luci-proto-wireguard qrencode \
	luci-app-openclash openclash-core-mihomo
  SUPPORTED_DEVICES := fsl,frdm-imx95
  ifneq ($(wildcard $(IMX95_BOOT_CONTAINER)),)
    IMAGES += sdcard-combined.img.gz
    IMAGE/sdcard-combined.img.gz := imx95-boot-img | imx95-sdcard-img | \
	  imx95-append-flash | gzip
  endif
endef
TARGET_DEVICES += nxp_frdm-imx95
