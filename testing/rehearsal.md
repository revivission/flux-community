# Rehearse a performance

[All sessions](README.md) · 15 minutes for a short pass · Editor, then Player where indicated

Follow the [setup and stop conditions](README.md#before-you-start). Work away from a live audience. Use a known local output at low volume for listening checks only. Keep external MIDI destinations, microphones and streaming off. The optional [build 26 microphone test](build-26.md#microphone) is a separate session with its own consent steps. Skip any unfamiliar hardware. End each run with **Stop Everything** (⇧⌘.). Stop immediately on unexpected output, discomfort or loss of control.

## AUD-01 · Listen for the first note

Play **Piano Rain** in each app. Start silent. In **Sound**, check the intended output before enabling audio. With the original settings, choose **Restart**. Watch the first landing and listen for the piano attack at about 3.15 seconds. Try three restarts, then pause, resume and stop during a chord.

Can you hear the attack land with the ripple? Does it feel early or late? Do later notes drift? Do notes stick after stopping? If using another familiar device, start a separate run with it selected. Include the output type in your notes. A wireless route may feel different from built-in speakers.

## AUD-02 · Follow one part through a change

Use a short four-part MIDI test file you can use locally with parts on distinct tracks or channels. In Editor choose **File → New Composition**. Drop it on the empty Edit canvas. Read the summary, choose **Group by** and **Split into Voices**. Undo once and repeat. Parts on the same track and channel may stay together. Record whether the grouping matches what you expected to hear.

1. Wire each filter’s **Notes** to a **MIDI Instrument**. Choose **Apple Sound Bank** and four distinct programs. Send their audio to separate **Audio Mixer** inputs, then **Audio Output**. After Stop Everything, choose Resume. Enable sound before the first cue to allow loading. Use ⌘R to return to the start while playing.
2. Use **Gate** to hear one part at a time. Restore all four. Restart, change one program during a held chord, then change it again. Try a dense passage, pause, resume and stop. Compare the sound after a busy passage with the same quiet passage after restarting.
3. Listen for missing entrances, a gap in another part, unexpected pitch bends, a click or a sustained note that will not release. Above 15 simultaneous notes on one Apple instrument, some notes can share expression until released. Record what you actually heard and when.
4. **AUD-02W · Optional warning** · If a warning occurs naturally, open **Sound**. Can you identify the part, tell whether the old program kept playing or the part went silent, and recover with **Synth** or **Soft Piano**? Do other parts continue? Never damage or remove system components to force an error. Record this check separately as skipped if none appeared.

## SHOW-01 · Recover mid-cue

In Editor choose **File → Examples… → Shows → Living Matter**. Check the paused cue order before starting. Resume with ⌘P. Fade from Mercury toward Chrysalis, reverse halfway, then move fully to the other deck. Try **Stop Everything** with a floating panel in front. Observe the actual picture and sound. Check **Privacy & Connections** before resuming locally. Previously stopped connections should stay off.

Could you tell which cue was on air at every step? Did an unintended frame appear, did you lose control of a fade, or did a panel obscure the stop action? If a normal start was difficult, quit safely and hold Option and Shift while launching for a safe start. Record whether you understood how to return to normal use.

## SHOW-02 · Local standalone on the intended display

In Editor play **Undertow** with camera off. Try **Speed**, then **Design → Start in installation view → Apply**. Save a disposable editable copy. Use **File → Export Standalone App…** into an empty directory. Quit Editor normally. On the same Mac launch the export. Observe startup, which display it fills, movie playback and any other windows that appear. Press Escape, adjust Speed and quit with ⌘Q.

This export is locally signed and has no Apple notarization. Record any macOS block separately from the downloaded Editor and Player. Leave security settings intact. Can you exit full screen and regain control without guessing?

**Build 26 · Update check.** In the installed Editor and Player, locate **Check for Updates…** in the app menu and **What’s New** in Help. Do not start a download. Compare the standalone piece’s name, icon and menus. It should offer neither command. Ask a second person which app they would update and how they would get a newer copy of the artwork. Does anything suggest that installing Player would update the piece? Repeat on another test Mac only if that standalone is already approved for use there.

## SHOW-03 · Longer session

Choose a familiar workload you would actually perform. Start with a 20-minute attended run. Use a longer rehearsal if that reflects your use. Note the power source, displays, workload, duration and pauses. At the start, midpoint and end, repeat one slow slider move and a cue transition. If sound is in use, compare the same attack and visual event each time. Optionally note memory use in Activity Monitor for the same app at each checkpoint.

Record rising delay, fan noise, stutter, audio drift, a stuck frame or a change in recovery time. Record any sleep or device change with the time. End with Stop Everything, save a copy if needed, quit and reopen. Report the actual observed duration and any unobserved gaps. A short run cannot establish overnight reliability.

## SHOW-04 · Interrupted stereo recording

**Builds 25 and 26 · Editor · Optional, 10 minutes.** Use a disposable local show with a familiar, non-flashing piece and built-in sound. Keep output low and leave microphones, streaming and external connections off. Do this only in rehearsal with no other recording in progress.

1. Enable audio in **Sound**. Choose **Record → Record H.264…**, confirm that the movie includes stereo and use a fresh name. Play several seconds with a visible event and a sound. Click the running timer to stop recording and check the saved clip.
2. Repeat with another unused name. Once you have seen and heard several seconds, choose **Stop audio** in Sound during capture. Muting alone leaves audio running. Leave the hardware connected. Does the recording stop with a clear explanation? If offered **Show Partial Movie in Finder**, open that copy and check what survived. A partial should be distinguishable from a completed take.
3. Check the first movie is intact. If comfortable, enable audio and make one more short recording under a new name. Can you tell when it is safe to record again? End with **Stop Everything**.

Record where sound stopped, what happened to the last picture, whether a file appeared and the first action you took to recover. If capture or audio is unavailable, record the blocker. Do not interrupt a performance to reproduce this case.

## SHOW-05 · Compare automatic and manual transitions

Use **Flux Editor build 30 or later** for automatic show playback. Start silently. Try **File → Examples… → Shows → Living Matter** with Mercury on A and Chrysalis on B. Turn **Loop** off.

1. Press **⌘R**, wait several seconds and click **Run show**. Leave the controls alone through the first transition. Repeat immediately after rewinding. Does Chrysalis start at the same point each time?
2. Click **Stop show** to turn off automatic changes. Rewind and resume with **⌘P** if paused. Watch deck B for a few seconds. Click **Cut**. The picture should continue from the running preview.
3. If you have a show with a recording at the start of the second cue, repeat step 1 at low volume. Listen for the first sound on both passes. Mark listening skipped if you kept sound off. Finish with **Stop Everything**.

Record which transition you used, whether you waited, the first missing picture or sound, cue time and output device. Use a separate [pack check](README.md#ten-minute-check) for Player.

**What automation can check** · Timing in decoded files, isolated failures, released note IDs, unchanged exports, texture limits and repeated rendering. It cannot hear the room, assess perceived synchrony or judge whether a warning is actionable while operating a show.

[Record results](report.md) with the cue, device, elapsed time, last good action and recovery.
