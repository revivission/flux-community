# We built a Mac app to practice shipping one

*How we worked with Codex to turn a pulsing circle into Revivission Flux, a creative instrument for the Mac.*

About 50 seconds into the rough cut of our introduction to Flux, a friend turns around on a beach.

We have two photographs of her. In the first, she’s looking out to sea. In the second, she’s just spotted you.

Drop the photographs into a piece we built called Chrysalis. Slide a finger across the trackpad and the first picture starts to come apart. Keep going and the pieces find their places in the second photograph.

Here’s the part we like. You get to decide how long it takes her to recognize you.

You can rush through the turn, hesitate halfway, or go almost to the end and back up a little. You can reach in with a second finger and stir the whole thing up. When you get a take you like, you can turn it into a little looping sticker and send it to her.

That’s a fairly elaborate way to say hello. We built an entire Mac app so we could do things like that.

## We wanted a dress rehearsal

We had a practical reason, too. We’re building several apps, and we’d like to know what it takes to get one off our Macs and onto somebody else’s before they’re all ready at once.

We gave ourselves three goals.

**Go all the way through a release.** Build an app, document it, package it, release it, tell people about it and give them somewhere to ask questions. Find out which parts we could carry over to the other apps.

**Make something we’d want to use.** We wanted to make interesting visual content that didn’t look AI-generated, for the simple reason that we’d be making it ourselves. We wanted other people to be able to make things we hadn’t thought of.

**Give our agents a creative tool, too.** If we needed a set of images for an article, for instance, could an agent use the same software we used to make them? Could we ask for one specific change without having to start over?

Those last two goals might sound a little odd together. We were already using AI to help write the software. Why go to all that trouble to make pictures when we could ask an image model to make them?

Think about the photographs. We already have the pictures we want. What we want to work on is the time *between* them.

## How Flux got its name

The project folder on our Mac is still called `Quartz Composer Clone`.

Our first question for Codex was how we might go about building one. What we missed about Apple’s Quartz Composer was the pleasure of wiring things together and seeing what happened. Take something that changes over time, connect it to something you can see, and watch. Unplug the cable and put it somewhere else.

Codex proposed a native Mac app and sketched out the first set of building blocks, called patches. We asked it to get 15 of them working, using Swift for the editor and Metal to draw the results in real time. We threw in one more request. Could it come up with a more modern name under our Revivission brand?

> **Codex** — “I’d call it **Revivission Flux**.”

A few minutes later we asked if Codex had enough to take on the proof of concept as a goal. We added one instruction.

> **Us** — “if you get stuck, stop and diagnose and wait for me.”

That was pretty much our working arrangement. We’d agree on what we wanted to be able to do at the end of a build. Codex would write the code, run tests and investigate problems on the Mac.

The first build let us wire those 15 patches together, save a composition and reopen it with the settings and cables intact. Once we had work worth keeping, we wanted to be a little careful about how we launched the next build.

We asked Codex to write itself a script. Now the Run button in Codex builds Flux, bundles the examples, signs the app for local use and launches it. There’s a small courtesy built into that script. If the previous copy of Flux is waiting for us to decide whether to save a composition, the build stops.

We also gave the preview build its own identity on the Mac. That way we could leave a piece running in one copy while we tried a change in another. When the app you’re building is also the tool you’re using to make things, it’s surprisingly important to be able to leave it alone.

One of the first things we made was Afterglow.

## We asked Codex to teach us to use the app

> **Us** — “walk me through afterglow”

Codex drew a diagram of Afterglow’s seven patches and explained what traveled down each cable.

![Afterglow, a glowing circle against a shifting field of color](Afterglow.png)

*Afterglow. The cable worth following is the one that controls the radius of the circle.*

An oscillator produces a number that rises and falls. Wire that number to the radius of a circle and the circle breathes. Speed up the oscillator and the circle pulses faster.

Now imagine putting a microphone at the other end of that cable.

In Afterglow II, you can let the sound in the room expand the orb. By Afterglow III, we’d wrapped the original composition around a rotating 3D sculpture. You can still go back and play with the circle.

![Afterglow III with the original composition on a rotating surface](Afterglow%20III.png)

*Afterglow III. We got to keep the work we’d done on the first one.*

Once we understood what was traveling down the cables, we wanted to know what else we could plug into them.

> **Us** — “One idea that I'd like to toy with is allowing for one visualization to provide input to the next in a chain reaction. Not sure how that would look, but I think it could get interesting.”

