# HyperFrames TV ads

Looping 16-second, 1920×1080 ads for in-store TV screens, built with [HyperFrames](https://hyperframes.heygen.com): the client's video plus a featured-product column and a product bar, all filled in from data.

- **`template/`**: the master template. Copy it for each new client. Its README explains the workflow (in Portuguese).
- **`demo/`**: a ready-to-run example (the fictional brand FRESHWAY), with a one-command way to tailor it live.

## Run the demo

Needs Node 22+ and FFmpeg.

```powershell
cd demo
npx -y hyperframes@0.10.21 preview --background   # opens the live Studio
```

1. Edit `ad.json`: brand, titles, accent colour, products and prices.
2. Run `.\tailor.ps1` and the Studio preview updates.
3. Run `.\tailor.ps1 -Render` to render `renders/tv-<name>.mp4`.

`tailor.ps1` writes `regions.json` (used by the batch render) and the variable defaults in `index.html` (used by the Studio preview).

## Render many versions

Put one row per region or store in `regions.json`, then:

```powershell
npx -y hyperframes@0.10.21 render --batch regions.json --output "renders/tv-{name}.mp4" --strict-variables
```
