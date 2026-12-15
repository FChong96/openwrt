include $(TOPDIR)/rules.mk

PKG_NAME:=openclash-core-mihomo
PKG_VERSION:=1.19.28
PKG_RELEASE:=1

PKG_SOURCE:=mihomo-linux-arm64-v$(PKG_VERSION).gz
PKG_SOURCE_URL:=https://github.com/MetaCubeX/mihomo/releases/download/v$(PKG_VERSION)
PKG_HASH:=2474450cd1c41dfa53036a54a4e85579f493d3af524d86c3d4b8e2b240b56cd2

PKG_LICENSE:=GPL-3.0-only
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=FChong96

include $(INCLUDE_DIR)/package.mk

define Package/openclash-core-mihomo
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Web Servers/Proxies
  TITLE:=Mihomo core for OpenClash
  URL:=https://github.com/MetaCubeX/mihomo
  DEPENDS:=@aarch64
endef

define Package/openclash-core-mihomo/description
 Installs the pinned official Linux ARM64 Mihomo binary as the OpenClash
 clash_meta core.
endef

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	gzip -dc $(DL_DIR)/$(PKG_SOURCE) > $(PKG_BUILD_DIR)/clash_meta
endef

define Build/Compile
endef

define Package/openclash-core-mihomo/install
	$(INSTALL_DIR) $(1)/etc/openclash/core
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/clash_meta \
		$(1)/etc/openclash/core/clash_meta
endef

$(eval $(call BuildPackage,openclash-core-mihomo))
