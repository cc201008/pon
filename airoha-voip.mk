# SPDX-License-Identifier: GPL-2.0-only
#
# Shared source pin for the airoha-voip thin packages.

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/cc201008/airoha-voip.git
PKG_SOURCE_VERSION:=80a46524d4cf1c57d9afa36fe134058b7a043deb
PKG_SOURCE_DATE:=2026-12-13
PKG_SOURCE_SUBDIR:=airoha-voip-XG-140G-TF
PKG_SOURCE:=airoha-voip-XG-140G-TF.tar.zst
PKG_MIRROR_HASH:=skip

define Extract/Voip
	$(STAGING_DIR_HOST)/bin/zstd -dc $(DL_DIR)/$(PKG_SOURCE) | \
		$(TAR) -x -C $(PKG_BUILD_DIR) --strip-components=$(1) $(2)
endef
