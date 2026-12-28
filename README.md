<div align="center">

# Graphics Enhancement Driver & FPSGo

**MediaTek Hardware-Level Graphics & Frame Pacing Tuning Module**

<p>
  <img src="https://img.shields.io/badge/Platform-MediaTek%20%2F%20Mali-FF6F00?style=for-the-badge&logo=android&logoColor=white" alt="Platform" />
  <img src="https://img.shields.io/badge/Android-12%2B-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android 12+" />
  <img src="https://img.shields.io/badge/Kernel-4.14%2B-FCC624?style=for-the-badge&logo=linux&logoColor=black" alt="Kernel 4.14+" />
  <img src="https://img.shields.io/badge/Magisk-26%2B-00AF9C?style=for-the-badge&logo=magisk&logoColor=white" alt="Magisk 26+" />
</p>

<p>
  <a href="https://github.com/sanndyrmdhn/Graphics-Enhancement-Driver/releases">
    <img src="https://img.shields.io/github/v/release/sanndyrmdhn/Graphics-Enhancement-Driver?style=flat-square&label=Latest%20Release&color=blue" alt="Latest Release" />
  </a>
  <a href="https://github.com/sanndyrmdhn/Graphics-Enhancement-Driver/releases">
    <img src="https://img.shields.io/github/downloads/sanndyrmdhn/Graphics-Enhancement-Driver/total?style=flat-square&label=Downloads&color=success" alt="Downloads" />
  </a>
  <img src="https://img.shields.io/github/last-commit/sanndyrmdhn/Graphics-Enhancement-Driver?style=flat-square&label=Last%20Update&color=informational" alt="Last Commit" />
  <img src="https://img.shields.io/github/stars/sanndyrmdhn/Graphics-Enhancement-Driver?style=flat-square&color=yellow" alt="Stars" />
</p>

</div>

---

### What You Get After Installing

Instead of manual tweaking, this module runs automatically after boot via `service.sh` to unlock sustained gaming performance on MediaTek devices:

| Benefit | What It Actually Does |
| :--- | :--- |
| **More Aggressive GPU & Game Boost** | Enables `gx_frc_mode`, `gx_boost_on`, `gx_game_mode`, `ged_smart_boost`, and pushes `gpu_boost_level` to `101` so the GPU responds faster under heavy 3D loads. |
| **Smoother Frame Pacing (FPSGo)** | Boosts top-app tasks (`boost_ta`), disables low-FPS adoption (`adopt_low_fps = 0`), and tunes `llf_task_policy` so games stay closer to target FPS with fewer sudden drops. |
| **Less Thermal & Battery Throttling** | Disables MediaTek PPM thermal/power/DLPT throttling policies and turns off GPUFREQ upper limits for `THERMAL`, `BATT_OC`, `BATT_LOW`, `BATT_PERCENT`, and `PBM`—applied 2 minutes after boot (`sleep 120`) for boot stability. |
| **Better Memory Reclaim Under Load** | Tunes RTMM (`auto_reclaim_max`, `global_reclaim_max`, `default_reclaim_swappiness`) and enables swap VMA readahead so background memory clears more smoothly during gaming. |

---

### Check Driver Availability

Verify whether your device supports these interfaces using **Termux** or a **Terminal Emulator** *(tested on Redmi 10 5G, HyperOS Android 14)*:

<details>
<summary><b>1. GED Parameters</b> — <code>/sys/module/ged/parameters/</code></summary>

```bash
su
ls /sys/module/ged/parameters/
