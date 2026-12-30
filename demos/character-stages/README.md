# Mark hits his mark

**A ten-second silent film and a cast you can direct** · [Open the film in Editor](https://github.com/revivission/flux-community/releases/download/library-2/character-stages.flux) · [Play the film in Player](https://github.com/revivission/flux-community/releases/download/library-2/character-stages.fluxpack) · [Make a character from base patches](guide.md)

A nervous sneaker misses the yellow X. The X has a plan.

![One corner of a yellow cross peels off the floor toward a red sneaker.](preview.jpg)

Flux 1.8 beta 3, build 29 for Mac. All files work offline and are silent. No camera, microphone, plugins or accounts required. The stage light comes up quickly. Some exercises include moving lights.

## First play

Open the film, press **⌘R** and watch the corner farthest from the shoe. **⌘P** pauses or resumes. Watch the first time before trying the sliders.

## Change one thing

Restart, then take **Bow size** from 1 to 0 before the eight-second mark. The entrance and the crossing stay the same. Watch what happens at 8.8 seconds. Press **⌘R** to restore the starting performance. Try **Hesitation** at 0 to take away the struggle with the floor.

## Make it yours

[Give two copies different expressions in Editor](https://github.com/revivission/flux-community/releases/download/library-2/duet.flux) or [try it in Player](https://github.com/revivission/flux-community/releases/download/library-2/duet.fluxpack). Raise **Left look** from 0.67 to 1. Only the left copy should change. Bring it back down and let the right one answer.

Pick any actor below. The three files serve different purposes.

- **Stage** is the actor alone. Add a Stage in Editor, choose **Load .flux…** and use **Art** as the transparent output. Connect number controls between 0 and 1. [Follow the wiring](guide.md).
- **Practice** is an editable six-second exercise. Set **Perform** to 0 to pose by hand. Set it back to 1 to return to the loop. In Edit, double-click the named Stage to see the patches.
- **Player** opens the same exercise in Flux Player. For a first experiment, make the sweater volunteer, or have the phone answer before speaking.

## Credits and reuse

Revivission Studio created these studies with AI assistance. Mark and Pico began as OpenAI ImageGen concept sketches. Flux draws both performers live. The film uses original illustrated floor and shoe textures. The instruments use original component drawings. Several story and commercial roles are new patch interpretations of earlier studio work. The black bird is our own design for a reading of Edgar Allan Poe. No recordings or movie excerpts are included.

See **Help → Sample License** in Flux for remix and sharing terms. You can perform the samples, edit them and share new work including editable projects under those terms. The license excludes repackaging sample assets for resale as a standalone stock library.

The build 29 Editor CLI inspected the actor graphs and rendered the exercises. Each performer responded to independent control tests. The film ran in Player and the two-copy exercise ran in Editor. Other exercises were checked offline. Earlier versions and live playback of each individual pack are unverified. [Share a performance](https://github.com/revivission/flux-community/discussions) or [report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml).

## On the boards

[Try Pico Farad](https://revivission.github.io/flux-community/characters/#actor-pico) beside [Mark](https://revivission.github.io/flux-community/characters/#actor-mark). Bring **Perform** down to 0, raise **Charge** and then try **Release**. For speech, download the library patch and connect **Voice** with **Flash** at 0.

Pico’s six-second rehearsal and all six gestures matched in offline checks with the Flux Editor and Player 1.8 beta 5 command-line tools (build 31). A test tone lit the filament, then it settled back to rest. With **Voice** disconnected, the picture matched the original. **Through** preserved the stereo signal.

| Actor | Try this | Files |
| --- | --- | --- |
| ![Mark](cast/mark/preview.jpg) <br> **Mark** <br> Mark hits his mark | A shy stage mark wants everyone to land in exactly the right spot.<br><br>**Look** · Raise the leading tip to listen. **Snag** · Hold the two trailing ends back. **Bound** · Arch both strips off the floor. **Bow** · Lift the free end for a bow. | [Stage](cast/mark/mark.flux) · [Practice](cast/mark/mark-practice.flux) · [Player](cast/mark/mark-practice.fluxpack) |
| ![Pico Farad](cast/pico/preview.jpg) <br> **Pico Farad** <br> Standing Ovation | A Flux capacitor tries to save every clap for the curtain call. One always gets away.<br><br>**Flash** · Light the filament and lift the lid on a syllable. **Gaze** · Look down toward the little mark. **Lean** · Tip the whole can toward a friend. **Tap** · Lift the toe of the copper lead. **Charge** · Fill the glass with applause. **Release** · Let the claps escape in a spray of sparks. | [Stage](cast/pico/pico.flux) · [Practice](cast/pico/pico-practice.flux) · [Player](cast/pico/pico-practice.fluxpack) |
| ![The red sneaker](cast/sneaker/preview.jpg) <br> **The red sneaker** <br> Mark hits his mark | Land a little short and take one nervous half step.<br><br>**Step** · Lift off the floor. **Rock** · Shift weight toward the toe. | [Stage](cast/sneaker/sneaker.flux) · [Practice](cast/sneaker/sneaker-practice.flux) · [Player](cast/sneaker/sneaker-practice.fluxpack) |

## The Callback

| Actor | Try this | Files |
| --- | --- | --- |
| ![The sweater](cast/sweater/preview.jpg) <br> **The sweater** <br> The Callback | He hears eight objections and assumes they are votes for his solo.<br><br>**Collar** · Open the ribbed collar. **Volunteer** · Offer the long sleeve. | [Stage](cast/sweater/sweater.flux) · [Practice](cast/sweater/sweater-practice.flux) · [Player](cast/sweater/sweater-practice.fluxpack) |
| ![Paper fan](cast/fan/preview.jpg) <br> **Paper fan** <br> The Callback | Wait for the question to end, then open with a snap.<br><br>**Spread** · Open the pleats. **Fold** · Tuck the paper away. | [Stage](cast/fan/fan.flux) · [Practice](cast/fan/fan-practice.flux) · [Player](cast/fan/fan-practice.fluxpack) |
| ![Desk lamp](cast/lamp/preview.jpg) <br> **Desk lamp** <br> The Callback | Try to join the conversation just before someone interrupts.<br><br>**Beam** · Spread the pool of light. **Duck** · Fold the arm and hide the light. | [Stage](cast/lamp/lamp.flux) · [Practice](cast/lamp/lamp-practice.flux) · [Player](cast/lamp/lamp-practice.fluxpack) |
| ![Rotary phone](cast/phone/preview.jpg) <br> **Rotary phone** <br> The Callback | Pick up, hesitate and speak without hanging up.<br><br>**Speak** · Tip the handset on each syllable. **Answer** · Lift the receiver clear of the cradle. | [Stage](cast/phone/phone.flux) · [Practice](cast/phone/phone-practice.flux) · [Player](cast/phone/phone-practice.fluxpack) |
| ![Pocket accordion](cast/accordion/preview.jpg) <br> **Pocket accordion** <br> The Callback | Give a small answer that grows much too big.<br><br>**Breath** · Pull the two ends apart. **Lean** · Tip the body toward the next speaker. | [Stage](cast/accordion/accordion.flux) · [Practice](cast/accordion/accordion-practice.flux) · [Player](cast/accordion/accordion-practice.fluxpack) |
| ![Kettle](cast/kettle/preview.jpg) <br> **Kettle** <br> The Callback | Hold back until the soloist runs out of breath.<br><br>**Steam** · Let a curling jet escape. **Lean** · Tip the body toward the next speaker. | [Stage](cast/kettle/kettle.flux) · [Practice](cast/kettle/kettle-practice.flux) · [Player](cast/kettle/kettle-practice.fluxpack) |
| ![Camera](cast/camera/preview.jpg) <br> **Camera** <br> The Callback | Let the subject know the camera has seen everything.<br><br>**Iris** · Open the lens iris. **Lean** · Tip the body toward the next speaker. | [Stage](cast/camera/camera.flux) · [Practice](cast/camera/camera-practice.flux) · [Player](cast/camera/camera-practice.fluxpack) |
| ![Toaster](cast/toaster/preview.jpg) <br> **Toaster** <br> The Callback | Give the second slice time to catch up.<br><br>**Pop** · Throw up the two slices. **Lean** · Tip the body toward the next speaker. | [Stage](cast/toaster/toaster.flux) · [Practice](cast/toaster/toaster-practice.flux) · [Player](cast/toaster/toaster-practice.fluxpack) |
| ![Director’s pencil](cast/director/preview.jpg) <br> **Director’s pencil** <br> The Callback | Get a noisy room to listen with two taps.<br><br>**Cue** · Point to the next speaker. **Tap** · Bring the pencil down. | [Stage](cast/director/director.flux) · [Practice](cast/director/director-practice.flux) · [Player](cast/director/director-practice.fluxpack) |

## Lucky’s band

| Actor | Try this | Files |
| --- | --- | --- |
| ![Fiddle](cast/fiddle/preview.jpg) <br> **Fiddle** <br> Lucky’s | Listen with the bow up, then answer in one long stroke.<br><br>**Stroke** · Draw along the bow axis. **Set** · Lower the hair onto the strings. | [Stage](cast/fiddle/fiddle.flux) · [Practice](cast/fiddle/fiddle-practice.flux) · [Player](cast/fiddle/fiddle-practice.fluxpack) |
| ![Concert accordion](cast/concert-accordion/preview.jpg) <br> **Concert accordion** <br> Lucky’s | Take a breath and play a short reply.<br><br>**Draw** · Expand the twelve folds. **Key** · Light the key under the finger. | [Stage](cast/concert-accordion/concert-accordion.flux) · [Practice](cast/concert-accordion/concert-accordion-practice.flux) · [Player](cast/concert-accordion/concert-accordion-practice.fluxpack) |
| ![Guitar](cast/guitar/preview.jpg) <br> **Guitar** <br> Lucky’s | Turn toward the bass before returning the rhythm.<br><br>**Pluck** · Deflect six strings. **Listen** · Turn about the base. | [Stage](cast/guitar/guitar.flux) · [Practice](cast/guitar/guitar-practice.flux) · [Player](cast/guitar/guitar-practice.fluxpack) |
| ![Double bass](cast/bass/preview.jpg) <br> **Double bass** <br> Lucky’s | Wait a moment after the guitar, then lean in.<br><br>**Pluck** · Pull the strings apart. **Listen** · Lean over the spike. | [Stage](cast/bass/bass.flux) · [Practice](cast/bass/bass-practice.flux) · [Player](cast/bass/bass-practice.fluxpack) |
| ![Boot](cast/boot/preview.jpg) <br> **Boot** <br> Lucky’s | Keep the beat with a heel, a toe and a loose spur.<br><br>**Heel** · Lift the heel. **Toe** · Raise the toe. **Spur** · Spin the brass rowel. | [Stage](cast/boot/boot.flux) · [Practice](cast/boot/boot-practice.flux) · [Player](cast/boot/boot-practice.fluxpack) |

## From the stories

| Actor | Try this | Files |
| --- | --- | --- |
| ![Wick](cast/wick/preview.jpg) <br> **Wick** <br> The Last Spark of the Year | Hold the lantern still between the two flashes.<br><br>**Wings** · Spread the two pairs of wings. **Lantern** · Turn up the repair lamp. | [Stage](cast/wick/wick.flux) · [Practice](cast/wick/wick-practice.flux) · [Player](cast/wick/wick-practice.fluxpack) |
| ![Spark](cast/spark/preview.jpg) <br> **Spark** <br> The Last Spark of the Year | A moment of courage spends a little light.<br><br>**Flare** · Spend light in a burst. **Flutter** · Fan the sparks outward. | [Stage](cast/spark/spark.flux) · [Practice](cast/spark/spark-practice.flux) · [Player](cast/spark/spark-practice.fluxpack) |
| ![Midnight express](cast/express/preview.jpg) <br> **Midnight express** <br> Take the Lamp | Signal twice on the way home.<br><br>**Flash** · Flash the headlight. **Wheels** · Turn the connecting rods. | [Stage](cast/express/express.flux) · [Practice](cast/express/express-practice.flux) · [Player](cast/express/express-practice.fluxpack) |
| ![Knitter](cast/knitter/preview.jpg) <br> **Knitter** <br> Could You Hold This End? | Ask for a tiny length of wool.<br><br>**Knit** · Cross the needles. **Listen** · Tip the head toward an answer. | [Stage](cast/knitter/knitter.flux) · [Practice](cast/knitter/knitter-practice.flux) · [Player](cast/knitter/knitter-practice.fluxpack) |
| ![The reader](cast/reader/preview.jpg) <br> **The reader** <br> The Last Page | Hold the book open just long enough to let the lamp answer.<br><br>**Open** · Spread the two covers. **Ponder** · Tilt the reading glasses. | [Stage](cast/reader/reader.flux) · [Practice](cast/reader/reader-practice.flux) · [Player](cast/reader/reader-practice.fluxpack) |
| ![Answering cup](cast/cup/preview.jpg) <br> **Answering cup** <br> Could You Hold This End? | Send a pulse across a table or across a light year.<br><br>**Ripple** · Carry the reply across the coffee. **Turn** · Rotate the handle to a partner. | [Stage](cast/cup/cup.flux) · [Practice](cast/cup/cup-practice.flux) · [Player](cast/cup/cup-practice.fluxpack) |
| ![The Mimic](cast/mimic/preview.jpg) <br> **The Mimic** <br> One More Touch | Wait for a human curve and answer with a smaller one.<br><br>**Reach** · Grow the amber curve. **Reply** · Extend a turquoise response. | [Stage](cast/mimic/mimic.flux) · [Practice](cast/mimic/mimic-practice.flux) · [Player](cast/mimic/mimic-practice.fluxpack) |
| ![Midnight dove](cast/dove/preview.jpg) <br> **Midnight dove** <br> A Light in Every Window | Lead the downstroke with the shoulder.<br><br>**Flap** · Unfold six feathers. **Call** · Open the bill. | [Stage](cast/dove/dove.flux) · [Practice](cast/dove/dove-practice.flux) · [Player](cast/dove/dove-practice.fluxpack) |
| ![The Raven](cast/raven/preview.jpg) <br> **The Raven** <br> The Raven | Let the silence before the reply grow longer each time.<br><br>**Call** · Lower the beak. **Flap** · Lift the folded wing. | [Stage](cast/raven/raven.flux) · [Practice](cast/raven/raven-practice.flux) · [Player](cast/raven/raven-practice.fluxpack) |
| ![Conductor](cast/conductor/preview.jpg) <br> **Conductor** <br> A Light in Every Window | Cue one bank of lights before bringing in the other.<br><br>**Beat** · Give the downbeat. **Invite** · Bring in the left side. | [Stage](cast/conductor/conductor.flux) · [Practice](cast/conductor/conductor-practice.flux) · [Player](cast/conductor/conductor-practice.fluxpack) |
| ![Cutter](cast/cutter/preview.jpg) <br> **Cutter** <br> Six More Minutes | Let the wind fill the sail just before the boat heels.<br><br>**Wind** · Fill the sail. **Heel** · Lean into the crossing. | [Stage](cast/cutter/cutter.flux) · [Practice](cast/cutter/cutter-practice.flux) · [Player](cast/cutter/cutter-practice.fluxpack) |
| ![Last Light](cast/lighthouse/preview.jpg) <br> **Last Light** <br> Six More Minutes | Search once, then hold the light on the little cutter.<br><br>**Aim** · Sweep the coast. **Glow** · Raise the lamp. | [Stage](cast/lighthouse/lighthouse.flux) · [Practice](cast/lighthouse/lighthouse-practice.flux) · [Player](cast/lighthouse/lighthouse-practice.fluxpack) |
| ![Gold marble](cast/marble/preview.jpg) <br> **Gold marble** <br> The 60 MPH Marble | Let the last bounce be the smallest.<br><br>**Bounce** · Raise the marble above its shadow. **Roll** · Turn the spiral inside the glass. | [Stage](cast/marble/marble.flux) · [Practice](cast/marble/marble-practice.flux) · [Player](cast/marble/marble-practice.fluxpack) |

## The commercials

| Actor | Try this | Files |
| --- | --- | --- |
| ![Shift Double](cast/clerk/preview.jpg) <br> **Shift Double** <br> Shift Double | Smile through the promotion. Wait for the crown.<br><br>**Grin** · Open the pixel smile. **Promote** · Lower the crown onto the monitor. | [Stage](cast/clerk/clerk.flux) · [Practice](cast/clerk/clerk-practice.flux) · [Player](cast/clerk/clerk-practice.fluxpack) |
| ![Otto](cast/otto/preview.jpg) <br> **Otto** <br> Yestermart | Shake off the surf and wait for someone to throw the ball again.<br><br>**Ears** · Let both ears fly. **Pant** · Let the tongue hang out. | [Stage](cast/otto/otto.flux) · [Practice](cast/otto/otto-practice.flux) · [Player](cast/otto/otto-practice.fluxpack) |
| ![Dust bunny](cast/bunny/preview.jpg) <br> **Dust bunny** <br> FloorMate | Wind up the key, then listen for the motor.<br><br>**Ears** · Spread the ears. **Wind** · Turn the brass key. | [Stage](cast/bunny/bunny.flux) · [Practice](cast/bunny/bunny-practice.flux) · [Player](cast/bunny/bunny-practice.fluxpack) |
| ![FloorMate](cast/vacuum/preview.jpg) <br> **FloorMate** <br> FloorMate | Stop the brush just before the kiss.<br><br>**Brush** · Turn the sweeping bristles. **Gaze** · Follow the bunny. | [Stage](cast/vacuum/vacuum.flux) · [Practice](cast/vacuum/vacuum-practice.flux) · [Player](cast/vacuum/vacuum-practice.fluxpack) |
| ![Counting sheep](cast/sheep/preview.jpg) <br> **Counting sheep** <br> NightLease | Lift the hooves, sail over the fence and try to stay awake.<br><br>**Jump** · Tuck the feet and rise. **Doze** · Close both eyelids. | [Stage](cast/sheep/sheep.flux) · [Practice](cast/sheep/sheep-practice.flux) · [Player](cast/sheep/sheep-practice.fluxpack) |
| ![Megaphone tiger](cast/tiger/preview.jpg) <br> **Megaphone tiger** <br> House spot | Start with a whisper, then fill the whole theater.<br><br>**Roar** · Open the jaw. **Volume** · Send a pulse each way. | [Stage](cast/tiger/tiger.flux) · [Practice](cast/tiger/tiger-practice.flux) · [Player](cast/tiger/tiger-practice.fluxpack) |
| ![The shelter](cast/billboard/preview.jpg) <br> **The shelter** <br> Please Remain a Customer | Spend the last few seconds remembering the old route.<br><br>**Reveal** · Lower the screen to reveal the bus stop. **Bid** · Collect the amber seconds. | [Stage](cast/billboard/billboard.flux) · [Practice](cast/billboard/billboard-practice.flux) · [Player](cast/billboard/billboard-practice.fluxpack) |
| ![The finalist](cast/finalist/preview.jpg) <br> **The finalist** <br> The Last Human | The pulse stops when someone pulls the plug.<br><br>**Heartbeat** · Light the chest monitor. **Unplug** · Slide the plug out. | [Stage](cast/finalist/finalist.flux) · [Practice](cast/finalist/finalist-practice.flux) · [Player](cast/finalist/finalist-practice.fluxpack) |
| ![Chorus ticket](cast/ticket/preview.jpg) <br> **Chorus ticket** <br> HOLD! The Musical | Tip the hat on the first beat and kick on the next.<br><br>**Kick** · Throw one shoe to the side. **Tip** · Take off the top hat. | [Stage](cast/ticket/ticket.flux) · [Practice](cast/ticket/ticket-practice.flux) · [Player](cast/ticket/ticket-practice.fluxpack) |
