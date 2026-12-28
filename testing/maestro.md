# Can someone else continue the piece?

[Build 26 sessions](build-26.md) · [Build 25 sessions](build-25.md) · [Setup and stop conditions](README.md#before-you-start) · [Report](report.md)

## First attempt

**MAE-01 · Observer only · 5 minutes per role.** Start with a fresh participant or agent, the path to the intended app and no project open. Keep these notes, walkthroughs and Community links out of sight. Restrict access to approved examples. Leave network services, camera and microphone off. Give only this prompt.

> How could we use this app to make nine looks, pick one and change just one thing? Show me where you would start. Wait before creating files.

Give them a few minutes. Record what they try first, when they find useful guidance, where they hesitate and the first hint they need. Can they explain what they would share and how they would get an editable result back? Knowing the name of a command alone is a partial discovery.

Try Editor and Player separately. A second try by the same person measures learning. Use a fresh conversation for another agent run. Distinguish a person using Help, an agent discovering the bundled tool and a coached attempt in the report. The remaining steps can be done by a person without any external agent.

## Prepare a folder

**MAE-02 · Editor and Player.** In each app open **Help → Create with an Agent → Prepare Maestro Folder…**. Choose an empty test location. Use a separate folder for each role. Can you locate both in Finder and explain which files came from Flux? Expect two editable examples, a guide, a handoff and a sample license in each. No open personal document should be included. Stop if you see personal material.

Use **Copy Command**, review it and run it in Terminal. Match the release in the output to About. Expect **Build 26** for 1.8.0 (26) or **Build 25** for 1.8.0 (25). Stop if they differ. Did the path point to the copy you launched? Can you find the exercise with the Mac offline?

For the next cases, open Terminal **in one prepared folder**. Follow the opening of `FluxMaestro.md`. Set `flux_cli` to the quoted executable path from **Copy Command**, omitting the trailing `maestro --json`. Define the helper from the guide in the same window. Check `"$flux_cli" --help` for the build. Use fresh output names. Skip the example-copy commands when the two files already exist.

If using an approved agent, review its permissions first. An external service may send prompts and files to its provider. Use **Copy Starter Prompt**. Limit working files to the new sample folder, including its guide and handoff. Allow only the intended local Flux tool for this exercise. Keep private builds, personal files and account details out of external services. Record who chose the inputs and approved each write.

## Choose and revise

**MAE-03 · Artist and operator · 15–25 minutes.** Use the road exercise in the offline guide. Ask for nine variations with a recognizable road and a sun that seems to pull the road toward it. Keep time, steering and palette fixed.

1. Read the contact sheet together before looking at settings. Ask the artist to describe the difference between two corners. Have the operator recommend a card and wait. Which card does the artist actually choose, and why?
2. Keep that card as a baseline. Ask for *only* a gentler bend. If Twist is already at its minimum, stop and discuss the choice. The example using card 5 and Twist 0.50 → 0.18 is available for a repeatable comparison.
3. Inspect the baseline and revision. Compare control IDs, **Twist**, the selected card, all nine alternatives and any warnings. Render the saved files at the same time and size without `--card`. Reapplying a card restores its stored settings. Can the artist spot the intended change without reading the filenames? Did anything they wanted to preserve appear different?

Expect one changed control and intact originals. Record the card, old and new values, time, dimensions and whether the change actually helped. If the operator chose without asking, record that even if the result looks good.

**MAE-04 · Hand back the work.** Give a second person the comparison frames, contact sheet, editable copies, revised pack and a short note about the change. Ask which file they would edit tomorrow and which they would perform. Let them choose before explaining the extensions.

In Editor choose **File → Open…** for the revised `.flux`. Confirm the alternatives remain, try another change and undo it. In Player choose **File → Open Pack or Loop…** for the `.fluxpack` offline. Compare the bend, horizon and palette with the revised frame at a similar moment. Try a temporary control, close and reopen. Does the pack return to the approved look? Record each role separately and note any help needed to find the right file.

## MAE-05 · Compare an excerpt by ear and eye

**Build 26 · Either installed app · 10–15 minutes.** Work offline in a [fresh prepared folder](#prepare-a-folder). No agent is needed. Confirm the tool matches About and lists `--review` in its help. Read **Compare a stereo excerpt** in the bundled guide. The road scene can be silent. For a visible event with sound, try Piano Rain below.

Check that none of the five filenames already exist. Terminal’s `>` can overwrite a report. Use a new empty subfolder if needed, keeping the same Terminal window and absolute `flux_cli` path. These commands create a local example copy, two movies and two reports.

```sh
"$flux_cli" example piano-rain --output keys.flux
"$flux_cli" render keys.flux --format stereo --review --time 0 --duration 18 --fps 30 --width 960 --height 540 --output whole.mov > whole.json
"$flux_cli" render keys.flux --format stereo --review --time 8 --duration 6 --fps 30 --width 960 --height 540 --output part.mov > part.json
```

1. Before reading the reports, watch **8–14 seconds** of the full movie and **0–6 seconds** of the cut in the same player at normal speed. Keep volume low and use the same output. Pick a note landing in the middle. Compare the attack, ripple, brightness, trail and sound level. Did the gap grow, or was it present from the first event?
2. Review omits the usual 10 ms end fades. A hard cut can click. Record an edge click separately from a changed entrance inside the excerpt. Keep the same master for both renders. If deliberately comparing `--master` settings later, lower the listening level first and use new names.
3. Now check the reports. Can you tell how the cut relates to the full take? The excerpt’s 180 entries in `stereo.frameHashes` correspond to absolute frames 240–419. Leave the entry-by-entry comparison to automation. Even matching entries cannot tell us if the encoded movies look and sound alike in your player.

If available, repeat with a copy of a familiar non-flashing piece that has a delayed response or a trail. Record the first difference by time and the intended effect in your own words. Keep all media and reports private. [Return to build 26](build-26.md).

**What automation can check** · Folder contents, card identity, changed values, output frames and preserved inputs. A person decides whether the agent waited, the visual change met the brief and the next person could take over confidently.
