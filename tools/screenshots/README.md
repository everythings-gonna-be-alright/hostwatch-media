# Screenshots for the website docs

Pictures in `docs/images/site` of the Hostwatch checkout come from the demo build, so they show made-up data only.
Most scenes open by themselves: see `demo-video/capture.sh` and the scene list in `src/hostwatch/Views/Demo.swift`.

## Time Travel

The demo records no history, so Time Travel is empty in it. `demo-history.py` writes a made-up history first: six
hours of ordinary work, then the demo's own last 50 minutes, so the list and the story agree.

```bash
W=/tmp/hostwatch-shot; rm -rf $W
python3 demo-history.py $W                                   # the made-up history
open -n "<checkout>/dist/Hostwatch Demo.app" --args --demo $W events
sleep 12                                                     # the app compresses the history at launch
osascript keys.applescript 1                                 # Time Travel, then one step back, onto the story
swift ../demo-video/winid.swift "Hostwatch Demo"             # the window id, for screencapture -l<id>
```

- Write the history right before opening the demo: its times are counted back from "now".
- A history line needs `"ts":"…"` last and with no space after the colon, or the app drops the file.
- `keys.applescript` sends keys only while the demo build (`tech.hostwatch.demo`) is in front. It needs Accessibility
  allowed for the terminal.
- Resize to 1800 px wide and keep the `.png` beside the `.webp`: `sips -Z 1800`, then `cwebp -q 82 -metadata icc` (keep the Display P3 profile, or the colours come out washed out).
