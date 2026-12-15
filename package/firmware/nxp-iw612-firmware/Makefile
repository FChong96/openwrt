# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=nxp-iw612-firmware
PKG_VERSION:=2026.06.02
PKG_RELEASE:=1

PKG_LICENSE:=NXP-EULA
PKG_MAINTAINER:=FChong96

NXP_FIRMWARE_COMMIT:=cc78ca8b1ee28ff741bcc160246f61b008f6c89f
NXP_FIRMWARE_URL:=https://raw.githubusercontent.com/nxp-imx/imx-firmware/$(NXP_FIRMWARE_COMMIT)

include $(INCLUDE_DIR)/package.mk

define Download/iw612-combo-firmware
  URL:=$(NXP_FIRMWARE_URL)/FwImage_IW612_SD
  FILE:=nxp-iw612-sduart_nw61x_v1.bin.se
  URL_FILE:=sduart_nw61x_v1.bin.se
  HASH:=233f44813e6e1800a066b12e6f77469677281a4b2dacdce6ebf2c468cca9240d
endef
$(eval $(call Download,iw612-combo-firmware))

define Download/iw612-wlan-firmware
  URL:=$(NXP_FIRMWARE_URL)/FwImage_IW612_SD
  FILE:=nxp-iw612-sd_w61x_v1.bin.se
  URL_FILE:=sd_w61x_v1.bin.se
  HASH:=74c9f2ecc650379d0e11f6b4ef9c096cc7ac508fc50b66b1af2d00ff857f5ee1
endef
$(eval $(call Download,iw612-wlan-firmware))

define Download/iw612-module-parameters
  URL:=$(NXP_FIRMWARE_URL)
  FILE:=nxp-iw612-wifi_mod_para.conf
  URL_FILE:=wifi_mod_para.conf
  HASH:=51db4cc7d2679d390cd46450f41e5c0e1046eee7ebbeec0416a1dbffb84c4a46
endef
$(eval $(call Download,iw612-module-parameters))

define Download/iw612-license
  URL:=$(NXP_FIRMWARE_URL)
  FILE:=nxp-iw612-LICENSE.txt
  URL_FILE:=LICENSE.txt
  HASH:=3001cf84018c5cb10d183a678f6ec8a928c797616ba06b398d7ca93c0779aaa2
endef
$(eval $(call Download,iw612-license))

define Download/iw612-scr
  URL:=$(NXP_FIRMWARE_URL)
  FILE:=nxp-iw612-SCR-imx-firmware.txt
  URL_FILE:=SCR-imx-firmware.txt
  HASH:=a05d7e1bb43bd7f3a955f3ff5c4dba3c61a5515df6f4fc5bf150a370e413289e
endef
$(eval $(call Download,iw612-scr))

define Package/nxp-iw612-firmware
  SECTION:=firmware
  CATEGORY:=Firmware
  TITLE:=NXP IW612 SDIO firmware
  URL:=https://github.com/nxp-imx/imx-firmware
  DEPENDS:=@TARGET_imx_cortexa55
endef

define Package/nxp-iw612-firmware/description
 NXP IW612 WLAN/BT combo and WLAN-only firmware plus the NXP module
 parameter file used by the FRDM-i.MX95 SDIO module.
endef

define Build/Compile
	true
endef

define Package/nxp-iw612-firmware/install
	$(INSTALL_DIR) $(1)/lib/firmware/nxp
	$(INSTALL_DATA) \
		$(DL_DIR)/nxp-iw612-sduart_nw61x_v1.bin.se \
		$(1)/lib/firmware/nxp/sduart_nw61x_v1.bin.se
	$(INSTALL_DATA) \
		$(DL_DIR)/nxp-iw612-sd_w61x_v1.bin.se \
		$(1)/lib/firmware/nxp/sd_w61x_v1.bin.se
	$(INSTALL_CONF) \
		$(DL_DIR)/nxp-iw612-wifi_mod_para.conf \
		$(1)/lib/firmware/nxp/wifi_mod_para.conf
	$(INSTALL_DIR) $(1)/usr/share/licenses/nxp-iw612-firmware
	$(INSTALL_DATA) \
		$(DL_DIR)/nxp-iw612-LICENSE.txt \
		$(DL_DIR)/nxp-iw612-SCR-imx-firmware.txt \
		$(1)/usr/share/licenses/nxp-iw612-firmware/
endef

$(eval $(call BuildPackage,nxp-iw612-firmware))
