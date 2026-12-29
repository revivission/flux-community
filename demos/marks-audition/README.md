# Mark’s audition

**The Callback · 36 seconds · Stereo** · [All demos](../README.md)

A yellow tape X auditions for The Callback. The director wants two words. Mark has no mouth. Watch him perform with eight other actors, then cast one of 38 reusable character patches or make your own.

![A sweater stretches one sleeve toward a red phone. Mark lifts a corner of his yellow tape between them.](preview.jpg)

A telephone rings. Start at low volume. The scene plays offline on a Mac with Flux. All media are embedded. Tested with Flux Editor CLI and Player 1.8 beta 3 (build 29). Other builds, including beta 4, are unverified.

[Player pack · 74.6 MiB](marks-audition.fluxpack) · [Editable scene · 99.6 MiB](marks-audition.flux) · [The 38 character patches](../character-stages/README.md)

## First play

Open either file link on GitHub and choose **Download raw file**. Open the pack in Player or the scene in Editor’s **Play** mode. Choose **Sound → Enable audio** and press **⌘R**. Use **⌘P** to pause or resume.

Listen to Mark answer the director with two little peels of tape. When the telephone rings, keep an eye on the floor.

**What’s a character patch?** A character patch is a Flux **Stage** that holds a performer’s drawing and movements. The scene gives the performer a part to play. Mark has four controls called **Look**, **Snag**, **Bound** and **Bow**. His **Art** output gives you the tape and its shadow on transparency. The camera, floor and music belong to the film.

**Make one from seven patches**

1. In a new composition, draw a paper strip with two **Rectangle** patches. Center the left piece at X 0.43 and the right at 0.565. Give both Y 0.5, Width 0.14 and Height 0.055. Pick two different colors.
2. Connect the right piece to **Transform**. Connect a **Number** to **Multiply A** and set **B** to −48. Wire the result to **Transform Angle**. As Number goes from 0 to 1, the loose end lifts.
3. Connect the left piece to **Blend Base**, the transformed tip to **Blend Layer** and **Blend Image** to **Render Image**. Keep the background outside the actor.
4. Right-click Number’s free **Value** input and publish it as **Peek**. Publish the Blend’s **Image** output as **Art**. Save the composition as **peek.flux**. That file is your character patch.

[Open the seven-patch example](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/peek.flux) or [follow the wiring guide](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/guide.md). On GitHub choose **Download raw file** for a Flux file.

**Cast the character in a new scene**

1. Add a **Stage** and choose **Load .flux…**. Select **peek.flux**. Give a **Blend** a **Gradient** for its Base. Wire **Stage Art → Transform Image → Blend Layer**, then connect **Blend Image → Render Image**. Use **Art** to keep the background transparent.
2. Set **Peek** to 0, wait, then raise it to 1. Duplicate the Stage, move the copy aside with its own Transform and blend it over the first. Let the second strip answer a beat late. Each copy has its own controls.
3. Try the same wiring with Mark from the cast below. Raise **Look** to 0.85. Lower it, then raise **Bow**. The opposite corner takes a bow. To borrow a performer from the film itself, select its Stage in Editor and choose **Export scene…**.

**Choose from 38 character patches**

[Try the gestures in the Character library](https://revivission.github.io/flux-community/characters/). Each library patch has an optional Voice input. For the original silent Stages used in this film, pick a name below and choose **Download raw file** on GitHub. For a scene with two actors, try giving the director’s pencil a question and letting the boot tap out the answer.

**On the boards** · [Mark](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/mark/mark.flux) · [The red sneaker](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/sneaker/sneaker.flux)

**The Callback** · [The sweater](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/sweater/sweater.flux) · [Paper fan](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/fan/fan.flux) · [Desk lamp](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/lamp/lamp.flux) · [Rotary phone](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/phone/phone.flux) · [Pocket accordion](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/accordion/accordion.flux) · [Kettle](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/kettle/kettle.flux) · [Camera](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/camera/camera.flux) · [Toaster](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/toaster/toaster.flux) · [Director’s pencil](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/director/director.flux)

**Lucky’s band** · [Fiddle](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/fiddle/fiddle.flux) · [Concert accordion](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/concert-accordion/concert-accordion.flux) · [Guitar](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/guitar/guitar.flux) · [Double bass](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/bass/bass.flux) · [Boot](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/boot/boot.flux)

**From the stories** · [Wick](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/wick/wick.flux) · [Spark](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/spark/spark.flux) · [Midnight express](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/express/express.flux) · [Knitter](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/knitter/knitter.flux) · [The reader](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/reader/reader.flux) · [Answering cup](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/cup/cup.flux) · [The Mimic](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/mimic/mimic.flux) · [Midnight dove](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/dove/dove.flux) · [The Raven](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/raven/raven.flux) · [Conductor](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/conductor/conductor.flux) · [Cutter](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/cutter/cutter.flux) · [Last Light](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/lighthouse/lighthouse.flux) · [Gold marble](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/marble/marble.flux)

**The commercials** · [Shift Double](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/clerk/clerk.flux) · [Otto](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/otto/otto.flux) · [Dust bunny](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/bunny/bunny.flux) · [FloorMate](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/vacuum/vacuum.flux) · [Counting sheep](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/sheep/sheep.flux) · [Megaphone tiger](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/tiger/tiger.flux) · [The shelter](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/billboard/billboard.flux) · [The finalist](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/finalist/finalist.flux) · [Chorus ticket](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/cast/ticket/ticket.flux)

[See all 38 portraits and try the six-second rehearsals](https://github.com/revivission/flux-community/blob/e7a316da502643f4f889f7f779bb0ee0b70f4530/demos/character-stages/README.md). **Find and share character patches** at [Flux Community](https://revivission.github.io/flux-community/).

## Change one thing

1. In the audition, play once with **Ride** at 1. Press **⌘R** and set **Ride** to 0 before 22 seconds.
2. Watch at 26 seconds. Mark and the sweater stay on the left. The same voice, telephone and five musicians sound at exactly the same times. **Ride** belongs to the film. It moves both actors across the boards together.
3. Press **⌘R** to restore the crossing.

## Make it yours

Give Mark a scene partner. Can the sleeve and a single corner of tape pass a secret without making a sound?

## Repeat the check

Pause with **⌘P**, rewind with **⌘R** and wait five seconds before resuming. Listen for the two pencil taps near the start and the phone around 18 seconds. The [test case](regression.json) records the two renders and the exact downloads.

**Credits and reuse** · Revivission Studio made the film with AI assistance. The Callback and Range supplied the Zonos stock voice performances of Imogen, Jett and Thaddeus. Lucky’s plays Astra’s original waltz *The Stair That Sings*. Mark started as an OpenAI ImageGen concept sketch. Flux draws him live. See **Help → Sample License** in Flux for performing, editing and sharing remixes. Keep the music and illustrations in your production. Do not redistribute the embedded parts as a standalone sample library.
