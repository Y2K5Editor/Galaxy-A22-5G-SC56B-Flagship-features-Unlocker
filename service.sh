#!/system/bin/sh
# Enable the Processing speed (performance mode) entry.
# Only write the settings values when unset, so the user's
# choice in Settings (Optimized / High / Maximum) is kept.
while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 2; done
[ -z "$(settings get system enhanced_processing | grep -v null)" ] && settings put system enhanced_processing 1
[ -z "$(settings get system sem_enhanced_cpu_responsiveness | grep -v null)" ] && settings put system sem_enhanced_cpu_responsiveness 1
