#!/bin/bash

cp fix/220-fix-build-bug.patch                              feeds/packages/net/xtables-addons/patches
cp fix/221-disable-xtables-LUA-for-avoiding-build-bug.patch feeds/packages/net/xtables-addons/patches
cp fix/0002-fix-build-bug.patch                             feeds/packages/libs/libpfring/patches

mkdir -p feeds/packages/utils/gl-mifi-mcu/patches
cp fix/001-fix-build-bug.patch feeds/packages/utils/gl-mifi-mcu/patches

cp fix/10_system.js feeds/luci/modules/luci-mod-status/htdocs/luci-static/resources/view/status/include/10_system.js

