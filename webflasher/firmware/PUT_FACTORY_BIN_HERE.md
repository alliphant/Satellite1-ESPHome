# Firmware image goes here

The web flasher loads `satellite1-hey-kate.factory.bin` from this folder.

It's produced by compiling the fork:

```
esphome compile config/satellite1.yaml
# copy the merged factory image:
cp .esphome/build/<device>/.pioenvs/<device>/firmware.factory.bin \
   webflasher/firmware/satellite1-hey-kate.factory.bin
```

The **factory** image (not `firmware.ota.bin`) is the full merged binary
flashed at offset 0x0 over USB — bootloader + partition table + ota_data + app.
This is the right image for a first/clean install via Web Serial.