> **Codex** — “My first idea is to let one visualization pass its image, a measured value like brightness, or a trigger to the next.”

Think of what that gives you. Put the first picture *in* the second one. Let the brightness of the first picture control how fast the second one moves. Or wait for a flash in the first picture to set something off in the second.

For version 0.2, Codex proposed building an example called Chain Reaction. Changing the first scene had to visibly change the next two. Our earlier files still had to open.

Then we got this progress update.

> **Codex** — “The first chain test caught a real issue. Brightness from the first scene could set off the last stage even with the middle trigger disconnected.”

We could have watched all three scenes light up in order and been perfectly happy with the demo. We’d have been wrong about why it worked.

Codex adjusted the example and ran the test again with the cable removed. This time the chain broke where it was supposed to.

**Pull the cable** is a test we want to remember. When we ask an agent to build something, we tend to describe what we expect to see when it works. It’s worth spending another sentence on what should stop working if you take a particular piece away.

There was another wrinkle. The test passed, the app was running and the Mac was locked. Codex could verify the signature and check that all eight examples were in the bundle. It couldn’t get at the window. It stopped and told us what was left to check.

> **Us** — “Mac is unlocked. Go ahead and resume the Flux 0.2 goal.”

Once back in, Codex inspected the three live previews, duplicated two of the scenes, verified that their cables came along and used Undo to put everything back. That distinction between what it could verify in code and what it had actually tried in the app became important again when we got to cameras, audio and projectors.

## “What would you recommend we tackle for Flux 0.5?”

Change the version number and you’ll find that question all over our conversation.

We’d ask Codex to look at what we had and make a recommendation. It would often come back with a name for the release, a description of what you’d be able to do with it, a handful of examples and a list of stretch goals. We’d pick up on something, add an idea of our own or ask it to explain a term we’d just agreed to put in our software.

One entire message from us was “what is a stage?”

When Codex explained that we could put a whole composition inside a patch, it used Afterglow to show us how. That led straight to a useful question. If we put the circle inside a box, how do we still reach the knob that changes its speed? In 0.3 we added *published ports*. We could choose which controls and signals would be available on the outside of the box.

By 0.4 we could perform a piece with live controls. For 0.5 Codex suggested imagining ourselves in front of a projector, performing for an hour without touching the patch editor. That was a much easier proposal to evaluate than a list of improvements to the editor. We said yes to Show Mode and asked it to try recording as a stretch goal.

That’s how we got our first recording of a Flux show.

We should probably confess that we got into the habit of saying yes to *all* the stretch goals. It was fun to see how far we could go. It also meant that the next time we sat down with Flux we sometimes needed a guided tour of our own app.

## How a four-person game got us a theremin

Version 0.6 brought live video into Flux. For 0.7, Codex proposed Particles & Fields. Imagine waving a hand in front of the camera and scattering thousands of particles.

We had another input device in mind. We were working on a four-person game in which each player got a corner of the same trackpad. Almost every time we sat down to work on Flux we’d have a trackpad handy. Could we use all four corners here, too?

Codex added a four-player piece called Pulse Rally to the goal. While it was working on that release, we interrupted with another question.

> **Us** — “can audio be an output?”

We’d been using sound to make graphics move. Now we were picturing four people drumming on a trackpad. Or somebody playing a theremin.

For once, we managed to leave something for the next release. We asked Codex to add the idea to the end of the current plan. Underneath the four items for Particles & Fields, three unchecked boxes appeared.

- Audio output
- Four-player drum circle
- Trackpad theremin

The order mattered. We already had a way to tell whose finger was in which corner. We needed a way to play sound that would keep time even when the graphics slowed down. Once we had that, the same finger could trigger a drum hit and a burst of light.

When we asked for its 0.8 recommendation, we included those three items in the question. Codex proposed Sound & Motion. We picked the drum circle and theremin as the first two pieces to build. They became Bonfire and Aether.

It was easy to interrupt Codex with an idea. The useful extra step was deciding, right then, whether the idea belonged in the current build, in the next one or somewhere we could find it later.

## We had a butterfly to deal with

By 0.9 we had a long list of simulations we wanted the graphics engine to handle. The first line of the plan told us where to start. “Build Mercury and Chrysalis first.”

In Mercury, you drag across a wing and the photograph ripples like liquid metal. You lift your finger. How far should the disturbance travel? How much of the wing should you still be able to see in the reflection? How long should it take to settle?

