#!/bin/bash
git clone --depth 1 https://github.com/destan19/OpenAppFilter package/otherapp/OpenAppFilter
git clone --depth 1 https://github.com/zzsj0928/luci-app-pushbot package/otherapp/luci-app-pushbot

# Theme
# UnblockNeteaseMusic
git clone --depth 1 -b master  https://github.com/UnblockNeteaseMusic/luci-app-unblockneteasemusic.git package/unblockneteasemusic

# OpenClash
git clone --depth 1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash

# Tailscale LuCI
git clone https://github.com/Tokisaki-Galaxy/luci-app-tailscale-community.git package/otherapp/luci-app-tailscale-community

# Disable Rust CI LLVM download (expired CI artifacts return 404)
find feeds/ -path "*/lang/rust/Makefile" -exec sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/g' {} +
