# SPDX-License-Identifier: GPL-2.0-only
#
# Shared source pin for the airoha-voip thin packages.

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/cc201008/airoha-voip.git
PKG_SOURCE_VERSION:=1f97ac90e8b775d92c81a8736b0e1dc3f8f8c813
PKG_SOURCE_DATE:=2026-12-07
PKG_SOURCE_SUBDIR:=airoha-voip-XG-140G-TF
PKG_SOURCE:=airoha-voip-XG-140G-TF.tar.zst
PKG_MIRROR_HASH:=skip

define Extract/Voip
	$(STAGING_DIR_HOST)/bin/zstd -dc $(DL_DIR)/$(PKG_SOURCE) | \
		$(TAR) -x -C $(PKG_BUILD_DIR) --strip-components=$(1) $(2)
endef
