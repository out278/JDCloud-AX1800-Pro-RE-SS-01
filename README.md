# JDCloud RE-SS-01 OpenWrt (minimal)

Forked from [xiaofu2415/JDCloud-AX1800-Pro-RE-SS-01](https://github.com/xiaofu2415/JDCloud-AX1800-Pro-RE-SS-01), customized for **JDCloud RE-SS-01 (AX1800 Pro / qualcommax ipq60xx)** as a minimal office LAN device.

## Source
- Source: [LiBwrt/LibWrt](https://github.com/LiBwrt/LibWrt) branch `25.12-nss` (Linux 6.12)
- Target: `qualcommax/ipq60xx` / device `jdcloud_re-ss-01`

## What this build includes (minimal)
- USB printer: `kmod-usb-printer` + `kmod-lp` + `p910nd` + LuCI (zh-cn)
- File sharing: `luci-app-samba4` + LuCI (zh-cn)
- NTFS: `ntfs-3g` + `ntfs-3g-utils` + `block-mount` + `kmod-fuse` (for proper Chinese filename support)
- `luci-app-lucky` + LuCI (zh-cn)
- LuCI zh-cn + `luci-theme-bootstrap`
- Bundled `luci-app-woldash` (APK) + default config via `files/usr/share/woldash/` and `files/etc/uci-defaults/`

## What is intentionally NOT included
No PassWall / MosDNS / AdGuardHome / Docker / Tailscale / SQM / nlbwmon / Argon / extra plugins.

## Default device behavior (uci-defaults)
- All ports bridged into `br-lan` (including WAN port) and `br-lan` uses **DHCP client** (LAN-side device mode).
- **Firewall disabled** by default (`/etc/init.d/firewall disable`).
- **WiFi kept at firmware defaults** (not modified by this repo).
- Dropbear listens on all interfaces.
- Installs bundled woldash package/config on first boot if present.

## Build
1. Open Actions and enable workflows on the fork if prompted.
2. Run **Build JDCloud RE-SS-01** (workflow_dispatch, `main`).
3. Download `*-squashfs-sysupgrade.bin` (or factory image for first flash as appropriate).

## Notes
- `factory.bin` is padded for RE-SS-01 eMMC flashing (see workflow script).
- Flashing wipes config; back up `/etc/config` before upgrading.

这是一个 Open-WRT 的交换机没有wan口了，它自动获取 IP 地址，可以联网，可以连接打印机，可以接移动硬盘做共享。
