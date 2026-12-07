# Mi_Max Ai — FreeLLMAPI on-device setup (Termux)

This setup runs the FreeLLMAPI server on the **same Android phone**. No PC, remote server, root access, or bootloader unlock is required.

## Important device notes

- Upstream labels its Android/Termux path experimental.
- Upstream requires Android 7+, Termux, Node.js 22.13+, and about 1 GiB free storage.
- The upstream package currently declares Node.js `>=20.18.0 <25.0.0`. If your Termux has Node 26, the installer allows npm's engine warning but does not claim Node 26 is tested.
- ARM32 (armeabi-v7a) is not explicitly confirmed by the upstream Android guide. Installation may fail if a dependency lacks a compatible ARM32 build.
- Keep at least 1 GiB free before installing. Android Go may also suspend Termux in the background.

## Install

Run in Termux:

```bash
pkg update
pkg install -y git
# If Node.js is not installed, install the Termux LTS package:
# pkg install -y nodejs-lts
```

Check:

```bash
node --version
node -e "require('node:sqlite'); console.log('SQLite OK')"
```

Then run the installer from this repository:

```bash
bash termux/install-freellmapi.sh
```

The dashboard is at `http://127.0.0.1:5173` and the OpenAI-compatible API is at `http://127.0.0.1:3001/v1`.

## Set up the local router

1. Open the dashboard on the same phone.
2. Add your own provider API keys in the Keys page.
3. Enable the providers/models you want and choose the router's fallback chain.
4. Copy the unified `freellmapi-` key from the dashboard.
5. Keep Termux running while Mi_Max Ai is using the local API.

Do not publish provider keys or the unified key in GitHub, screenshots, or chat messages.

## Keep it awake

If Termux:API is installed from the same source as Termux:

```bash
pkg install -y termux-api
termux-wake-lock
```

Release the lock when finished:

```bash
termux-wake-unlock
```

Also set Termux battery usage to Unrestricted in Android settings if the OS keeps stopping it.

## Current integration status

This directory provides the **on-phone FreeLLMAPI server bootstrap**. It does not by itself modify the APK's OpenRouter endpoint or add the in-app enable switch. The Android app-side routing patch and APK build must be completed and tested separately before claiming one-tap integration.
