# Carol of the Bells

**The tower study · 30 seconds · Stereo** · [All demos](../README.md)

Watch the hammer meet bronze before the tower comes into view. Can you separate the flash of a strike from the motion of the hammer?

![Four bronze bells hang above snowy rooftops. A bright strike catches the rim of the bell on the right.](preview.jpg)

Repeated bright flashes coincide with bell strikes. Start at low volume. The scene plays offline on a Mac with Flux. All media are embedded. We tested the Editor command-line renderer in Flux 1.8 beta 3 (build 25). Live Editor and Player behavior and [public beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) compatibility are still open for testing.

[Player pack · 18.1 MiB](https://github.com/revivission/flux-community/releases/download/library-2/carol-of-the-bells.fluxpack) · [Editable scene · 24.2 MiB](https://github.com/revivission/flux-community/releases/download/library-2/carol-of-the-bells.flux)

Follow the bells across the canal in [The City That Plays Itself · full 2:24 performance](../the-city-that-plays-itself/README.md).

## First play

Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Enable sound at low volume. Press **⌘R** to rewind and reset the live controls. If playback is paused, press **⌘P** to start.

Watch the very first impact. Then follow the light to the right as the view opens to reveal four bells. The fourth pitch arrives around ten seconds.

## Change one thing

1. Play once with **Strike light** at **0.78**.
2. Press **⌘P** to pause, then **⌘R** to rewind. This clears any live changes.
3. While paused, set **Strike light** to **0**. Press **⌘P** to resume.
4. Compare the two runs around **0.73 seconds**. The bright flare at first contact disappears. Look closely at the hammer and the thin trail behind it. The hammer should still reach the rim at the same instant. The bell and orchestral accompaniment should sound unchanged.
5. Press **⌘R** to restore **Strike light** to **0.78** and replay the original.

A MIDI score drives the strike cues. The hammer starts moving before the note. A separate control sets the flash where metal meets metal. The embedded studio performance plays alongside the MIDI cues.

## Make it yours

Leave Strike light low and adjust Gold trails. Which tells you more about the rhythm, the approach or the contact?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

We rendered both settings from zero at 640 × 360 and 30 fps. The flare disappeared at the first impact. The full 30 seconds of stereo samples matched. The [test case](regression.json) records both file hashes, the control, timing and expected result. When comparing builds, use the same files and report the app, build, setting and first difference you noticed. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this scene with AI assistance. The 30-second tower study from *The City That Plays Itself*. The studio and Astra created a new instrumental arrangement from Mykola Leontovych’s *Shchedryk* ([1918 score, illustration 1](https://nbuv.gov.ua/node/3286)). The studio made the winter setting and bell with AI image generation. The recording uses the studio’s own instruments and excludes the later English lyrics. See **Help → Sample License** in Flux for remix and sharing terms.
