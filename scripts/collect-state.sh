#!/bin/bash
set -euo pipefail
out="${1:-$PWD/macos-state-$(date +%Y%m%d-%H%M%S).txt}"
{
  echo '=== macOS ==='; sw_vers
  echo; echo '=== Boot args ==='; nvram boot-args 2>/dev/null || true
  echo; echo '=== Power ==='; pmset -g
  echo; echo '=== Battery ==='; pmset -g batt
  echo; echo '=== Displays ==='; system_profiler SPDisplaysDataType
  echo; echo '=== Wi-Fi ==='; system_profiler SPAirPortDataType
  echo; echo '=== Bluetooth ==='; system_profiler SPBluetoothDataType
  echo; echo '=== Audio ==='; system_profiler SPAudioDataType
  echo; echo '=== USB ==='; system_profiler SPUSBDataType
  echo; echo '=== Loaded relevant extensions ==='; kmutil showloaded 2>/dev/null | grep -Ei 'WhateverXe|itlwm|IntelBluetooth|BlueTool|AppleALC|VoodooI2C|SMCBattery|S0ix' || true
} > "$out"
chmod 600 "$out"
echo "Saved private diagnostic report: $out"
echo 'Do not publish this report without reviewing it for serial numbers and identifiers.'
