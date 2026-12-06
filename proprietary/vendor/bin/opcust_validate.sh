#!/bin/bash

REGION=$(getprop ro.boot.hwc)
OPCUST_PATH="/dev/block/by-name/opcust"

case "$REGION" in
    Global)
        if [ -e "$OPCUST_PATH" ]; then
            echo "[PASS]"
            echo "region: ${REGION}"
            echo "opcust: exist"
            exit 0
        else
            echo "[FAIL]"
            echo "region: ${REGION}"
            echo "opcust: not exist"
            exit 1
        fi
        ;;
    CN|India)
        if [ -e "$OPCUST_PATH" ]; then
            echo "[FAIL]"
            echo "region: ${REGION}"
            echo "opcust: exist"
            exit 1
        else
            echo "[PASS]"
            echo "region: ${REGION}"
            echo "opcust: not exist"
            exit 0
        fi
        ;;
    *)
        echo "[WARN]"
	echo "region: ${REGION}"
        if [ -e "$OPCUST_PATH" ]; then
            echo "opcust: exists"
        else
            echo "opcust: not exist"
        fi
        exit 0
        ;;
esac
