# MiMaxAi 3.0.3 — Decompile workspace

This repository is prepared to decode the supplied MiMaxAi 3.0.3 APK with Apktool.

## Input required
Place the original APK at the repository root as `app.apk`, then push it to GitHub.

## Run
Open **Actions → Decompile MiMaxAi 3.0.3 → Run workflow** (or push a commit containing `app.apk`).

The workflow produces a ZIP artifact named `MiMaxAi-3.0.3-decoded` containing the decoded resources and smali output.

## Notes
- This is a resource/smali decode, not a recovery of the original Android Studio source project.
- Do not commit API keys, tokens, or other secrets.