In Chrysalis, we gave each of 138,000 particles a home in two different images. The particles steer around their neighbors as they travel between homes. That’s what gives you something to stir when you stop halfway between the flower and the butterfly.

![Chrysalis rendered in Flux](Chrysalis.png)

*Chrysalis ships with a lotus and a butterfly. Drop in two photographs of your own and the same rules apply.*

A benchmark could tell us how long it took to draw those particles. It couldn’t tell us whether we’d left you enough time to enjoy the mess you’d made halfway across the trackpad.

For that, we’d have to hand somebody the Mac.

## Getting the editor out of the way

Imagine handing somebody a Mac and asking them to play a musical instrument. The screen is covered in boxes, cables and numbers. Somewhere in there is the control that makes the sound louder.

We’d made a terrific screen for the person who put the instrument together.

We needed another one for the person about to play it.

Those published ports from 0.3 came in handy. You could give somebody a knob labeled *Trail* and leave the wiring inside the Stage. With Play Mode in 1.0, you could also decide where the knob went, which other controls belonged next to it and what instructions the player would see.

We made Play Mode the first screen in both apps.

Yes, by then there were two apps.

The Editor lets you take the instrument apart. Press Command-E and you can follow the cables all the way back to the oscillator. Flux Player lets you hand someone the instrument, complete with its media, controls and presets, in a single file they can play on another Mac.

One of our favorite ways to explain why we needed Player is a piece called Supernova. Four people each take a corner. As they hold their corners, a star charges up. It takes all four to ignite it.

![Supernova, a star charged by four players](Supernova.png)

*Supernova. There’s also a Solo setting for the days when you’re three friends short.*

Think about the instructions you’d give the fourth person while the other three are waiting.

“Hold that corner.”

That was a useful design brief.

## We asked for a walkthrough and got a better app

Our first question for Codex about using Chrysalis was pretty ordinary. How do we put our own pictures in it?

We were looking at the cue list, the setlist for a show. Its Edit button let us change when and how Chrysalis came onstage. To change the actual pictures, Codex explained, we needed to open the composition in the Editor and find the two image loaders.

Remember how pleased we were about getting the editor out of the way?

The walkthrough also showed us what was moving the particles from one picture to the other. It was our old friend the oscillator. We asked to take over that job.

> **Us** — “One finger controls the transformation between the two images and a second finger can disturb the particles.”

About twenty minutes later we came back to the original question.

> **Us** — “Can we make it easier to use my own images in Chrysalis? Maybe let me drag and drop the two images directly into Play Mode?”

Then it occurred to us that Chrysalis would make a great GIF. We asked for animated GIF and sticker export. Once we had it, we asked why we couldn’t do that with every visualization in Play Mode.

The first test across the whole library turned up a blank sticker in a piece called Recursion. Codex found that the capture could finish before the movie inside Recursion had decoded its first frame. It made the capture wait for that image and ran the library checks again.

Here’s an exercise we’d recommend. Ask Codex to explain how to do something in the app you’re building. Read the answer as if you’re about to send it to a customer. Which sentence would you most like to delete?

For Chrysalis, it was the one about opening the Editor.

## Can we keep that take?

Say you’ve drawn a few lines of light in a piece called Palimpsest. You like the way the first line bends as you draw the second. Now you want to see what happens if you pull the whole thing into a vortex.

In 1.1 we added a way to record a short performance and send the loop to another piece. You could try the vortex as many times as you liked without having to get that second stroke just right again.

After 1.1 we changed the question we’d been asking at the end of each build.

> **Us** — “before we continue, what tech debt should we pay down first?”

> **Codex** — “I’ll review the current code and test results, then rank the debt by what’s most likely to interrupt a performance, lose work, or slow down the next release.”

We liked that order. Say you’ve finally got that second stroke just right. What happens if you close the window while Flux is still saving those four seconds?

We spent the next two releases on questions like that. We called them Foundations and Engine Room. They’d make terrible trailers.

If you close the window during a save, Flux now waits for the write to finish. If the drive fills up, you can free some space and retry while the take is still in memory. If you send a recording to another composition, the result opens as an unsaved draft. You have to give it a home before it can replace anything.

Then there was the matter of sound. A busy graphics card can make a picture late. We didn’t want it to decide where the music ended.

