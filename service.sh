#!/system/bin/sh
# Target: MediaTek devices, Android 12+ (SDK >= 31)
SDK=$(getprop ro.build.version.sdk)
[ -n "$SDK" ] && [ "$SDK" -ge 31 ] 2>/dev/null || exit 0

while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 3
done

# Exit cleanly on non-MediaTek devices without GED/FPSGo/PPM
if [ ! -d /sys/module/ged ] && [ ! -d /sys/kernel/fpsgo ] && [ ! -d /proc/ppm ]; then
    exit 0
fi

# Helper: write only if node exists and is writable
w() {
    [ -w "$2" ] && echo "$1" > "$2" 2>/dev/null
}

# Graphics Enhancement Driver (GED)
w 1 /sys/module/ged/parameters/enable_gpu_boost
w 1 /sys/module/ged/parameters/gx_frc_mode
w 1 /sys/module/ged/parameters/gx_boost_on
w 1 /sys/module/ged/parameters/gx_game_mode
w 1 /sys/module/ged/parameters/cpu_boost_policy
w 1 /sys/module/ged/parameters/boost_extra
w 1 /sys/module/ged/parameters/ged_smart_boost
w 1 /sys/module/ged/parameters/ged_boost_enable
w 0 /sys/module/ged/parameters/is_GED_KPI_enabled
w 100 /sys/kernel/ged/hal/gpu_boost_level

# FPSGo
w 1 /sys/kernel/fpsgo/fbt/boost_ta
w 0 /sys/kernel/fpsgo/fstb/adopt_low_fps
w 2 /sys/kernel/fpsgo/fbt/llf_task_policy

# RTMM & Swap
w 800 /sys/kernel/mm/rtmm/reclaim/auto_reclaim_max
w 2048 /sys/kernel/mm/rtmm/reclaim/global_reclaim_max
w 80 /sys/kernel/mm/rtmm/reclaim/default_reclaim_swappiness
w true /sys/kernel/mm/swap/vma_ra_enabled

# Wait 2 minutes so boot services settle before overriding PPM/GPUFREQ
sleep 120

# MTK PPM
for p in 0 1 3 4 5 6 8; do
    w "$p 0" /proc/ppm/policy_status
done
w "2 1" /proc/ppm/policy_status

# GPUFREQ Limit Table (disable thermal/power limits)
for idx in 3 4 5 6 7; do
    w "$idx 0 1" /proc/gpufreq/gpufreq_limit_table
done
