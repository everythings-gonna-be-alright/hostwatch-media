# hostwatch-media

The originals behind Hostwatch's pictures and films: full-size captures, the films and the scripts that shoot them.
The website serves only small copies, in `docs/images` of the Hostwatch repository. Local only, never pushed.

| Folder | What it is |
|---|---|
| `films/` | The square demo films (40 s, 60 s, alternative cut), made by `hostwatch-tools/demo-video` |
| `screenshots/blog/<post>/` | Full-size window captures for a blog post, and its 1200 × 630 link preview |
| `screenshots/site-unused/` | Website images no page uses any more |
| `tools/screenshots/` | `shoot.sh` and its helpers, for the website's screenshots |

## A new picture for the site

1. Shoot it from the demo build (made-up data only): `DEMO=1 ./scripts/build-app.sh` in the Hostwatch checkout.
2. Keep the full-size `.png` here.
3. Put the served copy in `docs/images`: `sips -Z 1800`, then `cwebp -q 82 -metadata icc` (keeps Display P3).

## The Agentic UI post (0.30.0)

`open -n "<checkout>/dist/Hostwatch Demo.app" --env … --args --demo <scratch folder> <scene>`, then
`screencapture -x -l<window id>` (`swift hostwatch-tools/demo-video/winid.swift "Hostwatch Demo"`).

| Shot | Scene | Settings |
|---|---|---|
| `ask.png` | `assistant` | `HOSTWATCH_DEMO_PAGE=ask HOSTWATCH_DEMO_SCROLL=168` (the map whole, nothing cut above it) |
| `voice.png` | `voice` | none, cropped to the Ask field |
| `agent-trace.png` | `agents` | `HOSTWATCH_DEMO_PAGE=trace` |
| `agent-timeline.png` | `agents` | `HOSTWATCH_DEMO_PAGE=timeline` |
| `og.png` | | `og.html` beside `ask.png`, headless Chrome at 1200 × 630 |

- Wait about 11 s after launch. Earlier the window may be inactive, and an inactive window can leave the list blank.
- The scroll setting brings the demo to the front itself: macOS may refuse a script that does it.
