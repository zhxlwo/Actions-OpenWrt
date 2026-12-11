#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add a feed source
#echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default
#echo 'src-git small8 https://github.com/kenzok8/small-package' >>feeds.conf.default
# zhxlwo add

# 彻底删除源码自带的 helloworld 行（避免重名）
sed -i '/helloworld/d' feeds.conf.default
#echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default
echo 'src-git small8 https://github.com/kenzok8/small-package' >>feeds.conf.default
# 强制清理旧的 Node.js 和 frp 构建缓存，确保使用新配置的 Node.js 版本
rm -rf /workdir/openwrt/build_dir/target-aarch64_generic_musl/node-*
rm -rf /workdir/openwrt/build_dir/target-aarch64_generic_musl/frp-*
rm -rf /workdir/openwrt/staging_dir/target-aarch64_generic_musl/stamp/.node_*
rm -rf /workdir/openwrt/staging_dir/target-aarch64_generic_musl/stamp/.frp_*
