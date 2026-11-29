# Sample sources

A running list of sample / instrument databases to draw from, plus where the samples
already in this project came from (as far as we could trace). Just so it's written down.

## Databases

- **Philharmonia Orchestra — Sound Samples** — free single-note orchestral instrument
  samples (every note, several articulations), great for building sampler patches.
  <https://philharmonia.co.uk/resources/sound-samples/>
- **ElevenLabs — Sound Effects** — AI text-to-sound-effect generator (MP3 44.1 kHz /
  WAV 48 kHz); the downloaded filename is the prompt you typed.
  <https://elevenlabs.io/sound-effects>
- **Versilian Studios** — sampled acoustic / folk instruments; the VSCO Community
  Edition is free. <https://versilian-studios.com/>
- **Pianobook** — large community library of free sampled instruments uploaded by
  ordinary people ("my old piano"); dark site, distributed as sampler presets (Kontakt
  / DecentSampler / EXS24 / SFZ) with raw `.wav` inside the zip. Likely the source of
  several of the samples here. <https://www.pianobook.co.uk/>

## Licensing notes

- **Pianobook** — samples are copyright-free / royalty-free to use in your own music and
  compositions, commercial or not. You may **not** redistribute or resell the raw
  libraries, or repackage them into a new sample library. ⚠️ A public repo that ships the
  raw `.wav` files is closer to "redistributing the library" than "mixed into a
  production" — worth checking before committing Pianobook-sourced WAVs to a public repo.
  <https://www.pianobook.co.uk/terms-conditions/>
- **ElevenLabs** SFX and **Versilian / Philharmonia** each have their own terms — check
  per source before shipping.
- **Field recordings / "just noise" (wind, rain, …)** — the natural *sound* isn't ownable
  (facts of nature), but the **recording** of it almost always is. In the US a recording
  carries a sound-recording copyright (low but non-zero originality — mic placement, timing,
  edit); in the **EU a phonogram gets neighbouring rights with *no* originality test at all**
  (producer's right, ~50/70 yrs). Heavy processing doesn't clear it: sampling even
  unrecognizable fragments has been held infringing (EU *Metall auf Metall*; US *Bridgeport*) —
  "you can't hear the source after granular" is a practical defence, not a clean legal one.
  Downloading from YouTube also breaks its ToS regardless of the clip's licence. So for a
  public repo / shippable game prefer **CC0** field recordings (freesound.org) or your own
  captures, or get the author's permission. *(Not legal advice.)*

## Downloading from YouTube

`pwsh tools/yt-audio.ps1 -Url "<url>"` — wraps yt-dlp+ffmpeg, forces un-throttled player
clients and the EJS challenge solver (deno) so the download doesn't silently stall. Add
`-Section "*60-120"` for a time slice (seconds), `-Format mp3|flac`, `-Out <dir>`. Output
lands in `instruments/downloads/`. See the script header and the legal note above before using.

## To process

- **Whisper recording (YouTube)** — <https://www.youtube.com/watch?v=ShDvJgpWjyM> —
  permission obtained from the author. Download via `tools/yt-audio.ps1`, cut into
  voice-only phrases (drop the paper-rustle), then assign in patches.

## Where the current samples came from

Best effort, traced from WAV metadata (editor tags / ISRC) — the tags name the *editor*,
not always the source library.

- `patches/bell1.wav`, `bell2.wav` — split from an **ElevenLabs** bicycle-bell SFX
  ("Vintage bicycle bell …"); both dings ring at ~3678 Hz = A#7.
- `patches/BowedPsaltery_A#3_Main_LongBow_rr2.wav` — **Versilian Studios** Bowed Psaltery
  (the `Long Bow` articulation, round-robin 2 — matches their naming).
- `instruments/Voices/*` (`a-*`, `b-*`) — unknown; tags show only **iZotope RX 9** (an audio
  editor) and an auto-generated ISRC, not a library.
- `instruments/bass1.wav`, `synth-a.wav` — exported from **Logic Pro X** (Tempo 120); source
  library unknown.
- `instruments/c1.wav`, `Flute/*` — exported from **Pro Tools**; note labels in Italian
  solfège ("Do Grave largo", "Do medio stac") suggest a library, not identified.
- `instruments/Drums/*` — e.g. "Odaiko Buzz Alt" via Logic Pro X (a taiko hit); source unknown.
- `instruments/Stones/*` — unknown.
- `instruments/domra/*` — domra multisample (notes E4–E6, H/L dynamics, 2 round-robins); user-supplied, source / rights TBD.

## Ambience (YouTube) — granular sources

Long field-recording ambiences, used as granular sources (see `patches/wind_editor.xml`).
Each sample is the **second minute** of the linked clip (first minute dropped). Credit /
permission requested from the authors.

- `instruments/ambience/wind.wav` — <https://www.youtube.com/watch?v=sT5f1jBJHng&t=5275s>
  (2nd minute, i.e. from t=5275s).
- `instruments/ambience/windy_rain.wav` — <https://www.youtube.com/watch?v=98j0V5ftlpE> (2nd minute).
- `instruments/ambience/rain.wav` — <https://www.youtube.com/watch?v=mGr_01naL_4> (2nd minute).
- `instruments/ambience/anna_rumble.wav` — converted from a user-supplied
  `anna_rumble.ogg` (rumble recording; source / rights TBD).
