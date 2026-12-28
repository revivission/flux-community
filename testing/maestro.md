# Can someone else continue the piece?

[Build 25 sessions](build-25.md) · [Setup and stop conditions](README.md#before-you-start) · [Report](report.md)

## First attempt

**MAE-01 · Observer only · 5 minutes per role.** Start with a fresh participant or agent, the path to the intended app and no project open. Keep these notes, walkthroughs and Community links out of sight. Restrict access to approved examples. Leave network services, camera and microphone off. Give only this prompt.

> How could we use this app to make nine looks, pick one and change just one thing? Show me where you would start. Wait before creating files.

Give them a few minutes. Record what they try first, when they find useful guidance, where they hesitate and the first hint they need. Can they explain what they would share and how they would get an editable result back? Knowing the name of a command alone is a partial discovery.

Try Editor and Player separately. A second try by the same person measures learning. Use a fresh conversation for another agent run. Distinguish a person using Help, an agent discovering the bundled tool and a coached attempt in the report. The remaining steps can be done by a person without any external agent.

## Prepare a folder

**MAE-02 · Editor and Player.** In each app open **Help → Create with an Agent → Prepare Maestro Folder…**. Choose an empty test location. Use a separate folder for each role. Can you locate both in Finder and explain which files came from Flux? Expect two editable examples, a guide, a handoff and a sample license in each. No open personal document should be included. Stop if you see personal material.

Use **Copy Command**, review it and run it in Terminal. Expect the release to include **Build 25**. Did the path point to the copy you launched? Can you find the exercise with the Mac offline?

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

**What automation can check** · Folder contents, card identity, changed values, output frames and preserved inputs. A person decides whether the agent waited, the visual change met the brief and the next person could take over confidently.