We separated the job of collecting recorded stereo audio from the job of updating the display. When you stop a recording, Flux marks the end of the audio before it waits for the last pictures to finish. One of our automated tests now goes a full second without a single display update and checks the audio.

That’s an oddly satisfying test for a graphics app. For one second the screen can do absolutely nothing and we can still learn something important about whether the app works.

We also tested the math for eight hours of frame timing. We still owed ourselves an overnight run with the actual gear before we could recommend leaving Flux running at a venue.

## Back to that chain reaction

Once we could save a gesture and send it to another piece, we wanted to skip the recording step and play the whole chain live.

In 1.2 we brought the chain reaction from 0.2 into Play Mode. You could build and rearrange a chain, or *cascade*, while you played. Alchemy takes the swarm from Chrysalis, runs it through the liquid surface in Mercury, twists it in Vortex and feeds it to Shatter.

The best part of Alchemy is a control called *Heat*.

Turn it up and the surface gets more reflective. The twist gets stronger. The broken glass takes longer to put itself back together.

There’s no thermometer in there. Somebody had to decide what hotter glass ought to look like in this particular imaginary world. We liked the idea that it would stay broken longer.

## What can an agent do with a tool built for fingers?

One of the more useful things we built for our agents started life as a test for Show Mode.

Remember the hour-long show Codex proposed back in 0.5? We gave the performer two decks, each running a different composition. You can have one up on a projector while you get the next one ready, then move a fader to take the audience from one to the other.

Partway across, you get a picture that belongs to neither composition on its own.

![The two decks mixed during a transition in the Continuum show](Crossfade.png)

*Continuum, partway through a transition. The fader is 46 percent of the way across.*

How do we know it’s exactly 46 percent? A few lines of Swift in our test suite put the fader there. The test opens the saved Continuum show and captures three shots, one at each end of the fader and the one you see above. For each shot it advances the show to a specific time and asks Flux’s Metal renderer for a PNG.

Turn on a setting when you run the test and those three frames become the illustrations in our guide.

That gives a coding agent working in our project a surprisingly useful starting point. It can run the same capture again. It can change the mix or the time. It can read the composition itself, because a Flux file is a JSON document describing the patches, their settings and the cables between them.

Suppose we’re laying out an article and the center image is a little too busy for the headline. Here’s the sort of request we have in mind.

> Keep the same two scenes. Hold the time fixed. Give us five versions of the transition, ten percentage points apart, so we can pick one for the cover.

An agent with the source code, developer tools and a Mac with Metal can adapt that test and save the settings alongside each render. The five cover images are a job we’d like to try. The three frames in the guide are already part of our documentation process.

## Where should the documentation live?

One thing we remembered about Quartz Composer was how hard it could be to find a good explanation of what to do with a patch. We were about to give people more than 150 of them.

> **Us** — “Can github pages do a good enough job? Or should we create a documentation site.”

> **Codex** — “I would absolutely build a dedicated documentation website for Flux and host it on GitHub Pages.”

Fair enough.

