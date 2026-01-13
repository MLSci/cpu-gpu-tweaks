#!/system/bin/sh

# Delay to handle timing issues during boot
sleep 10

# CPU Frequency and Governor Tweaks
echo 300000 > /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq
echo 806400 > /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq
echo 710400 > /sys/devices/system/cpu/cpu4/cpufreq/scaling_min_freq
echo 1209600 > /sys/devices/system/cpu/cpu4/cpufreq/scaling_max_freq
echo 844800 > /sys/devices/system/cpu/cpu7/cpufreq/scaling_min_freq
echo 1670400 > /sys/devices/system/cpu/cpu7/cpufreq/scaling_max_freq

# Governor Configuration
echo powersave > /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor
echo schedutil > /sys/devices/system/cpu/cpu4/cpufreq/scaling_governor
echo schedutil > /sys/devices/system/cpu/cpu7/cpufreq/scaling_governor

# GPU Frequency Tweaks (with Loop for Permanent Enforcement)
while true; do
    echo 315000000 > /sys/class/kgsl/kgsl-3d0/devfreq/min_freq
    echo 443000000 > /sys/class/kgsl/kgsl-3d0/devfreq/max_freq
    sleep 30
done