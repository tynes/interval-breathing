# Breathing Interval Timer

A minimal single-page breathing timer. Pick an inhale/exhale pattern (or define
your own), optionally add a hold, hit Start. Gentle audio cues and animated bars
mark each phase; the session runs for 20 minutes.

Live: <https://tynes.github.io/interval-breathing/>

Cloned from <https://breathing-interval-timer.netlify.app> (original app by
[@xHitsujikai](https://x.com/xHitsujikai), based on
["The Only Breathwork Exercise You'll Ever Need"](https://breatheless.substack.com/p/the-only-breathwork-exercise-you)
by [@BreatheLesss](https://x.com/BreatheLesss)).

## Synced sessions

Click **Sync with others** to host a synced breathing session and share the generated invite link (`#sync=...`) with one or more people on desktop or mobile:

- **Serverless & cellular-friendly:** Messages are end-to-end encrypted (AES-256-GCM using the invite link secret) and relayed over TLS WebSockets via public Nostr relays (ephemeral events, signed with lazy-loaded `@noble/secp256k1`). Works reliably across cellular CGNAT, mobile browsers, and firewalls with no WebRTC NAT/TURN issues — and loads nothing external when using the timer solo.
- **Controls & permissions:** The host controls the timer and settings by default, and can allow or block individual participants from changing settings in the connected list. Anyone connected can pause or resume for the whole group.
- **Drift-free & resilient:** Clocks align automatically via ping/pong offset estimation, relays auto-reconnect after mobile tab switching, and if the host disconnects, guests continue running smoothly locally.

## Local development

The app is a single static `index.html` — no build step, no backend server.

```sh
just serve        # python3 -m http.server 8000 (use http://localhost:8000 for P2P sync)
just serve 9000   # custom port
just serve-https  # HTTPS on port 8443 for testing P2P sync across LAN devices/phones
just open         # opens http://localhost:8000 in the default browser
```

If you don't have [`just`](https://github.com/casey/just) installed, run
`python3 -m http.server` directly from the repo root.

## Deployment

Pushes to `main` trigger `.github/workflows/deploy.yml`, which publishes the
repo root to GitHub Pages via `actions/deploy-pages`. Repo Settings → Pages
must have **Source = GitHub Actions**.

## License

MIT — see [`LICENSE`](LICENSE).
