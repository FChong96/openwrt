# FRDM-i.MX95 home gateway

This Cortex-A55 target uses OpenWrt's Linux 6.18 kernel. The router profile enables the serial console, SD/eMMC, NETC Ethernet, the IW612 SDIO wireless driver, LuCI and WireGuard. The default port mapping is LAN on eth1 and WAN on eth0. Check interface ordering on the actual board before connecting a WAN cable.

## Building

Use a clean checkout with the OpenWrt build prerequisites and GNU awk installed. Review the pinned dependencies and their terms before building. The helper updates feeds, selects the board profile, expands it with make defconfig and starts the build.

~~~sh
./scripts/build-imx95-frdm.sh -j4
~~~

For manual configuration, use configs/frdm-imx95-vpn.config as the seed after preparing feeds. Supply local network settings separately. No network credentials, subscriptions or device keys are required to obtain the sources.

The normal SD image needs a working FRDM bootloader. Separate boot and root filesystem images are also produced. A combined image is optional and requires a separately obtained, board-matched local boot container named imx95-frdm-flash.bin. Do not commit it. The local container and generated images are outside this source release.

## Source and license notes

- The [board device tree](https://github.com/nxp-imx/linux-imx/blob/lf-6.12.34-2.1.0/arch/arm64/boot/dts/freescale/imx95-15x15-frdm.dts) retains the NXP copyright and GPL-2.0-or-later or MIT choice. The adaptation omits vendor multimedia and remote-processor nodes, stabilizes aliases and adjusts NETC controllers and Ethernet PHY identification for the router target.
- The [GPLv2 wireless driver](https://github.com/nxp-imx/mwifiex/tree/2e481212d262758cbd4d0fc7ea95a2ad5f704bc3) is fetched at build time. Three patches handle uAP cfg80211 selection, timekeeping without the RTC class and 2.4 GHz basic rates.
- IW612 firmware is proprietary. The recipe refers to the official repository and verifies hashes. Read the [Software Content Register](https://github.com/nxp-imx/imx-firmware/blob/cc78ca8b1ee28ff741bcc160246f61b008f6c89f/SCR-imx-firmware.txt) and [license](https://github.com/nxp-imx/imx-firmware/blob/cc78ca8b1ee28ff741bcc160246f61b008f6c89f/LICENSE.txt) before using or distributing any resulting artifacts. No firmware binaries are included here.

This is a source port. Validate a fresh build on your board before deployment. The additional LuCI and OpenClash components are documented in [home gateway additions](../../../contrib/home-gateway/README.md).
