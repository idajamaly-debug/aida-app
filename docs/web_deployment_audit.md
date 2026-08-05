# FitDNA AI Coach Web Deployment Audit

## Repository audit results
- Flutter Web source now lives under `mobile/` with `web/index.html`, `web/manifest.json`, `web/404.html`, and `web/icons/Icon.svg`.
- Vercel deployment is configured from the repository root through `vercel.json`.
- Direct URL access is handled by Vercel rewrites from `/(.*)` to `/index.html`; the bundled `404.html` is an additional static-hosting fallback.
- The homepage uses Flutter responsive layout breakpoints for desktop and mobile browser widths.
- `pubspec.yaml` avoids pinning `intl` directly so it cannot conflict with the version pinned by `flutter_localizations` on the current Flutter stable channel.
- `CardThemeData` is used for current Flutter stable compatibility.

## Vercel deployment settings
- **Framework Preset:** Other
- **Root Directory:** `.`
- **Build Command:** `cd mobile && bash scripts/vercel_build.sh`
- **Output Directory:** `mobile/build/web`
- **Install Command:** `echo 'Flutter is installed during build'`

## Public URL
A public URL is created by Vercel only after this repository is connected to a Vercel project and deployed. This container does not have Vercel credentials, so it cannot mint the final public URL itself.
