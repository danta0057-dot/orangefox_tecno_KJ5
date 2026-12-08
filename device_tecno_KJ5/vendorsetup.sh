#	vendorsetup.sh for OrangeFox KJ5
#	Copyright (C) 2026 DantaAI
#	SPDX-License-Identifier: GPL-3.0-or-later

FDEVICE="KJ5"

fox_get_target_device() {
	local script_path
	script_path="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
	if echo "$script_path" | grep -q "$FDEVICE"; then
		FOX_BUILD_DEVICE="$FDEVICE"
	elif echo "$0" | grep -q "$FDEVICE"; then
		FOX_BUILD_DEVICE="$FDEVICE"
	fi
}

if [ -z "$FOX_BUILD_DEVICE" ]; then
	fox_get_target_device
fi

if [ "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	echo "Detected build device: $FOX_BUILD_DEVICE"

	export FOX_VARIANT="crypto"
	export FOX_BUILD_TYPE="Unofficial"
	export FOX_MAINTAINER_PATCH_VERSION=1
	export FOX_MAINTAINER_NAME="DantaAI"
	export FOX_NO_BLANK_DT2W=1
	export FOX_USE_BASH_SHELL=1
	export FOX_USE_NANO_EDITOR=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_LZ4_BINARY=1
	export FOX_USE_SED_BINARY=1
	export FOX_USE_GREP_BINARY=1
	export FOX_USE_XZ_UTILS=1
	export FOX_USE_ZSTD_BINARY=1
	export FOX_DELETE_AROMAFM=1
	# Keep Magisk.zip out of ramdisk so vendor_boot stays well within 64 MiB
	export FOX_MOVE_MAGISK_INSTALLER_TO_RAMDISK=0
	export FOX_ENABLE_APP_MANAGER=1
	export FOX_SETTINGS_ROOT_DIRECTORY="/mnt/vendor/persist/fox"
else
	echo "I: vendorsetup.sh skipped (device mismatch)."
fi
