# Can someone else continue the piece?

[Build 29 sessions](build-29.md) · [Build 26 sessions](build-26.md) · [Build 25 sessions](build-25.md) · [Setup and stop conditions](README.md#before-you-start) · [Report](report.md)

**Using Builds 29–32 or 34–36?** If you are observing a first attempt, start there. For a guided test, [prepare a folder](#prepare-a-folder), [inspect the opening chord](#inspect-a-chord) and [try one proposed edit](#review-one-change). These exercises use the tools already in both apps. No Skill, external agent or additional download is needed.

## First attempt

**MAE-01 · Observer only · 5 minutes per role.** Start with a fresh participant or agent, the path to the intended app and no project open. Keep these notes, walkthroughs and Community links out of sight. Restrict access to approved examples. Leave network services, camera and microphone off. Give only this prompt.

> How could we use this app to make nine looks, pick one and change just one thing? Show me where you would start. Wait before creating files.

Give them a few minutes. Record what they try first, when they find useful guidance, where they hesitate and the first hint they need. Can they explain what they would share and how they would get an editable result back? Knowing the name of a command alone is a partial discovery.

Try Editor and Player separately. A second try by the same person measures learning. Use a fresh conversation for another agent run. Distinguish a person using Help, an agent discovering the bundled tool and a coached attempt in the report. The remaining steps can be done by a person without any external agent.

## Prepare a folder

**MAE-02 · Editor and Player.** In each app open **Help → Create with an Agent → Prepare Maestro Folder…**. Choose an empty test location. Use a separate folder for each role. Can you locate both in Finder and explain which files came from Flux? Expect two editable examples, a guide, a handoff and a sample license in each. No open personal document should be included. Stop if you see personal material.

Use **Copy Command**, review it and run it in Terminal. Match the release in the output to About. For example, expect **Build 36** for 1.8.0 (36), **Build 35** for 1.8.0 (35), **Build 34** for 1.8.0 (34) or **Build 32** for 1.8.0 (32). For earlier versions, match the number in parentheses the same way. Stop if they differ. Did the path point to the copy you launched? Can you find the exercise with the Mac offline?

**Builds 35, 36 and revised Build 34** · In the output of **Copy Command**, look for `patches` in `commands` and both `inspect copy.fluxpack` and **cue 1’s stored mix** in `usage`. Two kits share the Build 34 number. If any entries are missing on Build 34, [install Build 36](../README.md#flux-18-beta-10--build-36-for-mac) before trying the revised commands. With the older tool, inspect the editable source and use **View → Make Show** in Editor. The older `show` command can make a scene saved at zero audible.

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

**Builds 26, 29–32 or 34–36 · Either installed app · 10–15 minutes.** Work offline in a [fresh prepared folder](#prepare-a-folder). No agent is needed. Confirm the tool matches About and lists `--review` in its help. Read **Compare a stereo excerpt** in the bundled guide. The road scene can be silent. For a visible event with sound, try Piano Rain below.

Check that none of the five filenames already exist. Terminal’s `>` can overwrite a report. Use a new empty subfolder if needed, keeping the same Terminal window and absolute `flux_cli` path. These commands create a local example copy, two movies and two reports.

```sh
"$flux_cli" example piano-rain --output keys.flux
"$flux_cli" render keys.flux --format stereo --review --time 0 --duration 18 --fps 30 --width 960 --height 540 --output whole.mov > whole.json
"$flux_cli" render keys.flux --format stereo --review --time 8 --duration 6 --fps 30 --width 960 --height 540 --output part.mov > part.json
```

1. Before reading the reports, watch **8–14 seconds** of the full movie and **0–6 seconds** of the cut in the same player at normal speed. Keep volume low and use the same output. Pick a note landing in the middle. Compare the attack, ripple, brightness, trail and sound level. Did the gap grow, or was it present from the first event?
2. Review omits the usual 10 ms end fades. A hard cut can click. Record an edge click separately from a changed entrance inside the excerpt. Keep the same master for both renders. If deliberately comparing `--master` settings later, lower the listening level first and use new names.
3. Now check the reports. Can you tell how the cut relates to the full take? The excerpt’s 180 entries in `stereo.frameHashes` correspond to absolute frames 240–419. Leave the entry-by-entry comparison to automation. Even matching entries cannot tell us if the encoded movies look and sound alike in your player.

If available, repeat with a copy of a familiar non-flashing piece that has a delayed response or a trail. Record the first difference by time and the intended effect in your own words. Keep all media and reports private. [Build 26 sessions](build-26.md) · [Build 29 sessions](build-29.md).

**What automation can check** · Folder contents, card identity, changed values, output frames and preserved inputs. A person decides whether the agent waited, the visual change met the brief and the next person could take over confidently.

## Inspect a chord

**MAE-06 · Builds 29–32 or 34–36 · 5 minutes.** Follow [Prepare a folder](#prepare-a-folder) with either app. In the same Terminal window, check that `"$flux_cli" --help` matches the build in About. Use a new working folder or make sure the names below are unused. This creates one editable copy. The three inspections leave it alone.

```sh
"$flux_cli" example piano-rain --output rain.flux
"$flux_cli" inspect rain.flux --time 0 --fps 30
"$flux_cli" inspect rain.flux --time 0.1 --fps 30
"$flux_cli" inspect rain.flux --time 0 --fps 30 --set "Channel=16"
```

Find the **MIDI File** entry under `midiActivity`. A chord can contain several new notes at the same instant. Compare `output.onsets` with `output.held`.

| Sample | New notes | Held | What that means |
| --- | ---: | ---: | --- |
| 0 seconds | 5 | 5 | Five notes arrive together. |
| 0.1 seconds | 0 | 5 | They are still held. The flash in Play may still be visible. |
| 0 seconds with Channel 16 | 0 | 0 | The input has five notes but the channel passes none. Look for `filtered`. |

The first sound in Piano Rain comes later, when the drops land. To follow a whole passage use [stereo review](#mae-05--compare-an-excerpt-by-ear-and-eye) and read `stereo.midiActivity`. Keep reports local. Did the readings help explain what happened in [MIDI-02](build-29.md#trace-the-notes)?

## Review one change

**MAE-07 · Builds 29–32 or 34–36 · 10 minutes.** Use `rain.flux` from MAE-06 and either app’s command. In Editor you will decide whether to accept a shorter fall. Only the bundled Piano Rain copy is used here.

1. Run `"$flux_cli" inspect rain.flux --graph`. Under `graph.nodes`, find **Note Rain** and check that its `id` matches the patch ID below. If it differs, check the example and build before continuing.
2. Save this single request as a new plain-text file named `changes.json` in the same folder. Keep the straight quotation marks.

```json
{"operations":[{"op":"setNumber","patch":"8DF93B72-15B8-4C55-8257-2F6238D4EB4B","input":"Fall","value":1.5}]}
```

3. Run the following with a new output name. Read the summary. Expect only **Fall** to change from 3.15 to 1.5.

```sh
"$flux_cli" propose rain.flux --changes changes.json --output earlier.json
```

4. Open `rain.flux` in Editor. In Edit mode change **Trail** under **Controls → Inputs** and note your value. Choose **Edit → Review Proposed Changes…** and open **earlier.json**. The request in `changes.json` alone cannot be reviewed.
5. Choose **Compare** at 2 seconds. The two stills use your current Trail. In the proposed view, the opening drops should already have landed. **Reject** and check that your Trail remains. Reopen the proposal, choose **Accept Changes**, restart and watch the landing. Listen separately at low volume if desired. One **Undo** should restore Fall while keeping your Trail.
6. Optional conflict check. After Undo, change **Fall** yourself to another value and review the same proposal. Expect a conflict. Your edit should survive. Close the disposable copy without replacing the original.

[Record your observations](report.md#build-29-observations). If an agent helped, could you see what it changed, keep an unrelated edit and continue independently?

## Check the saved mix

**MAE-08 · Build 36, Build 35 or revised Build 34 · 10 minutes.** [Prepare a folder](#prepare-a-folder) for each app and verify the three entries above. Use that app’s `flux_cli` in its own folder. Keep Sound off. In Editor open the supplied `night-drive.flux`, set **Sound → Master** to 0%, choose **Store mix in document** and save a separate copy as `quiet.flux` in the test folder.

Confirm that `quiet.fluxpack` and `pair.fluxshow` are unused names. Run these commands in that folder.

```sh
"$flux_cli" patches --search "Mesh Focus"
"$flux_cli" pack quiet.flux --output quiet.fluxpack
"$flux_cli" inspect quiet.fluxpack --graph
"$flux_cli" show quiet.flux vortex.flux --output pair.fluxshow
```

Look for **Image** and **Depth** on Mesh Focus and `packMediaCount` in the pack inspection. The show should warn about cue 2’s different mix. Open `pair.fluxshow` in Editor and check **Sound → Master** before enabling audio. It should still read 0%. Stop if it differs. A CLI show render holds a fixed mix. Use **Run show** in Editor to check scheduled transitions. [Record the results](report.md#build-34-observations) separately for Editor and Player.
