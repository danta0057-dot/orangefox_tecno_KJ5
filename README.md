**DISCLAIMER: TKJ5Dev (https://github.com/TKJ5Dev), Re6ee-ken (https://github.com/Re6ee-ken) and DantaAI (https://github.com/danta0057-dot) are not responsible for any damage to your device, including bricking, loss of data or hardware failure, caused by your actions. Everything is done strictly at your own risk. Your warranty is now void. You are choosing to make these modifications, and if you point the finger at us for messing up your device, we will laugh at you.**

# OrangeFox R11.3 Unofficial Device Tree — Tecno Spark 20 (KJ5)

OrangeFox Recovery `fox_14.1` device tree for **Tecno Spark 20 (TECNO-KJ5, MediaTek MT6768, GKI 5.10.237-android12-9)**.

This tree targets **working `/data` decryption on LineageOS 23.2 (Android 16)** via the stock Trustonic Keymaster 4.1 / Gatekeeper 1.0 HALs, while preserving the tested touchscreen fix and leaving normal Android boot untouched.

## Maintainer / Ported by

**DantaAI** — https://github.com/danta0057-dot

## Credits & Source (GNU GPLv3)

- Original developers: **Re6ee-ken** (https://github.com/Re6ee-ken) and **TKJ5Dev** (https://github.com/TKJ5Dev)
- Source repository reference: **SKOCHE/twrp_TECNO-Spark_20** — https://github.com/SKOCHE/twrp_TECNO-Spark_20
- OrangeFox project: https://gitlab.com/OrangeFox
- License: **GNU General Public License v3.0**. The full, unmodified license text is in [`LICENSE`](LICENSE).

## What this tree contains

### Decryption (LineageOS 23.2 / Android 16 FBE)

- `TW_INCLUDE_CRYPTO`, `TW_INCLUDE_CRYPTO_FBE`, `TW_INCLUDE_FBE_METADATA_DECRYPT`, `TW_USE_FSCRYPT_POLICY=2` and `TW_FORCE_KEYMASTER_VER=true`.
- Security-patch overrides aligned with the target ROM:
  - `ro.keymaster.xxx.security_patch=2025-09-05`
  - `ro.build.version.security_patch=2026-05-01`
  - `ro.vendor.build.security_patch=2025-04-05`
- Original Trustonic `mcDriverDaemon`, `kmsetkey_ca.trustonic`, `mcRegistry/*.drbin|tlbin|tabin`, Keymaster 4.1 / Gatekeeper 1.0 / TEE 1.1 HIDL services, `.rc` files and verified `.so` libraries under `recovery/root/vendor/`.
- `init.recovery.mt6768.rc` mounts `/metadata`, `/mnt/vendor/persist` and `/mnt/vendor/nvcfg` in `on post-fs-data`, then starts services in dependency order:
  `mobicore` → `tee-1-1` → `vendor.keymaster-4-1.trustonic` → `vendor.gatekeeper-1-0`.

### Touchscreen

- Patched `adaptive-ts.ko` (`mtk_get_boot_mode()` returns `0`/Normal Boot via `mov w0,#0; ret` at offset `0xbc2c`) is installed directly at `recovery/root/lib/modules/adaptive-ts.ko`.
- It is loaded by the **stock `modules.load.recovery`** in its original order (lines 162–164): `adaptive-ts.ko` → `chipone_icnl99xx.ko` → `omnivision_td4160.ko`.
- The stock `lib/modules/modules.load` (normal Android boot) does **not** list `adaptive-ts.ko`, so the patched driver is never loaded by the system — normal boot is completely unaffected.
- No `insmod` from `/twres` in `on early-init` is used (that experiment previously caused reboot-before-GUI).

### Normal boot safety

- `first_stage_ramdisk/fstab.mt6768` is copied byte-for-byte from the stock `vendor_boot` and is never modified.
- `lib/modules/modules.load` (normal boot) remains stock and does not list `adaptive-ts.ko`, so the patched driver is never loaded by Android.
- Board flags keep `vendor_boot` separate from Android boot:
  `BOARD_BUILD_SYSTEM_ROOT_IMAGE=false`, `BOARD_USES_RECOVERY_AS_BOOT=false`, `BOARD_INCLUDE_RECOVERY_DTBO=true`, `BOARD_BOOT_HEADER_VERSION=4`.

## Repository layout

```
OrangeFox_DeviceTree_KJ5/
├── .github/workflows/build_fox.yml
├── device_tecno_KJ5/            <- copy this folder to $FOX_SRC/device/tecno/KJ5
│   ├── prebuilt/
│   │   └── dtb/kj5.dtb          <- extracted from stock vendor_boot (only DTB needed)
│   └── recovery/root/           <- auto-copied into the recovery ramdisk
├── LICENSE
└── README.md
```

## Building with GitHub Actions

1. Push this repository to GitHub.
2. Run **Actions → Build OrangeFox Recovery for Tecno Spark 20 (KJ5) → Run workflow**.
   - No kernel is needed for the default `vendorbootimage` target (`TARGET_NO_KERNEL := true`); only the stock DTB is used.
   - `kernel_url` / `secrets.KERNEL_URL` are optional and only relevant if you choose `bootimage` or `recoveryimage` as the build target.
3. The workflow will:
   - free 60+ GB of disk space,
   - sync OrangeFox 14.1 from `https://gitlab.com/OrangeFox/sync.git`,
   - copy `device_tecno_KJ5/` to `device/tecno/KJ5`,
   - create a placeholder `prebuilt/Image` (or download a real one if a URL is supplied),
   - run `lunch twrp_KJ5-ap2a-eng && mka vendorbootimage` (Android 14 trunk-stable combo),
   - upload `vendor_boot.img`, `boot.img`, `dtb.img` and the OrangeFox flashable `.zip` as both artifacts and a GitHub Release.

### Building locally

```bash
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 14.1 --path ~/OrangeFox/14.1
cp -a /path/to/OrangeFox_DeviceTree_KJ5/device_tecno_KJ5 ~/OrangeFox/14.1/device/tecno/KJ5
# no kernel Image needed for vendorbootimage (TARGET_NO_KERNEL := true)
cd ~/OrangeFox/14.1
export ALLOW_MISSING_DEPENDENCIES=true
. build/envsetup.sh
lunch twrp_KJ5-ap2a-eng   # Android 14 trunk-stable: <product>-<release>-<variant>
mka vendorbootimage
```

## Flashing

Requirements: unlocked bootloader and working fastboot.

```bash
fastboot devices
fastboot flash vendor_boot OrangeFox-KJ5.img
fastboot reboot recovery
```

Always back up your original `vendor_boot` before flashing. Do **not** flash these images to `boot`, `first_stage_ramdisk`, or any system partition.

---

## Отказ от ответственности

**Разработчики TKJ5Dev (https://github.com/TKJ5Dev), Re6ee-ken (https://github.com/Re6ee-ken) и DantaAI (https://github.com/danta0057-dot) не несут никакой ответственности за повреждение устройства: окирпичивание, потерю данных или отказ оборудования, вызванное вашими действиями. Всё делается исключительно на ваш страх и риск. Your warranty is now void. You are choosing to make these modifications, and if you point the finger at us for messing up your device, we will laugh at you.**
