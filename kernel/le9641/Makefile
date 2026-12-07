# SPDX-License-Identifier: GPL-2.0-only
include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk
include ../../airoha-voip.mk

PKG_NAME:=le9641
PKG_RELEASE:=1
PKG_LICENSE:=GPL-2.0-only

PKG_BUILD_DIR:=$(KERNEL_BUILD_DIR)/$(PKG_NAME)
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

PKG_VERSION:=

define KernelPackage/le9641
  SUBMENU:=Voice over IP
  TITLE:=Microsemi Le9641 SLIC driver
  DEPENDS:=@(TARGET_airoha_an7581||TARGET_airoha_an7583) +kmod-slic-core +kmod-fxs-core
  FILES:=$(PKG_BUILD_DIR)/le9641.ko
  AUTOLOAD:=
endef

define KernelPackage/le9641/description
 Microsemi Le9641 SLIC driver
endef

define KernelPackage/le9641/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo le9641 > $(1)/etc/modules.d/le9641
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

$(eval $(call KernelPackage,le9641))
