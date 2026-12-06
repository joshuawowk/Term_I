#!/usr/bin/env bash
# Build-only CI helper. Run from platforms/tab5 inside an ESP-IDF environment.
set -euo pipefail

python -m pip install "idf-component-manager==2.4.2"
# Fetches managed components; the configure it triggers FATALs on the missing
# C6 image (created below), so tolerate that failure here.
idf.py update-dependencies || true

# The app embeds the C6 radio image and FATALs at configure time if it is
# missing; a compile-only build just needs a placeholder file.
d=managed_components/espressif__esp_hosted/examples/slave/build
mkdir -p "$d"
head -c 65536 /dev/zero > "$d/network_adapter.bin"

idf.py -DSPECTRA5_RADIO_CAPTEST=0 -DSPECTRA5_C6_OTA=0 build
