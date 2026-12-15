# hostwatch-media

The originals behind Hostwatch's pictures and films: full-size captures, the films and the scripts that shoot them.
The website serves only small copies, in `docs/images` of the Hostwatch repository. Public on GitHub.

| Folder | What it is |
|---|---|
| `films/` | The square demo films (40 s, 60 s, alternative cut), made by `hostwatch-tools/demo-video` |
| `screenshots/blog/<post>/` | Full-size window captures for a blog post, and its 1200 × 630 link preview |
| `screenshots/site-unused/` | Website images no page uses any more |
| `readme/` | The Hostwatch README's hero, dark and light: `hero.html` and its pictures, drawn by `render.sh` |
| `tools/screenshots/` | `shoot.sh` and its helpers, for the website's screenshots |

## A new picture for the site

1. Shoot it from the demo build (made-up data only): `DEMO=1 ./scripts/build-app.sh` in the Hostwatch checkout.
2. Keep the full-size `.png` here.
3. Trim the window shadow (`tools/screenshots/trim.swift`): on the dark site it reads as an empty gap under the shot.
4. Put the served copy in `docs/images`: `sips -m "/System/Library/ColorSync/Profiles/sRGB Profile.icc" -Z 1800`
   (`--resampleWidth 1240` for a small window shown narrow), then `cwebp -near_lossless 60 -z 9`.
   Lossy WebP, even at quality 100, bands the dark glass gradients into blocks and tints them green.

## The Agentic UI post (0.30.0)

`open -n "<checkout>/dist/Hostwatch Demo.app" --env HOSTWATCH_DEMO_BACKDROP=1 --env … --args --demo <scratch folder> <scene>`, then
`screencapture -x -l<window id>` (`swift hostwatch-tools/demo-video/winid.swift "Hostwatch Demo"`).

| Shot | Scene | Settings |
|---|---|---|
| `ask.png` | `assistant` | `HOSTWATCH_DEMO_PAGE=ask HOSTWATCH_DEMO_SCROLL=168` (the map whole, nothing cut above it) |
| `voice.png` | `voice` | none, cropped to the Ask field |
| `agent-trace.png` | `agents` | `HOSTWATCH_DEMO_PAGE=trace` |
| `agent-timeline.png` | `agents` | `HOSTWATCH_DEMO_PAGE=timeline` |
| `composer-describe.png` | `composer` | `HOSTWATCH_DEMO_PAGE=describe` (Docker work from `DemoWork`, so the list has patterns to approve) |
| `composer-approve.png` | `composer` | `HOSTWATCH_DEMO_PAGE=approve` |
| `watch-closely.png` | `watch` | `HOSTWATCH_DEMO_SCROLL=562` (the What it does map, nothing cut above it) |
| `watch-verdict.png` | `watch` | `HOSTWATCH_DEMO_SCROLL=0` (the red verdict) |
| `og.png` | | `og.html` beside `ask.png`, headless Chrome at 1200 × 630 |

- `HOSTWATCH_DEMO_BACKDROP=1` puts black behind the windows: their glass shows what is behind, and a light desktop
  washes a shot grey.
- Wait about 11 s after launch. Earlier the window may be inactive, and an inactive window can leave the list blank.
- The scroll setting brings the demo to the front itself: macOS may refuse a script that does it.
