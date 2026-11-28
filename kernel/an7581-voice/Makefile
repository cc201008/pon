# SPDX-License-Identifier: GPL-2.0-only
#
# AN7581 PCM/ZSI/CSI/SLIC/FXS source package.

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=an7581-voice
PKG_RELEASE:=5
PKG_LICENSE:=GPL-2.0-only

# The generic SLIC core and the XG-140G-TF branch are published together.
PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/yveming/airoha-voip.git
PKG_SOURCE_VERSION:=a67472e784dedee45557eba29538f7abd64d6817
PKG_SOURCE_DATE:=2026-11-29
PKG_SOURCE_SUBDIR:=airoha-voip-XG-140G-TF
PKG_SOURCE:=airoha-voip-XG-140G-TF.tar.zst
PKG_MIRROR_HASH:=skip

PKG_BUILD_DIR:=$(KERNEL_BUILD_DIR)/an7581-voice
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

PKG_VERSION:=

define KernelPackage/slic-core
  SUBMENU:=Voice over IP
  TITLE:=Generic SLIC transport/device core
  DEPENDS:=@TARGET_airoha_an7581
  FILES:=$(PKG_BUILD_DIR)/slic-core.ko
  AUTOLOAD:=
endef

define KernelPackage/slic-core/description
 Generic SLIC transport registry, device registration and PCM readiness
 notifications.  Chip and transport drivers do not need to know each other.
endef

define KernelPackage/an7581-pcm
  SUBMENU:=Voice over IP
  TITLE:=Airoha AN7581 PCM engine
  DEPENDS:=@TARGET_airoha_an7581 +kmod-slic-core
  FILES:=$(PKG_BUILD_DIR)/an7581-pcm.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-pcm/description
 AN7581 PCM engine with the PCM clock/slot bring-up, OSLEC line echo
 cancellation and a /proc/an7581-pcm diagnostic interface.
endef

define KernelPackage/an7581-zsi
  SUBMENU:=Voice over IP
  TITLE:=Airoha AN7581 ZSI transport
  DEPENDS:=@TARGET_airoha_an7581 +kmod-slic-core +kmod-an7581-pcm
  FILES:=$(PKG_BUILD_DIR)/an7581-zsi.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-zsi/description
 AN7581 ZSI transport.  It registers a generic slic_transport; the PCM
 clock/slot setup is owned by kmod-an7581-pcm.
endef

define KernelPackage/an7581-zsi/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo an7581-zsi > $(1)/etc/modules.d/an7581-zsi
endef

define KernelPackage/an7581-csi
  SUBMENU:=Voice over IP
  TITLE:=Airoha AN7581 CSI transport
  DEPENDS:=@TARGET_airoha_an7581 +kmod-slic-core
  FILES:=$(PKG_BUILD_DIR)/an7581-csi.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-csi/description
 AN7581 CSI transport.  It registers a generic slic_transport and owns the
 CSI SCU/clock/pinmux/reset resources.
endef

define KernelPackage/an7581-csi/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo an7581-csi > $(1)/etc/modules.d/an7581-csi
endef

define KernelPackage/pef32001
  SUBMENU:=Voice over IP
  TITLE:=MaxLinear PEF32001 SLIC
  DEPENDS:=@TARGET_airoha_an7581 +kmod-slic-core +kmod-fxs-core
  FILES:=$(PKG_BUILD_DIR)/pef32001.ko
  AUTOLOAD:=
endef

define KernelPackage/pef32001/description
 MaxLinear PEF32001 DXS/CSI SLIC driver.  It uses the generic slic-core
 transport API and does not contain AN7581 register access.
endef

define KernelPackage/pef32001/install
	$(INSTALL_DIR) $(1)/etc/modules.d $(1)/lib/firmware
	echo pef32001 > $(1)/etc/modules.d/pef32001
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/DXS_BBD_IBB12.bin $(1)/lib/firmware/
endef

define KernelPackage/le9641
  SUBMENU:=Voice over IP
  TITLE:=Zarlink Le9641/Le9642 SLIC
  DEPENDS:=@TARGET_airoha_an7581 +kmod-slic-core +kmod-fxs-core
  FILES:=$(PKG_BUILD_DIR)/le9641.ko
  AUTOLOAD:=
endef

define KernelPackage/le9641/description
 Zarlink Le9641/Le9642 VP886 SLIC driver.  It uses the generic slic-core
 transport API and does not contain AN7581 ZSI register access.
endef

define KernelPackage/le9641/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo le9641 > $(1)/etc/modules.d/le9641
endef

define KernelPackage/an7581-fxs
  SUBMENU:=Voice over IP
  TITLE:=AN7581 FXS line provider
  DEPENDS:=@TARGET_airoha_an7581 +kmod-fxs-core +kmod-an7581-pcm \
	+kmod-slic-core
  FILES:=$(PKG_BUILD_DIR)/an7581-fxs.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-fxs/description
 Binds the AN7581 PCM engine to the SLIC device registered with slic-core.
 Creates /dev/fxs0 and /dev/fxs0-pcm.
endef

define KernelPackage/an7581-fxs/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo an7581-fxs > $(1)/etc/modules.d/an7581-fxs
endef

define Build/Prepare
	rm -rf $(PKG_BUILD_DIR)
	mkdir -p $(PKG_BUILD_DIR)
	$(STAGING_DIR_HOST)/bin/zstd -dc $(DL_DIR)/$(PKG_SOURCE) | \
		$(TAR) -x -C $(PKG_BUILD_DIR) --strip-components=4 \
			$(PKG_SOURCE_SUBDIR)/kernel/an7581-voice/src
endef

define Build/Compile
	+$(KERNEL_MAKE) $(PKG_JOBS) M="$(PKG_BUILD_DIR)" modules
endef

PKG_RELEASE:=5
$(eval $(call KernelPackage,an7581-pcm))
$(eval $(call KernelPackage,an7581-zsi))

PKG_RELEASE:=1
$(eval $(call KernelPackage,an7581-csi))

PKG_RELEASE:=1
$(eval $(call KernelPackage,slic-core))
$(eval $(call KernelPackage,pef32001))
$(eval $(call KernelPackage,le9641))

PKG_RELEASE:=1
$(eval $(call KernelPackage,an7581-fxs))
