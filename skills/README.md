# Flux Community skills

A skill gives an agent a repeatable way to help you make something in Flux. You can also follow its instructions in Flux Editor. Each example leaves you with a composition you can change.

## Bring a picture to life

![A small cutter crosses a sunset harbor as a beam sweeps from the lighthouse](flux-living-picture/examples/home.png)

> Make the water move and bring the boat home. Keep the lighthouse planted. Let me steer the boat or just watch.

**[Try Home Light](flux-living-picture/examples/home.md)** · [Read the skill](flux-living-picture/SKILL.md) · [Check the result](flux-living-picture/tests/crossing.md)

[Download skill ZIP](https://github.com/revivission/flux-community/releases/download/library-3/flux-living-picture.zip) · [Download editable scene](https://github.com/revivission/flux-community/releases/download/library-3/flux-living-picture.flux)

The example draws its own harbor and accepts a replacement PNG. Use Flux Editor on an Apple silicon Mac and Python 3 for the optional builder.

## Make objects talk

![Three frames of a lamp speaking through its light, a kettle interrupting with steam and the kettle finishing alone](flux-waveform-lip-sync/examples/kitchen.png)

> Make my desk lamp and kettle argue. Keep the lamp still and let its light speak. Let the kettle interrupt with steam. I want to swap a recording and have the timing follow it.

**[Try the five-second example](flux-waveform-lip-sync/examples/kitchen.md)** · [Read the skill](flux-waveform-lip-sync/SKILL.md) · [Check the result](flux-waveform-lip-sync/tests/audition.md)

[Download skill ZIP](https://github.com/revivission/flux-community/releases/download/library-3/flux-waveform-lip-sync.zip) · [Download editable scene](https://github.com/revivission/flux-community/releases/download/library-3/flux-waveform-lip-sync.flux)

Start with Flux Editor on an Apple silicon Mac. The example can generate its own test sounds with Python 3. For dialogue, bring a separate recording for each object.

## Let the viewer into a story

![A boat waits for two taps, an amber light flashes on shore and a green light answers at sea](flux-playable-story/examples/signal.png)

> Let me signal a boat from a lighthouse. Have it answer in my rhythm, then carry on with the story. If I just watch, let the keeper take my place.

**[Try Across the Sound](flux-playable-story/examples/signal.md)** · [Read the skill](flux-playable-story/SKILL.md) · [Check the result](flux-playable-story/tests/replays.md)

[Download skill ZIP](https://github.com/revivission/flux-community/releases/download/library-3/flux-playable-story.zip) · [Download editable scene](https://github.com/revivission/flux-community/releases/download/library-3/flux-playable-story.flux)

Use Flux Editor on an Apple silicon Mac and Python 3 for the example builder. Try the viewer or Full Pad. Six recorded gestures let you compare different endings to the interaction.

## Use a skill with an agent

1. Read the skill and example first. Keep the skill's folder together, including the supporting files. Give your agent the path or link to `SKILL.md` and your creative brief. If it supports installed skills, use its usual installation method for that folder.
2. Follow [Create with an agent](https://revivission.github.io/flux-community/agent/) to work in a separate folder. Use copies you have permission to share. Check what your agent sends to its provider before giving it recordings.
3. Ask for the editable scene, a short preview and the control to try first. Open the result, change one thing and see what stays the same.

## Contribute a skill

Start a folder named `skills/flux-<action>/`. Match the `name` in `SKILL.md` to the folder. Write a short description that tells an agent when to use it. Include one real creator request, the steps that matter, an editable example or a recipe in `examples/` and a repeatable check in `tests/`. Put longer notes in `references/` as needed. Use relative links so a single folder travels well.

The [Skills library](https://revivission.github.io/flux-community/skills/) build reads the YAML at the top of `SKILL.md`. For example, a folder called `flux-paper-lanterns` could start with this header.

```yaml
---
name: flux-paper-lanterns
description: Float paper lanterns across a night sky and let the viewer steer the wind.
---
```

Use lowercase letters, numbers and single hyphens. The card title defaults to **Paper Lanterns**. Add an optional `title` field to preserve special spelling or capitalization. A recipe is enough to publish a card. To add a still or an editable download, include a 16:9 `examples/preview.png` or a self-contained `examples/scene.flux`. The build packages the committed skill folder as a ZIP and never runs its scripts. Maintainers publish the ZIP and any editable scene on GitHub Releases before the site goes live. Use regular files and keep hidden files and symbolic links out of the folder.

If the skill schedules recordings, teach the [audio cue recipe](https://revivission.github.io/flux-community/cookbook/#schedule-audio-cues) inside the folder. Keep each cue high until a frame sees it, allow a low frame between starts and keep opening cues low while time is zero. Include a skipped frame and a long paused rewind in the checks.

Open a pull request with your skill. The [publishing workflow](../publishing/README.md) checks the folder and builds the library. You can add a featured example here separately. Say which build you used, what you tried, what still needs a person and where any media came from. State what others may reuse. Leave out private projects, account details and machine-specific paths. Check embedded files too. [Discuss an idea](https://github.com/revivission/flux-community/discussions) or [share a result from the first exercise](https://github.com/revivission/flux-community/issues/6).
