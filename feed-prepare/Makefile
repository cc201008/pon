# SPDX-License-Identifier: GPL-2.0-only
#
# Feed preparation hook.
#
# This is an internal, hidden, build-only package.  It exists so that the
# patches this feed carries for other feeds are applied automatically while
# `./scripts/feeds update` generates the feed index and while the build scans
# package metadata.  That parsing is the only automatic hook a feed has; it
# lets a product tree use the feed without adding any feed-specific code to
# its own scripts.
#
# The script it calls is idempotent and quiet in the steady state.  During
# `feeds update` it also regenerates the indexes of the feeds it patched, so
# the subsequent `feeds install` sees the patched package lists.

PON_FEED_PREPARE_STATUS := $(shell bash $(CURDIR)/../scripts/apply-feed-patches.sh --topdir "$(TOPDIR)" --feed-dir "$(CURDIR)/.." --tmp-dir "$(TMP_DIR)" >/dev/null; printf '%s' $$?)

ifneq ($(PON_FEED_PREPARE_STATUS),0)
  $(error The pon feed patches could not be applied; see the error above)
endif

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/package.mk

PKG_NAME:=pon-feed-prepare
PKG_VERSION:=1
PKG_RELEASE:=1
PKG_LICENSE:=GPL-2.0

define Package/pon-feed-prepare
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Pon feed preparation hook
  BUILDONLY:=1
  HIDDEN:=1
endef

define Package/pon-feed-prepare/description
  Internal hook that applies the cross-feed patches shipped by the pon feed.
endef

define Build/Prepare
endef

define Build/Compile
endef

$(eval $(call BuildPackage,pon-feed-prepare))
