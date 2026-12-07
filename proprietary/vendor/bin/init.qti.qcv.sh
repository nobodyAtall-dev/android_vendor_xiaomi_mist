#! /vendor/bin/sh
#=============================================================================
# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
# All rights reserved.
# Confidential and Proprietary - Qualcomm Technologies, Inc.
#=============================================================================

read -r soc_id < /sys/devices/soc0/soc_id
read -r chip_id < /sys/devices/soc0/chip_id

# Store soc_id in ro.vendor.qti.soc_id
/vendor/bin/setprop ro.vendor.qti.soc_id $soc_id

# For chipsets in QCV family, convert soc_id to soc_name
# and store it in ro.vendor.qti.soc_name.
if [ "$soc_id" -eq 618 ] || [ "$soc_id" -eq 639 ] || [ "$soc_id" -eq 705 ] ||
   [ "$soc_id" -eq 706 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name sun
    # Store chip_id in ro.vendor.qti.soc_model
    /vendor/bin/setprop ro.vendor.qti.soc_model $chip_id
    /vendor/bin/setprop ro.vendor.media_performance_class 35
elif [ "$soc_id" -eq 655 ] || [ "$soc_id" -eq 681 ] || [ "$soc_id" -eq 694 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name tuna
    /vendor/bin/setprop ro.vendor.qti.soc_model $chip_id
    /vendor/bin/setprop ro.vendor.media_performance_class 35
elif [ "$soc_id" -eq 659 ] || [ "$soc_id" -eq 686 ] || [ "$soc_id" -eq 720 ] ||
     [ "$soc_id" -eq 721 ] || [ "$soc_id" -eq 731 ] || [ "$soc_id" -eq 732 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name kera
    /vendor/bin/setprop ro.vendor.qti.soc_model $chip_id
elif [ "$soc_id" -eq 507 ] || [ "$soc_id" -eq 565 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name blair
elif [ "$soc_id" -eq 578 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name blair
elif [ "$soc_id" -eq 454 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name holi
elif [ "$soc_id" -eq 472 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name holi
elif [ "$soc_id" -eq 557 ] || [ "$soc_id" -eq 577 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name pineapple
    # Store chip_id in ro.vendor.qti.soc_model
    /vendor/bin/setprop ro.vendor.qti.soc_model $chip_id
    /vendor/bin/setprop ro.vendor.media_performance_class 34
elif [ "$soc_id" -eq 537 ] || [ "$soc_id" -eq 583 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name parrot
    /vendor/bin/setprop ro.vendor.qti.soc_model SM6450
elif [ "$soc_id" -eq 663 ] || [ "$soc_id" -eq 713 ] || [ "$soc_id" -eq 714 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name parrot
    /vendor/bin/setprop ro.vendor.qti.soc_model SM6475
elif [ "$soc_id" -eq 631 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name parrot
    /vendor/bin/setprop ro.vendor.qti.soc_model SM6450Q
elif [ "$soc_id" -eq 715 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name parrot
    /vendor/bin/setprop ro.vendor.qti.soc_model SM6435
elif [ "$soc_id" -eq 613 ] || [ "$soc_id" -eq 638 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name parrot
    /vendor/bin/setprop ro.vendor.qti.soc_model SM7435
elif [ "$soc_id" -eq 633 ] || [ "$soc_id" -eq 634 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name parrot
    /vendor/bin/setprop ro.vendor.qti.soc_model SG6150
elif [ "$soc_id" -eq 568 ] || [ "$soc_id" -eq 602 ] || [ "$soc_id" -eq 653 ] || [ "$soc_id" -eq 654 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name ravelin
    /vendor/bin/setprop ro.vendor.qti.soc_model SM4450
elif [ "$soc_id" -eq 581 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name ravelin
    /vendor/bin/setprop ro.vendor.qti.soc_model QCM4490
elif [ "$soc_id" -eq 582 ]; then
    /vendor/bin/setprop ro.vendor.qti.soc_name ravelin
    /vendor/bin/setprop ro.vendor.qti.soc_model QCS4490
fi
