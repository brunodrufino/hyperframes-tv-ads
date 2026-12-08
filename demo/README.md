# Template: TV T-bar (client video + products)

A 1920×1080, 16-second video for TV screens. It starts and ends full screen, so it loops without a visible cut.

1. **0–2.5 s:** the client's video fills the screen.
2. **2.5 s:** the video shrinks to 1440×810, opening the featured column on the right and the product bar along the bottom.
3. **3.3–13 s:** the first 3 products take turns in the featured column. Each change is a coloured wipe across the column, the product spins in, and the price counts up from zero. The bottom bar follows along and highlights the same product.
4. **13–16 s:** the bars leave and the video returns to full screen.

## Use it for a new client

1. Copy this whole folder, for example to `clients\<client>`.
2. **Video:** replace `assets/client-video.mp4` with the client's video, ideally landscape 16:9.
   - If it is shorter than 16 s, loop it with: `ffmpeg -stream_loop 3 -i video.mp4 -t 16 -an assets/client-video.mp4`
3. **Products:** put the product photos in `assets/` as PNGs with transparent backgrounds.
4. **Data:** edit `regions.json`, one row per region or version:
   - `name`: the output file name (`renders/tv-<name>.mp4`)
   - `brand`, `barTitle`, `featuredLabel`: text
   - `accent`: the region's colour
   - `products`: a list written as JSON text, with `name`, `price`, `old` (the old price, can be empty) and `img`. The first 3 are featured.
5. **Check:** run `npx hyperframes check`, and `npm run dev` to watch it live.
6. **Render every version:**
   ```
   npx hyperframes render --batch regions.json --output "renders/tv-{name}.mp4" --strict-variables
   ```

Needs Node 22+ and FFmpeg. Built with `hyperframes@0.10.21`.

## Common adjustments

All in `index.html`:

- **Size of the shrunk video:** `const S = 1440 / 1920`. If you change it, also adjust `#side` and `#bar` in the CSS.
- **Time of each featured product:** `const slots = [3.35, 6.6, 9.85]`.
- **Total length:** `data-duration="16"` on `#root` and on the clips.

## Live demo shortcut

This demo folder also has a faster way to tailor the ad:

1. Edit `ad.json` (plain JSON: brand, titles, accent colour, products and prices).
2. Run `.\tailor.ps1` and the Studio preview updates.
3. Run `.\tailor.ps1 -Render` to render `renders/tv-<name>.mp4` and open it.

`tailor.ps1` writes `regions.json` (used by the batch render) and the variable defaults in `index.html` (used by the Studio preview).
