# device/huawei/mha/BoardConfig.mk

DEVICE_PATH := device/huawei/mha

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a73

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

# === 内核配置（使用你的完整内核源码） ===
# TARGET_KERNEL_SOURCE := kernel/huawei/mha          # 稍后需要建立软链接指向你的实际源码路径
# TARGET_KERNEL_CONFIG := merge_hi3660_defconfig     # 你实际使用的defconfig
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image
TARGET_KERNEL_HEADER_ARCH := arm64
TARGET_KERNEL_CROSS_COMPILE := aarch64-linux-android-   # 使用你当前编译内核的GCC前缀
# 如果你用的是linaro，可能是 aarch64-linux-gnu-，请按实际情况修改

# 你的内核已经包含完整dtb，必须关闭独立dtb
BOARD_KERNEL_SEPARATED_DT := false

# 从你的 /proc/cmdline 中提取的关键参数
BOARD_KERNEL_CMDLINE := loglevel=4 initcall_debug=n page_tracker=on slub_min_objects=16 unmovable_isolate1=2:192M,3:224M,4:256M printktimer=0xfff0a000,0x534,0x538 androidboot.selinux=enforcing buildvariant=user androidboot.swtype=normal fastboot_version=Chipset-CHICAGO9.0.1.6(04ZN)_FASTBOOT setup_logctl=0 fastbootdmd=0 enter_recovery=0 androidboot.mode=normal pmu_nv_addr=0x20b20014 low_volt_flag=0 usb_macbt=normal boardid=0x00001585 androidboot.dtbo_idx=0 normal_reset_type=COLDBOOT TP_COLOR=0 COLOR_TMP=0 LCD_DENSITY=0 DDIC_INFO= ddr_die=2048M@0M ddr_die=2048M@2048M productid=0x3a001402 efuse_status=0 androidboot.serialno=57X0217622003923 himntn=01111111111110100010110000000000000000101000 boot_slice=0x00037e34 reboot_reason=COLDBOOT exception_subtype=no last_bootup_keypoint=32 recovery_update=0 bootlock=unlocked hw_bfm_enable=1 hw_bfr_enable=1 ddr_density=2 swiotlb=2 androidboot.odm.conn.chiptype=bcm43xx androidboot.odm.conn.schiptype=bcm43455 mdmreglogbase=0x00000000 mdmreglogsize=0x00000000 modem_socp_enable=0 androidboot.hardware=hi3660 androidboot.veritymode=enforcing tpcolor=gold androidboot.verifiedbootstate=orange ufs_product_name=KLUCG4J1EB-B0B1 format_data=1 cpu_buck_reg=0x;; LCD_ID=0 androidboot.vendor.ddrsize=4 oba_version=20190329230221_OBA_VERSION kce_status=1 skip_initramfs root=PARTUUID=f9f21f36-a8d4-5f0e-9746-594869aec34e androidboot.vercnt1=2 bl1_time=2153 bl2_time=7031 logo_time=3609 dsm_notify=1 backcolor=champagne vendorcountry=cmcc/cn devmodel=MHA-TL00 androidboot.product.hardware.sku=MHA-TL00 userlock=unlocked androidboot.oemmode=user product_phase=pre_delivery init=/init eng_system=PARTUUID=f9f21f23-a8d4-5f0e-9746-594869aec34e eng_vendor=PARTUUID=f9f21f2a-a8d4-5f0e-9746-594869aec34e console=ttyS0

BOARD_KERNEL_BASE        := 0x00000000
BOARD_KERNEL_PAGESIZE    := 2048
BOARD_RAMDISK_OFFSET     := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_MKBOOTIMG_ARGS     := --ramdisk_offset 0x01000000 --tags_offset 0x00000100

# 你的分区是recovery_ramdisk，不是传统的recovery
BOARD_BOOT_HEADER_VERSION := 1
BOARD_INCLUDE_RECOVERY_DTBO := false

# === 分区信息（大小从/proc/partitions换算，单位：字节） ===
# system    = 3637248 * 1024 = 3724541952  ≈ 3551 MiB
# vendor    = 802816  * 1024 = 822083584   ≈ 784 MiB
# cache     = 131072  * 1024 = 134217728   ≈ 128 MiB
# userdata  = 56385536 * 1024 = 57738870784 ≈ 55050 MiB
# recovery_ramdisk = 32768 * 1024 = 33554432 ≈ 32 MiB

BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3724541952
BOARD_VENDORIMAGE_PARTITION_SIZE := 822083584
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
BOARD_USERDATAIMAGE_PARTITION_SIZE := 57738870784
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 33554432

# === 文件系统类型 ===
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4

# === 加密与安全（你的/data已解密） ===
TW_INCLUDE_CRYPTO := false   # 既然已解密，直接关闭加密支持，避免不必要的麻烦
BOARD_SUPPRESS_SECURE_ERASE := true

# === OrangeFox 特有配置 ===
OF_USE_MAGISKBOOT := true
OF_USE_MAGISKBOOT_FOR_ALL_PATCHES := true
OF_DONT_PATCH_ENCRYPTED_DEVICE := true
OF_NO_TREBLE_COMPATIBILITY_CHECK := true
OF_STATUS_INDICATOR_LEFT := 105
OF_STATUS_INDICATOR_RIGHT := 35
OF_CLOCK_POS := 1
OF_ALLOW_DISABLE_NAVIGATION_SWIPE := true
OF_QUICK_BACKUP_LIST := "/boot;/data;/system;/vendor;"
OF_USE_TWRP_SAR_DETECT := true

# === 屏幕分辨率（Mate 9是1080x1920） ===
TW_THEME := portrait_hdpi

# === 调试与日志 ===
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 162
