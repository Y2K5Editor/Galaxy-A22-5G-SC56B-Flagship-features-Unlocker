#!/system/bin/sh
MODDIR=${0%/*}
SRC=/system/etc/floating_feature.xml
DST=$MODDIR/floating_feature.xml

[ -f "$SRC" ] || exit 0
cp -f "$SRC" "$DST"

set_tag() {
  TAG=$1
  VAL=$2
  if grep -q "<$TAG>" "$DST"; then
    sed -i "s|<$TAG>[^<]*</$TAG>|<$TAG>$VAL</$TAG>|" "$DST"
  else
    sed -i "s|</SecFloatingFeatureSet>|    <$TAG>$VAL</$TAG>\n</SecFloatingFeatureSet>|" "$DST"
  fi
}

set_tag SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_SCREEN_CAPTURE_ADVANCED_EDIT_VI TRUE
set_tag SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_SCREEN_RECORDER TRUE
set_tag SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_SCREEN_RECORDER_ITEM -pip

set_tag SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_DEFAULT_GAMELAUNCHER_ENABLE TRUE
set_tag SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DEFAULT_ON_DOLBY_IN_GAME TRUE
set_tag SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DOLBY_GAME_PROFILE TRUE
set_tag SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS TRUE

set_tag SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ANIMATION_TYPE HighEnd

chmod 644 "$DST"
chcon u:object_r:system_file:s0 "$DST" 2>/dev/null
mount --bind "$DST" "$SRC"
