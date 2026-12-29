# The Raven

**The visitor’s answer · 16 seconds · Stereo** · [All demos](../README.md)

The man expects his visitor to leave in the morning. Listen to the raven’s reply. Does it sound like a threat or a promise?

![A dark figure faces the raven. Its eye glows red above the white bust of Pallas.](preview.jpg)

Includes a sudden low voice and a small flash of red light. The scene plays offline on a Mac with Flux. All media are embedded. We tested the Editor command-line renderer in Flux 1.8 beta 3 (build 25). Live Editor and Player behavior and [public beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) compatibility are still open for testing.

[Player pack · 9.7 MiB](the-raven.fluxpack) · [Editable scene · 13.0 MiB](the-raven.flux)

## First play

Open either file link on GitHub and choose **Download raw file**. Open the pack in Flux Player or a copy of the scene in Flux Editor. Start at low volume, enable sound and press **⌘R** to start from zero. **⌘P** pauses or resumes playback.

Watch the pale light around the marble bust as the man finishes speaking. The bird gives its one-word reply near the end.

## Change one thing

1. Play once with **Halation** at **0.172**.
2. Set it to **0** and restart. Compare the two runs around **13.2 seconds**. The haze around the bust and window recedes. The edges look sharper.
3. The bird should still answer on cue and its eye should still light up. The reading and room sounds should be unchanged. Restore **0.172** and restart to check that the original returns.

Halation changes the glow of the finished picture. The camera, the light in the raven’s eye and the recording follow their own cues. This excerpt starts at 5:18 in the full reading and gives the picture clock that same offset.

## Make it yours

Find the faintest glow that still makes the visitor feel present. Does it change the way you hear the answer?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

We rendered both settings from zero at 640 × 360 and 30 fps. The glow changed while the stereo samples matched for all 16 seconds. The [test case](regression.json) records both file hashes, the control, timing and expected result. When comparing builds, use the same files and report the app, build, setting and first difference you noticed. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this scene with AI assistance. From stanza ten of Edgar Allan Poe’s *The Raven* (1845). Thaddeus and Wyatt are synthetic Zonos stock voices. The studio drew the chamber in layers and created the sound effects for this reading. See **Help → Sample License** in Flux for remix and sharing terms.
