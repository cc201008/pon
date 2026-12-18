# External PON Package Feeds

PonWrt 的外置软件包 feeds

主树（`cc201008/openwrt-pon` 的 `pon` 分支）只保留官方基座、产品补丁和产品树
自带的包；本 feed 收纳“需要单独打包、但官方基座没有”的包。

## 用法

```sh
# 主树仓库根目录
echo 'src-git pon_feed https://github.com/cc201008/pon.git' >> feeds.conf
./scripts/feeds update -a
./scripts/feeds install -a
```

## 包清单

顶层目录按软件包归类：`voip/` 收纳 Airoha VoIP 套件，`iptv/` 收纳 IPTV
套件，其余单包直接使用同名顶层目录。

| 目录 | 包名 | 说明 |
| --- | --- | --- |
| `voip/kernel/slic-core` | `kmod-slic-core` | SLIC transport and device core |
| `voip/kernel/fxs-core` | `kmod-fxs-core`、`kmod-fxs-dummy` | FXS line core with control and PCM devices |
| `voip/kernel/an758x-csi` | `kmod-an758x-csi` | AN758x CSI transport interface |
| `voip/kernel/an758x-zsi` | `kmod-an758x-zsi` | AN758x ZSI transport interface |
| `voip/kernel/an758x-pcm` | `kmod-an758x-pcm` | AN758x PCM engine |
| `voip/kernel/an758x-fxs` | `kmod-an758x-fxs` | AN758x FXS line provider for fxs-core |
| `voip/kernel/pef32001` | `kmod-pef32001` | MaxLinear PEF32001 DUSLIC-XS driver |
| `voip/kernel/le9641` | `kmod-le9641` | Microsemi Le9641 SLIC driver |
| `voip/net/asterisk-chan-fxs` | `asterisk-chan-fxs` | Asterisk channel driver for fxs-core lines |
| `voip/luci/luci-app-voip` | `luci-app-voip`、`luci-i18n-voip-zh-cn` | LuCI VoIP configuration |
| `nf-nathelper-fcc` | `kmod-nf-nathelper-fcc` | FCC/HW NAT 辅助模块 |
| `nf-nathelper-rtsp` | `kmod-nf-nathelper-rtsp` | 独立 RTSP conntrack/NAT 辅助模块（支持 Linux 7.3+） |
| `iptv/kernel/iptv` | `kmod-iptv` | IPTV 单设备双 VLAN 驱动 + UCI/init/apply |
| `iptv/luci/luci-app-iptv` | `luci-app-iptv` | IPTV LuCI 页面 |
| `luci-app-airoha-npu` | `luci-app-airoha-npu` | 通用 Airoha AN7581/AN7583 NPU/CPU/Frame Engine 状态页 |

说明：

- 语音包是 thin package：本 feed 只保存 `Makefile`，源码由
  `voip/airoha-voip.mk` 统一 pin 并下载，不在本仓库复制。
- 修改语音源码版本时只改 `voip/airoha-voip.mk` 的 `PKG_SOURCE_VERSION`、
  `PKG_SOURCE_DATE` 和 tarball 名称，所有语音包一起更新。
- CSI/PEF 和 ZSI/Le9641 由设备 profile 按芯片选择。
- `nf-nathelper-fcc`、`iptv`、`luci-app-airoha-npu` 保持原来的 thin package
  方式，源码在构建时从各自上游拉取；`nf-nathelper-rtsp` 复用 xtables-addons
  源码包和 `packages` feed 中的 RTSP 源码补丁（由本 feed 的补丁适配 Linux
  7.3+），只编译 RTSP 内核模块，不依赖 iptables/ipt-core。

## 跨 feed 补丁

本 feed 通过 `patches/feeds/<target-feed>/` 携带对其他 feed 的补丁，并由
`feed-prepare/Makefile` 中的隐藏内部包在 `feeds update` 生成索引时自动应用：

- `patches/feeds/packages/net/xtables-addons/100-remove-nf-nathelper-rtsp.patch`：
  从 `packages` feed 的 `xtables-addons` 中移除旧的 RTSP 包定义，并原地更新
  原有的 `100-add-rtsp-conntrack.patch` 以适配 Linux 7.3+ helper API；
  `nf-nathelper-rtsp` 直接复用这个 RTSP 源码补丁，不再复制或重写整套 RTSP
  源码。
- `patches/feeds/pon_userspace/100-retire-luci-app-iptv.patch`：
  退役 `pon_userspace` 中旧的 `luci-app-iptv`，避免与
  `pon/iptv/luci/luci-app-iptv` 冲突。

`feed-prepare` 是 `BUILDONLY`/`HIDDEN` 的内部包，不进固件。产品树不需要修改
`scripts/feeds` 或 `scripts/apply-feed-patches.sh`；只需按标准流程执行
`./scripts/feeds update -a` 和 `./scripts/feeds install -a`。`feeds update`
解析 feed 的包 Makefile 时会触发 `feed-prepare`，由
`scripts/apply-feed-patches.sh` 应用补丁、清理失效 symlink，并在需要时用
`feeds update -i <受影响 feed>` 重建索引，随后 `feeds install -a` 就能看到正确
的包集合。

如果只执行 `make` 而不先执行 `./scripts/feeds update`，`feed-prepare` 也会在
元数据扫描时兜底执行，但此时索引和安装链接可能已经过期，建议重新运行
`feeds update`/`install`。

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
- 语音包的公共 pin 只放在 `voip/airoha-voip.mk`。
- 需要顺序的补丁用 `series`，补丁文件名优先使用能说明用途的全称；
  内核 target 补丁保留数字前缀。
- 改上游版本时同步更新对应 Makefile 的 `PKG_SOURCE_VERSION` 和
  `PKG_MIRROR_HASH`。
- 新增/删除包时同步更新本 README。

## 来源与许可

各包版权归原作者所有，沿用各包内的许可证。本仓库只做集中托管和打包，
便于主树保持干净。
