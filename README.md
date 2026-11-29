# openwrt-pon-feed

PonWrt 的外置软件包 feeds

主树（`yveming/openwrt-pon` 的 `pon` 分支）只保留官方基座、产品补丁和产品树
自带的包；本 feed 收纳“需要单独打包、但官方基座没有”的包。

## 用法

```sh
# 主树仓库根目录
echo 'src-git pon_feed https://github.com/yveming/openwrt-pon-feed.git' >> feeds.conf
./scripts/feeds update pon_feed
./scripts/feeds install -a
```

## 包清单

| 目录 | 包名 | 说明 |
| --- | --- | --- |
| `kernel/slic-core` | `kmod-slic-core` | SLIC transport and device core |
| `kernel/fxs-core` | `kmod-fxs-core`、`kmod-fxs-dummy` | FXS line core with control and PCM devices |
| `kernel/an7581-csi` | `kmod-an7581-csi` | AN7581 CSI transport interface |
| `kernel/an7581-zsi` | `kmod-an7581-zsi` | AN7581 ZSI transport interface |
| `kernel/an7581-pcm` | `kmod-an7581-pcm` | AN7581 PCM engine |
| `kernel/an7581-fxs` | `kmod-an7581-fxs` | AN7581 FXS line provider for fxs-core |
| `kernel/pef32001` | `kmod-pef32001` | MaxLinear PEF32001 DUSLIC-XS driver |
| `kernel/le9641` | `kmod-le9641` | Microsemi Le9641 SLIC driver |
| `net/asterisk-chan-fxs` | `asterisk-chan-fxs` | Asterisk channel driver for fxs-core lines |
| `luci/luci-app-voip` | `luci-app-voip`、`luci-i18n-voip-zh-cn` | LuCI VoIP configuration |
| `kernel/nf-nathelper-fcc` | `kmod-nf-nathelper-fcc` | FCC/HW NAT 辅助模块 |
| `iptv/kernel/iptv` | `kmod-iptv` | IPTV 单设备双 VLAN 驱动 + UCI/init/apply |
| `iptv/luci/luci-app-iptv` | `luci-app-iptv` | IPTV LuCI 页面 |
| `luci/luci-app-airoha-npu` | `luci-app-airoha-npu` | 通用 Airoha AN7581/AN7583 NPU/CPU/Frame Engine 状态页 |

说明：

- 语音包是 thin package：本 feed 只保存 `Makefile`，源码由
  `airoha-voip.mk` 统一 pin 并下载，不在本仓库复制。
- 修改语音源码版本时只改 `airoha-voip.mk` 的 `PKG_SOURCE_VERSION`、
  `PKG_SOURCE_DATE` 和 tarball 名称，所有语音包一起更新。
- CSI/PEF 和 ZSI/Le9641 由设备 profile 按芯片选择。
- `nf-nathelper-fcc`、`iptv`、`luci-app-airoha-npu` 保持原来的 thin package
  方式，源码在构建时从各自上游拉取。

## 不在本 feed 的包

这些包已经移到更合适的位置，不由本 feed 维护：

| 包 | 位置 | 原因 |
| --- | --- | --- |
| `luci-app-airoha-factory`、`-fancontrol`、`-recovery`、`luci-app-mesh-conf`、`luci-app-netmode` | `naoki66/luci-app-airoha` feed | 有独立上游仓库 |
| `luci-app-mlo` | 主树 `package/emortal/luci-app-mlo` | naoki66 产品树的一部分，没有独立上游仓库 |
| `airoha-an7581-mt7996-board` | 主树 `package/network/config/` | XR1710G/W1700K 板级配置，没有独立上游仓库 |
| `znxt-zn515-mt7916-eeprom` | 主树 `package/firmware/` | 板级 firmware 数据 |
| `clientstatus` / `luci-app-clientstatus` | 删除 | 未使用，且只有预编译二进制 |

`pon_drivers`、`pon_userspace` 保持独立 feed，不并入本仓库：
它们的构建逻辑（kernel module / Rust）由各自上游维护。

## 维护约定

- feed 里只放打包 Makefile、补丁和少量本地文件；上游源码通过 `PKG_SOURCE`
  获取，不复制进本仓库。
- 语音包的公共 pin 只放在 `airoha-voip.mk`。
- 需要顺序的补丁用 `series`，补丁文件名优先使用能说明用途的全称；
  内核 target 补丁保留数字前缀。
- 改上游版本时同步更新对应 Makefile 的 `PKG_SOURCE_VERSION` 和
  `PKG_MIRROR_HASH`。
- 新增/删除包时同步更新本 README。

## 来源与许可

各包版权归原作者所有，沿用各包内的许可证。本仓库只做集中托管和打包，
便于主树保持干净。
