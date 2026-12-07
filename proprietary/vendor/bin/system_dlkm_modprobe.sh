#! /vendor/bin/sh
#=============================================================================
# Copyright (c) 2022 Qualcomm Technologies, Inc.
# All Rights Reserved.
# Confidential and Proprietary - Qualcomm Technologies, Inc.
#=============================================================================

# Let Android modprobe read the module list and dependency files directly.
for dir in /system_dlkm/lib/modules /system_dlkm/lib/modules/*; do
    if [ -s "$dir/modules.load" ]; then
        exec /vendor/bin/modprobe -b -s --all="$dir/modules.load"
    fi
done
echo "gki.modprobe: no nonempty system_dlkm modules.load" >&2
exit 1
