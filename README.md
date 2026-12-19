# lineage_topaz_builds

Unofficial LineageOS builds for Redmi Note 12 4G (topaz/tapas).

Builds are under [Releases](../../releases). They are **unofficial and untested**: back up your data and keep a way to restore stock firmware before flashing.

## Contents

| Path | What it is |
|------|------------|
| `local_manifests/topaz.xml` | Local manifest used for the builds (snapshot of [Sype0/crdroid_android `topaz-17.0`](https://github.com/Sype0/crdroid_android/blob/topaz-17.0/local_manifests.xml)) |
| `scripts/build.sh` | Init, sync, apply fixes and build (`breakfast topaz userdebug`, `m bacon`) |
| `scripts/apply-fixes.sh` | The 3 local fixes needed on top of the manifest (explained inside) |

## Build it yourself

```bash
git clone https://github.com/Sype0/lineage_topaz_builds
bash lineage_topaz_builds/scripts/build.sh ~/lineage
```

The source is fetched with `--depth=1` (about 135 GB during the build). The 2026-12-18 build took about 4.5 hours on a Ryzen 7 3700X with HDDs.

## Build details

- Base: LineageOS `lineage-24.0` (Android 17), vanilla (no GApps)
- Variant: `userdebug`, signed with test-keys
