# SPDX-License-Identifier: GPL-2.0-only
#
# Standalone OpenWrt package for the RTSP conntrack/NAT helpers.
#
# The RTSP helper originally shipped inside xtables-addons.  Fetch the same
# upstream tarball and apply the RTSP source patch maintained by the packages
# feed (updated by pon's feed patch for the Linux 7.3 helper API), so the
# kernel modules build without iptables/xtables or an ipt-core dependency.

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=nf-nathelper-rtsp
PKG_VERSION:=3.31
PKG_RELEASE:=1

PKG_SOURCE:=xtables-addons-$(PKG_VERSION).tar.zst
PKG_SOURCE_URL:=https://inai.de/files/xtables-addons/
PKG_HASH:=e22efc25b7bbb3436d1b7cdc309b1857ea933f7e5c7d88fbe6951a1e3e582a80

PKG_MAINTAINER:=ming
PKG_LICENSE:=GPL-2.0

include $(INCLUDE_DIR)/package.mk

RTSP_PATCH_DIR:=$(TOPDIR)/feeds/packages/net/xtables-addons/patches
RTSP_PATCH:=100-add-rtsp-conntrack.patch

TAR_OPTIONS+= --strip-components 1
TAR_CMD=$(HOST_TAR) -C $(1) $(TAR_OPTIONS)

define Build/Prepare
	$(PKG_UNPACK)
	$(KPATCH) $(PKG_BUILD_DIR) $(RTSP_PATCH_DIR) $(RTSP_PATCH)
endef

define Build/Configure
endef

define KernelPackage/nf-nathelper-rtsp
  SUBMENU:=Netfilter Extensions
  TITLE:=Conntrack and NAT for RTSP
  DEPENDS:=+kmod-nf-conntrack +kmod-nf-nat
  FILES:=$(PKG_BUILD_DIR)/extensions/rtsp/nf_conntrack_rtsp.ko \
	$(PKG_BUILD_DIR)/extensions/rtsp/nf_nat_rtsp.ko
  AUTOLOAD:=$(call AutoProbe,nf_conntrack_rtsp nf_nat_rtsp)
  PROVIDES:=kmod-ipt-nathelper-rtsp
endef

define KernelPackage/nf-nathelper-rtsp/description
 Conntrack and NAT helpers for the RTSP protocol.
endef

define Build/Compile
	$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/extensions/rtsp" modules
endef

$(eval $(call KernelPackage,nf-nathelper-rtsp))