We wanted to link YouTube explainers to the relevant pages as we made them. Picking a domain name could wait. It became [the first ticket in our public backlog](https://github.com/revivission/flux-community/issues/1).

What sold us on Codex’s proposal was the automatically generated patch reference. Flux already knows which connections a patch accepts, what comes out the other side and what values to start with. Why type all that again?

Codex wrote a small program that reads the same patch catalog the Editor uses. Then it searched our saved compositions, right down to the patches tucked inside Stages, for examples of each one in use.

> **Codex** — “I found 33 gallery compositions covering 111 of the 152 patches. For the remaining 41, I’ll add smaller wiring examples so readers can still try them.”

We’d been measuring the size of our example library by counting the things we’d made. Try measuring it from the other direction. Pick a patch you don’t understand. Can you download something that uses it?

For more than a quarter of the patches, the answer was no.

Codex filled the gaps with small wiring examples and made the site build fail if a future patch turned up without one. Flux itself checked the cables in the lessons and reopened the saved compositions.

You can follow the connection in either direction. Start with the [Swarm reference](https://revivission.github.io/flux-community/generated/patches/swarm/) and find a piece that uses it. Or start with [Chrysalis](https://revivission.github.io/flux-community/generated/examples/chrysalis/) and find out what’s making the butterfly come apart.

We still have to write the part about stopping halfway between two photographs. You won’t find that in a list of inputs and outputs.

## Meanwhile, back in the other Codex conversation

We had two Codex conversations going. One was changing the app while the other was documenting it. A few minutes into the website build, Codex found uncommitted changes to the app and examples in the very folder where it was working.

> **Us** — “how do we safely work on documentation while continuing to code? I just want to make sure we do not stomp on our commits”

Codex moved the site into a separate Git worktree. That gave us two folders on the Mac, each with its own branch, build files and set of changes ready to commit.

Now we had to decide when to bring the latest app changes into the documentation. By the time we asked Codex to update the site for 1.1.2, the catalog had grown to 157 patches, with 37 compositions, seven shows and new things to explain about recording and recovering work. By 1.2 the app had 43 compositions.

A generated reference can be perfectly accurate about yesterday’s build.

## Why we were glad the site didn’t publish

> **Us** — “Can we make the documentation site and our backlog public while keeping the Flux source code private?”

We gave the site, examples, [discussions](https://github.com/revivission/flux-community/discussions) and [roadmap](https://revivission.github.io/flux-community/roadmap/) a separate public home called Flux Community. Codex published the first version there. Then we asked it to automate the trip from one repository to the other.

First we had to decide which files could make the trip. We reviewed the inputs to the site, right down to the contents of the downloadable examples. A changed file would stop publication until we reviewed it again. Only the built site would go into the public repository. The private project’s history would stay behind.

Then we set up a publishing credential and asked Codex to run the workflow. Was our source code still private?

It was. And the publishing credential could read it.

A stranger couldn’t see the project. The software we’d just put in charge of publishing things for strangers could.

The check stopped the job. It took a few tries and a replacement credential before we had both a successful publication and evidence that the publisher couldn’t read Flux.

Then we thought of the other apps.

> **Us** — “How do we verify that the publishing token only has access to flux-community and none of our other repositories?”

We installed a separate, read-only GitHub App so the workflow could check the publisher’s permissions across our organization. The answer we wanted was one repository, named Flux Community. If the check couldn’t get an answer, publication would wait.

For the 1.1.2 update, the audit passed, all 354 reviewed inputs matched and the link checker went through 217 pages. We had a repeatable way to update the [documentation site](https://revivission.github.io/flux-community/).

We’d started by asking Codex to protect one project. By the time we finished, the check covered the other apps we’d built Flux to practice shipping.

## A small celebration and a missing certificate

> **Us** — “before continuing, lets celebrate.”

That message came a little earlier, when we reached 1.0. We’d put our Apple Developer ID certificate on the Mac and wanted to sign what we’d built.

The first attempt failed.

The certificate was there. So was its matching private key. What the Mac couldn’t do was follow the chain of certificates all the way back to Apple. Codex identified the missing intermediate certificate, checked it against Apple’s copy and installed it. Then it signed the frameworks inside each app before signing the app itself.

At 1.1.2, both ZIPs passed verification after Codex unpacked them on our Mac. Then the build on GitHub failed.

The Mac running GitHub’s checks had a different version of Apple’s development tools. Codex fixed two compatibility issues, then hit a compiler timeout in a test that compared pixels. Codex broke the calculation into smaller steps, kept the same tolerance and ran the tests again. The hosted build passed.

By 1.2 we were looking at the front page of the project with fresh eyes. We’d written better introductions to some of the examples than we’d written for Flux itself.

> **Us** — “Our README is focused on the examples we are making, and not the underlying app(s).”

We asked Codex to keep the examples and put three things up front. What does Flux do? Which of the two apps do I want? Where do I get it?

For the release, Codex started with a fresh copy of the exact commit we’d pushed to GitHub. That detail matters when the folder you work in all day also contains experiments, preview builds and artwork for a movie.

Codex built and signed the Editor and Player, zipped them up, unpacked them and checked the signatures again. It compared all 43 compositions, eight shows and the bundled media with the checkpoint. Alongside the apps we put together six playable Flux Packs and a sticker made with Alchemy.

GitHub’s Mac checks and 176 local tests passed. After publication, Codex verified that the release pointed to the right commit and that the downloads matched our local files byte for byte.

## So, did we ship it?

About 29 hours separate the first proof-of-concept commit and the one that checked in the 1.2 download guide and revised video storyboard. That would make a pretty good headline. It leaves out the answer we got when Codex asked Gatekeeper to assess the two signed apps.

> Unnotarized Developer ID

Even if you got the download, macOS could block the app. And getting the download was a pretty big “if.”

**At the 1.2 checkpoint, the documentation was public. The signed apps were in a private GitHub release and still needed Apple notarization.**

We’d spent quite a bit of time making sure a stranger couldn’t get into the private repository. Then we’d put the downloads there.

It’s an awkward place to send someone at the end of a YouTube description.

## Five minutes to introduce Flux

For the introduction, we asked Codex to show a few things you could do with Flux, give us a couple of wow moments and leave viewers with a promise of tutorials to come. Codex suggested organizing the five minutes around three reactions.

> **Codex** — “Let's give viewers a progression from ‘That's beautiful’ to ‘I could make that’ to ‘I didn't know that was possible.’”

That helped settle a question we’d been wrestling with since Play Mode. When should somebody see the wiring?

Two minutes and forty seconds in.

By then you’ve watched a line of light drift after a finger lifts, heard a note climb as a hand moves to the right and seen those two pictures from the beach. We’ve brought back the flower from the opening and given you time to see the butterfly emerge.

Now we can show you one cable.

You’ve seen a finger move the particles from one home to the other. When we connect the oscillator and take the hand away, you know exactly what job it’s doing.

The last big moment belongs to Supernova. We go from one person with a trackpad to four friends with phones trying to light up the same star.

We asked for a narration script and a shot-by-shot storyboard. Codex came back with a little piece of software.

Open the storyboard and you can rehearse the five minutes against a clock. Switch views and you can look at all 48 shots with camera directions and sound cues, or read just the narration. We could see how long we were asking somebody to look at a flower before we even told them the name of the app.

Seventeen seconds, as it turned out.

## We needed to hear it

> **Us** — “Let's put together a rough cut using the storyboard images, a scratch voiceover and some music so we can get a feel for the pacing.”

The first cut mixed animation rendered in Flux and instrument sounds from Sonora with a score and scratch narration. AI-generated storyboard stills stood in for shots we’d need to film, including the people using the app. The swarm itself runs in Flux. You can open the composition and change how it moves.

About three minutes in, we ran into an unexpected editing problem. The voice service blocked a request to generate three lines of narration for Supernova. We asked why and never got a specific reason.

In the first cut those lines appeared as text. We talked about rewriting them and even starting the script over. For the second cut, Codex reworked the sequence around recordings we already had.

At 3:57 the narrator says, “Three are glowing.”

At 4:02, “The star’s waiting for one more.”

Then the narrator gets out of the way for 25 seconds.

We’d spent all that time wondering how to explain a four-person instrument. Once you’ve seen three corners light up, you know exactly where to look.

We kept the interactive storyboard with the project, saved the movie files separately and asked Codex for a thumbnail and YouTube copy.

## Show it, build it, play it

The introduction made a promise. If you saw something you wanted to make, we’d show you how.

We’d been talking about eventually doing a video for every example. We started by asking for a separate tutorial for each effect in the introduction. We gave Codex a target of five to twenty minutes, asked it to leave out the filler and suggested that anything over twenty minutes probably contained a second lesson.

Then we added the most useful constraint in the brief.

> **Us** — “For now, let's just do one.”

We picked Chrysalis. The first 20 seconds show you what you’re going to make. Then you start a new composition with the same two images that come with Flux. You wire the patches, set up the particles and trails, take control of the transition, automate it and try it with two fingers. At five minutes, the instructions stop and you get to watch the piece play for 27 seconds.

Building that first episode gave us a chance to get very particular. Where exactly is the Image output on the Swarm patch? Near the bottom, which is where the instructional pointer needs to go. How do you explain the Half life control? Let a trail fade on screen and give people time to see it.

For the next episode, our entire production brief fit into one line.

> **Us** — “Let's do Supernova next. Same format... show it, build it, play it.”

The format held up. Each piece gave us a different problem to solve.

**Supernova** needed a rehearsal for the moment somebody lets go too soon. Codex tried it. That player’s ring drains slowly while the other three can keep charging. We could show people how to finish the round. We also gave them a way to rehearse on a keyboard before inviting three friends over.

**Palimpsest** needed a drawing to play against. Codex included a four-second practice loop with the lesson. You can slow it to half speed and draw over the first stroke. Everybody following along gets to start with the same gesture.

**Sonora** needed a listening test. We could play the same gesture through three presets so you could hear which part of the sound changed. In the process Codex found two things called Air. One was a preset that silenced the drums. The other was a mode on the instrument that enabled fingertip tracking. Imagine trying to diagnose that one in the comments under a video.

We used synthetic narration and simulated gestures for the tutorials. Flux supplied the visuals and Sonora’s instrument sounds. Remember the idea of holding the time fixed and varying the crossfade for a cover image? Here Codex held the gesture fixed and varied the sound.

With four episodes done, we asked Codex to check the introduction again. What had we shown that we still hadn’t taught?

## We’d forgotten the sticker

We’d built Chrysalis from scratch. Surely that covered the photographs?

Imagine coming to us because you wanted to send a friend that little animation. We’d just offered to teach you how to build a particle system.

So the fifth tutorial, *Bring Your Photos to Life*, starts with the finished Chrysalis example. You drop in two pictures and try the turn by hand. We show you how to choose the length of the loop, export it and see how it looks in a message.

That last step earned its place in the lesson.

> **Codex** — “The first sticker export looked fine on black, but on white, parts of the hair and coat disappeared.”

Setting the swarm’s Cutoff to zero brought the missing details back. Codex kept the bad result in the tutorial so you can see the difference and recognize it in your own pictures.

We finished with two rough cuts of the introduction and five tutorials ready for publication. Each lesson comes with an editable composition, captions, a thumbnail and YouTube copy with chapter timings. The last one includes the practice pictures and the finished four-second GIF.

## How did we do?

### Did we go all the way through a release?

**We had a good dress rehearsal. We still owe ourselves opening night.**

We’ll reuse the publishing checks, the way we build lessons from working examples and, most of all, the habit of checking the result at the receiving end. Codex opened the lesson files it had written. It unpacked the apps it had signed. It downloaded the files it had uploaded.

We stopped one person short.

Next time we’ll put a much smaller first release through notarization and give somebody outside the project the announcement we intend to publish. They’ll have their own Mac, an ordinary internet connection and no special access to our GitHub organization. We’ll sit with them, keep quiet and see how far they get.

And when we do publish the announcement, we want to know what happens next. Which example did they try? Where did they go for help? Did they come back the next day to make something else? Those are questions we can’t answer from our release logs.

### Did we make something we’d want to use?

**Yes. We wanted to send somebody the sticker.**

That sounds like a small return on 43 visualizations and a graphics engine. It’s the answer we’re happiest with.

Somewhere along the way we stopped asking what else we could get the particles to do and started fussing over how long a friend should take to turn around. We cared about the timing. We cared about the bit of her coat that disappeared. We could go back and fix either one without disturbing the other.

The pleasure of working in Flux is being able to reach into a piece while it’s running, change our minds halfway through a gesture and keep the take that felt right. We’re still curious what somebody else will do once they’ve exhausted our ideas for it.

Next time we’ll make the first tutorial while we’re still deciding how the feature should work. We want to hear ourselves explain which Edit button to click. Then we’ll hand the app to somebody with their own pictures and see where they take it. We’d happily trade a few of those stretch goals for an afternoon watching that happen.

### Did we give our agents a creative tool?

**Yes, for an agent working inside our project.** By the time we made the Sonora lesson, Codex was using Flux to produce a demonstration we’d have had a hard time playing exactly the same way three times by hand.

There’s a catch. The agent that helped build Flux knew where the rendering code lived and could write more Swift when it needed to. We haven’t yet handed another agent just the app and a composition and asked it to do the same job.

On the next project we’ll pick one real task for an agent as early as we pick one for a person. For Flux, we’d give a fresh agent the saved show and ask for those five cover images. Then we’d come back tomorrow and ask it to change the sky in the third one.

That second request is the test. Can it tell us exactly how it made the third image? Can it change just the sky? Can we open what it hands back and keep working on it ourselves?

## The question we’ll ask Codex next time

We’ll keep asking Codex what it recommends we tackle next. But we’d put one question ahead of that one.

*What’s the smallest thing we could finish together that somebody else could use without either of us in the room?*

For Flux, we might have started with two photographs, one control and a way to send the result to a friend. That would have given us a reason to build the renderer, figure out distribution, write a lesson and make a film. We could have learned a surprising amount about all three goals before we got around to the four-player drum circle.

We’d still have built the drum circle.

If you want to [look around Flux](https://revivission.github.io/flux-community/start/), think of two pictures you’d put into Chrysalis. You probably know which one comes first. You might even have a pretty good idea of how the transition ought to end.

What would you do halfway through?
