# Home gateway additions for OpenWrt

These components are optional. Select a supported target and supply your own network settings.

- The World Gateway LuCI theme includes a responsive login screen and navigation. Installing it sets the default LuCI theme on first boot.
- The default feed list pins OpenClash to a specific revision. Existing custom feed lists take precedence.
- The optional openclash-core-mihomo package fetches a checksum-pinned upstream Linux arm64 release during the build. No executable is vendored here.
- The static page in www/openclash links to local LuCI views. It requires LuCI and OpenClash and does not configure network access.

## Build selection

From the OpenWrt tree, update and install the feeds, then select packages for your target.

~~~sh
./scripts/feeds update -a
./scripts/feeds install -a
make menuconfig
~~~

Select luci-theme-world-gateway for the theme. For the optional proxy integration, select luci-app-openclash and, on a compatible 64-bit ARM target, openclash-core-mihomo. Check the relevant upstream licenses before redistributing firmware.

To include the shortcuts page, copy this directory's www/openclash/index.html to files/www/openclash/index.html in the build tree. Keep administration restricted to a trusted network.

## Optional device checks

Run openclash-selftest on the device to check installed files and the core version. The wireguard-selftest script requires administrator privileges, ip and wg. It temporarily creates wg-selftest and uses UDP port 51820. Only run it on a test device where the interface name and port are free. Neither check needs a subscription or a peer configuration.
