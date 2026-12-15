#!/bin/sh

set -eu

topdir=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
cd "$topdir"

command -v gawk >/dev/null || {
	echo "gawk is required by the OpenWrt build system" >&2
	exit 1
}

if [ ! -f feeds.conf ]; then
	cp feeds.conf.default feeds.conf
fi

./scripts/feeds update -a
./scripts/feeds install \
	qrencode luci luci-proto-wireguard luci-app-openclash \
	luci-compat luci-lua-runtime luci-lib-base luci-lib-ip \
	luci-lib-jsonc luci-lib-nixio ucode-mod-lua
if [ -e .config ]; then
	echo "Existing .config found. Use a clean build tree or save it first." >&2
	exit 1
fi
cp target/linux/imx/configs/frdm-imx95-vpn.config .config
make defconfig

if [ "$#" -eq 0 ]; then
	set -- "-j$(nproc)"
fi

exec make "$@"
