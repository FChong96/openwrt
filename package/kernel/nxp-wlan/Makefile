# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=nxp-wlan
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/nxp-imx/mwifiex.git
PKG_SOURCE_DATE:=2026-06-02
PKG_SOURCE_VERSION:=2e481212d262758cbd4d0fc7ea95a2ad5f704bc3
PKG_MIRROR_HASH:=3d27f7d49bfa8b18d889b3991a9e4bd2c629742a89dd1d2ad080ab0a01cb58a8

PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=FChong96
PKG_BUILD_PARALLEL:=1

STAMP_CONFIGURED_DEPENDS := \
	$(STAGING_DIR)/usr/include/mac80211-backport/backport/autoconf.h

include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/package.mk

define KernelPackage/nxp-wlan
  SUBMENU:=Wireless Drivers
  TITLE:=NXP IW612 SDIO WLAN driver
  URL:=https://github.com/nxp-imx/mwifiex
  DEPENDS:=@TARGET_imx_cortexa55 +kmod-cfg80211 +kmod-mmc +nxp-iw612-firmware
  FILES:= \
	$(PKG_BUILD_DIR)/mlan.ko \
	$(PKG_BUILD_DIR)/moal.ko
  AUTOLOAD:=$(call AutoLoad,50,mlan moal)
  MODPARAMS.moal:=mod_para=nxp/wifi_mod_para.conf
endef

define KernelPackage/nxp-wlan/description
 NXP out-of-tree full-MAC WLAN driver for the IW612 module connected over
 SDIO on the NXP FRDM-i.MX95 board. Both station and uAP modes are enabled.
endef

NOSTDINC_FLAGS := \
	$(KERNEL_NOSTDINC_FLAGS) \
	-I$(PKG_BUILD_DIR) \
	-I$(PKG_BUILD_DIR)/mlan \
	-I$(STAGING_DIR)/usr/include/mac80211-backport \
	-I$(STAGING_DIR)/usr/include/mac80211-backport/uapi \
	-I$(STAGING_DIR)/usr/include/mac80211 \
	-I$(STAGING_DIR)/usr/include/mac80211/uapi \
	-include backport/backport.h

NXP_WLAN_MAKE_FLAGS := \
	CONFIG_NXP_WLAN_DRIVER=m \
	CONFIG_OPENWRT_SUPPORT=y \
	CPTCFG_CFG80211=m \
	CONFIG_64BIT=y \
	CONFIG_SD9177=y \
	CONFIG_SD8887=n \
	CONFIG_SD8897=n \
	CONFIG_SD8977=n \
	CONFIG_SD8978=n \
	CONFIG_SD8987=n \
	CONFIG_SD9097=n \
	CONFIG_SD9098=n \
	CONFIG_SDIW610=n \
	CONFIG_SDIW624=n \
	CONFIG_SDAW693=n \
	CONFIG_USB8897=n \
	CONFIG_USB8978=n \
	CONFIG_USB9097=n \
	CONFIG_USB9098=n \
	CONFIG_USBIW610=n \
	CONFIG_USBIW624=n \
	CONFIG_PCIE8897=n \
	CONFIG_PCIE9097=n \
	CONFIG_PCIE9098=n \
	CONFIG_PCIEIW624=n \
	CONFIG_PCIEAW693=n

define Build/Compile
	+$(KERNEL_MAKE) $(PKG_JOBS) \
		M="$(PKG_BUILD_DIR)" \
		NOSTDINC_FLAGS="$(NOSTDINC_FLAGS)" \
		$(NXP_WLAN_MAKE_FLAGS) \
		modules
endef

$(eval $(call KernelPackage,nxp-wlan))
