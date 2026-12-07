#! /vendor/bin/sh
#=============================================================================
# Copyright (c) 2019-2022 Qualcomm Technologies, Inc.
# All Rights Reserved.
# Confidential and Proprietary - Qualcomm Technologies, Inc.
#=============================================================================

# Android modprobe reads modules.load, modules.dep, and modules.blocklist.
for dir in /vendor_dlkm/lib/modules /vendor/lib/modules; do
    if [ ! -s "$dir/modules.load" ]; then
        continue
    fi
    if ! /vendor/bin/modprobe -b -s --all="$dir/modules.load"; then
        # As on stock, allow individual module failures after the first load.
        if ! read -r first_module < "$dir/modules.load" || [ -z "$first_module" ] ||
            ! /vendor/bin/modprobe -b -s -d "$dir" "$first_module"; then
            echo "vendor.modprobe: unable to load first module from $dir/modules.load" >&2
            exit 1
        fi
        echo "vendor.modprobe: some modules failed to load from $dir/modules.load" >&2
    fi
    exec /vendor/bin/setprop vendor.all.modules.ready 1
done
echo "vendor.modprobe: no nonempty vendor_dlkm modules.load" >&2
exit 1
