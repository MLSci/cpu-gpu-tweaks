# Device CPU/GPU Frequency and Governor Settings Script

## Description
This repository contains a shell script to configure custom CPU and GPU frequency settings and governors for the OnePlus 9 Pro smartphone (Snapdragon 888). The script is designed to maximize battery efficiency without compromising stability. It uses **Magisk** modules to persist these settings across reboots.

## Features
- **CPU Settings:**
  - Limits max and min frequencies for LITTLE, BIG, and PRIME clusters.
  - Sets appropriate governors for each cluster to optimize power/performance.

- **GPU Settings:**
  - Limits min and max GPU frequencies for better thermal and battery performance.
  - Includes a loop to enforce settings if overridden by default kernel processes.

## Script Overview
- **LITTLE (cpu0–cpu3):** Governor: `powersave`, Min: 300 MHz, Max: 806 MHz.
- **BIG (cpu4–cpu6):** Governor: `schedutil`, Min: 710 MHz, Max: 1209 MHz.
- **PRIME (cpu7):** Governor: `schedutil`, Min: 844 MHz, Max: 1670 MHz.
- **GPU:** Min: 315 MHz, Max: 443 MHz.

## How to Use
1. Copy the `service.sh` script to `/data/adb/modules/<your_module>/service.sh`.
2. Set proper permissions:
   ```sh
   chmod 755 /data/adb/modules/<your_module>/service.sh
   ```
3. Reboot your device.

## Notes
- Works on rooted devices with Magisk installed.
- Tested on OnePlus 9 Pro running Snapdragon 888.