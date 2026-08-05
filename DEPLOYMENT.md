# Deploy FitDNA AI Coach to a Public Vercel URL

This repository is configured for Flutter Web deployment on Vercel. A public URL is created by Vercel after the project is imported and deployed from a connected Git provider or from an authenticated Vercel CLI session.

## Vercel project settings
- **Framework Preset:** Other
- **Root Directory:** `.`
- **Install Command:** `echo 'Flutter is installed during build'`
- **Build Command:** `cd mobile && bash scripts/vercel_build.sh`
- **Output Directory:** `mobile/build/web`

## Why direct URLs work
`vercel.json` rewrites every incoming route to `/index.html`, and the Flutter app also routes unknown initial browser paths back to the homepage. This prevents browser refreshes or pasted URLs from showing Vercel 404 pages.

## CLI deployment
```bash
npm install -g vercel
vercel login
vercel --prod
```

After `vercel --prod` succeeds, Vercel prints the public production URL in the terminal.
