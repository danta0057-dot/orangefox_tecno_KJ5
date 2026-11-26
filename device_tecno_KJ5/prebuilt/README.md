# Prebuilt files

- `dtb/kj5.dtb` — extracted from `vendor_boot_stock.img` with `magiskboot unpack`
  (header version 4, cmdline `bootopt=64S3,32N2,64N2`). This is the **only**
  prebuilt binary required for `mka vendorbootimage`.

- No kernel `Image` is needed: `BoardConfig.mk` sets `TARGET_NO_KERNEL := true`.
  The GKI kernel (`5.10.237-android12-9`) lives in the separate `boot` partition,
  not in `vendor_boot`. The GitHub Actions workflow creates a 1-byte placeholder
  `Image` only as a defensive measure; the vendorbootimage target never reads it.
  A real GKI `Image` can be downloaded via `kernel_url` when building the
  optional `bootimage` / `recoveryimage` targets.

- `recovery/root/first_stage_ramdisk/fstab.mt6768` is copied byte-for-byte from
  the stock vendor_boot and is never modified, so normal Android boot is
  unaffected.
