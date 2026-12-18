# SPDX-License-Identifier: GPL-2.0-only
include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk
include ../../airoha-voip.mk

PKG_NAME:=an758x-zsi
PKG_RELEASE:=5
PKG_LICENSE:=GPL-2.0-only

PKG_BUILD_DIR:=$(KERNEL_BUILD_DIR)/$(PKG_NAME)
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

PKG_VERSION:=

define KernelPackage/an758x-zsi
  SUBMENU:=Voice over IP
  TITLE:=AN758x ZSI transport interface
  DEPENDS:=@(TARGET_airoha_an7581||TARGET_airoha_an7583) +kmod-slic-core +kmod-an758x-pcm
  FILES:=$(PKG_BUILD_DIR)/an758x-zsi.ko
  AUTOLOAD:=
endef

define KernelPackage/an758x-zsi/description
 AN758x ZSI transport interface
endef

define KernelPackage/an758x-zsi/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo an758x-zsi > $(1)/etc/modules.d/an758x-zsi
endef

define Build/Prepare
	rm -rf $(PKG_BUILD_DIR)
	mkdir -p $(PKG_BUILD_DIR)
	$(call Extract/Voip,4,$(PKG_SOURCE_SUBDIR)/kernel/$(PKG_NAME)/src)
	$(call Extract/Voip,3,$(PKG_SOURCE_SUBDIR)/kernel/$(PKG_NAME)/Kbuild)
	$(call Extract/Voip,2,$(PKG_SOURCE_SUBDIR)/include)
endef

define Build/Compile
	+$(KERNEL_MAKE) $(PKG_JOBS) M="$(PKG_BUILD_DIR)" modules
endef

$(eval $(call KernelPackage,an758x-zsi))
