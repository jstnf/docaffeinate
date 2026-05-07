# docaffeinate

A minimal macOS Dock app that runs `caffeinate -d` while it is open.

Launch it to prevent your display from sleeping. Quit it to stop.

## Build

```bash
./build-app.sh
```

Produces `./docaffeinate.app`.

## Install

1. Drag `docaffeinate.app` to `/Applications`.
2. Launch it once from `/Applications` (right-click -> Open the first time, to bypass Gatekeeper since the app is unsigned).
3. Drag the running Dock icon down to the persistent area of the Dock, or right-click Options -> Keep in Dock.

## Usage

As long as the app is open, your mac will ignore its sleep settings and keep the display on. Quit the app by context switching and CMD+Q.

On launch the app spawns `caffeinate -w <own-pid> -d`. The `-w` flag tells `caffeinate` to watch the app's PID and exit when it disappears. Normal quit, crash, and `kill -9` all stop the sleep lock.

## Requirements

- macOS 13+
- Swift toolchain (Xcode command-line tools)
