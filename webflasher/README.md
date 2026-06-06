# Satellite1 "Hey Kate" web flasher

A browser-based USB flasher for the Hearth custom Satellite1 firmware, built on
[ESP Web Tools](https://esphome.github.io/esp-web-tools/) — the same Web Serial
flasher ESPHome and FutureProofHomes use. It flashes a USB-connected Satellite1
(ESP32-S3) directly from Chrome/Edge; nothing is uploaded to a server.

## Use it locally (recommended for a USB-connected device)

```
./webflasher/serve.sh          # serves http://localhost:8765 and opens Chrome
```

1. Connect the Satellite1 Core board to the Mac with a **USB-C data cable**.
2. In the page, click **Install**, pick the serial port, and confirm.
3. ~1–2 min to erase + flash. Provision Wi-Fi over serial (Improv) when offered.

Web Serial works in **Chrome / Edge / Opera** on desktop — not Safari/Firefox.
`http://localhost` is a secure context, so no HTTPS is needed locally.

### Bootloader fallback
If no port appears or flashing stalls: hold **BOOT**, tap **RESET**, release
BOOT to force ESP32-S3 download mode, then retry and select the port.

## Host it like FutureProofHomes (optional, HTTPS)

GitHub Pages serves HTTPS, so the flasher works from any Chrome without a local
server. Push this fork and enable Pages (Settings → Pages → deploy from branch,
`/webflasher` won't work as a Pages root directly — either move these files to
`/docs` or publish a `gh-pages` branch whose root is this folder). The page,
`manifest.json`, and `firmware/*.factory.bin` are all static.

## What's here
- `index.html` — the branded flasher page + `<esp-web-install-button>`
- `manifest.json` — ESP Web Tools manifest (ESP32-S3, factory image at offset 0)
- `firmware/satellite1-hey-kate.factory.bin` — the compiled image (added after build)
- `serve.sh` — local static server that opens Chrome

> Reminder: a flash resets the device's HA wake-word selection to `no_wake_word`
> — re-select **"Hey Kate"** in Home Assistant afterward.
