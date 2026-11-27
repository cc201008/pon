# SPDX-License-Identifier: GPL-2.0-only
#
# AN7581 PCM/ZSI/SLIC/FXS source package.

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=an7581-voice
PKG_RELEASE:=5
PKG_LICENSE:=GPL-2.0-only

# The XG-140G PEF32001 backend is developed on the local XG-140G-TF
# branch.  Point the package at that branch while it is being brought up;
# switch back to the GitHub URL and hash once the branch is published.
PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=file:///home/ming/airoha-voip
PKG_SOURCE_VERSION:=0c08c9bef8f066d1c8203bd14572dd3bfa81b03c
PKG_SOURCE_DATE:=2026-11-28
PKG_SOURCE_SUBDIR:=airoha-voip-XG-140G-TF
PKG_SOURCE:=airoha-voip-XG-140G-TF.tar.zst
PKG_MIRROR_HASH:=skip

PKG_BUILD_DIR:=$(KERNEL_BUILD_DIR)/an7581-voice
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

PKG_VERSION:=

define KernelPackage/an7581-pcm
  SUBMENU:=Voice over IP
  TITLE:=Airoha AN7581 PCM engine
  DEPENDS:=@TARGET_airoha_an7581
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
  DEPENDS:=@TARGET_airoha_an7581 +kmod-an7581-pcm
  FILES:=$(PKG_BUILD_DIR)/an7581-zsi.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-zsi/description
 AN7581 ZSI transport for Zarlink SLICs.  The PCM clock/slot setup is owned
 by kmod-an7581-pcm; this module only configures the ZSI wrapper and reset.
endef

define KernelPackage/an7581-csi
  SUBMENU:=Voice over IP
  TITLE:=Airoha AN7581 CSI transport
  DEPENDS:=@TARGET_airoha_an7581
  FILES:=$(PKG_BUILD_DIR)/an7581-csi.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-csi/description
 AN7581 CSI wrapper transport.  Shared by CSI SLIC backends.
endef

define KernelPackage/an7581-slic-le9641
  SUBMENU:=Voice over IP
  TITLE:=Airoha AN7581 SLIC (Le9641)
  DEPENDS:=@TARGET_airoha_an7581 +kmod-fxs-core +kmod-an7581-pcm \
	+kmod-an7581-zsi
  FILES:=$(PKG_BUILD_DIR)/an7581-slic-le9641.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-slic-le9641/description
 AN7581 SLIC core for the Zarlink Le9641/Le9642 ZSI backend.
endef

define KernelPackage/an7581-slic-le9641/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo an7581-slic-le9641 > $(1)/etc/modules.d/10-an7581-slic-le9641
endef

define KernelPackage/an7581-slic-pef32001
  SUBMENU:=Voice over IP
  TITLE:=Airoha AN7581 SLIC (PEF32001)
  DEPENDS:=@TARGET_airoha_an7581 +kmod-fxs-core +kmod-an7581-pcm \
	+kmod-an7581-csi
  FILES:=$(PKG_BUILD_DIR)/an7581-slic-pef32001.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-slic-pef32001/description
 AN7581 SLIC core for the MaxLinear PEF32001 CSI backend.
endef

define KernelPackage/an7581-slic-pef32001/install
	$(INSTALL_DIR) $(1)/etc/modules.d $(1)/lib/firmware
	echo an7581-slic-pef32001 > $(1)/etc/modules.d/10-an7581-slic-pef32001
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/DXS_BBD_IBB12.bin $(1)/lib/firmware/
endef

define KernelPackage/an7581-fxs
  SUBMENU:=Voice over IP
  TITLE:=AN7581 FXS line provider
  DEPENDS:=@TARGET_airoha_an7581 +kmod-fxs-core +kmod-an7581-pcm
  FILES:=$(PKG_BUILD_DIR)/an7581-fxs.ko
  AUTOLOAD:=
endef

define KernelPackage/an7581-fxs/description
 Binds the AN7581 PCM engine and the selected SLIC backend to the generic
 fxs-core line.  Creates /dev/fxs0 and /dev/fxs0-pcm.
endef

define KernelPackage/an7581-fxs/install
	$(INSTALL_DIR) $(1)/etc/modules.d
	echo an7581-fxs > $(1)/etc/modules.d/20-an7581-fxs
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
$(eval $(call KernelPackage,an7581-slic-le9641))
$(eval $(call KernelPackage,an7581-slic-pef32001))
$(eval $(call KernelPackage,an7581-fxs))
