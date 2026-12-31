# Homebrew Tap for ipcamera.tools CLI tools

Homebrew tap for command-line tools from [ipcamera.tools](https://ipcamera.tools).

## Installation

Homebrew 6 and newer require third-party taps to be trusted explicitly before
their formulae can be loaded:

```sh
brew tap avgx/ipcameratools
brew trust avgx/ipcameratools
brew install onvif-probe
```

`onvif-probe` depends on `mmprobe` and installs it automatically. To install
both explicitly (after tapping and trusting the tap):

```sh
brew install onvif-probe mmprobe
```

Both formulae install prebuilt macOS universal binaries (`arm64` and `x86_64`);
Xcode or a Swift toolchain is not required. Archives and checksums are attached
to the releases of this repository.

## Tools

### onvif-probe

Discover and inspect ONVIF cameras: WS-Discovery, IPv4 range scans, device and
media diagnostics, event/recording reads, inspection checks, and evidence
collection.

```sh
onvif-probe --help
onvif-probe --wsd-unicast 192.168.1.65
onvif-probe --url http://192.168.1.65/onvif/device_service
onvif-probe --scan 192.168.1.0/24
onvif-probe check --url http://192.168.1.65/onvif/device_service
```

Stream capture uses `mmprobe`:

```sh
onvif-probe --collect capture.zip --collect-frames 10 \
  --url http://192.168.1.65/onvif/device_service
```

### mmprobe

Probe RTSP and HTTP fMP4 streams, report stream/codec details, and capture
diagnostics.

```sh
mmprobe --help
mmprobe rtsp://camera.example/stream1 --duration 10
```

## Updating and removal

```sh
brew update && brew upgrade onvif-probe mmprobe
brew uninstall onvif-probe mmprobe
brew untap avgx/ipcameratools
```
