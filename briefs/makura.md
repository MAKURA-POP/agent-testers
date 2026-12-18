# Brief: MAKURA POP! (pillow fight game for children)

Read AGENT_BRIEF.md first: its tools, rules and final report all apply. This brief only
changes the goal and the scope.

## The app
A 2D pillow fight game for children. Cute animal kids have a pillow fight in a Japanese
inn bedroom; when the teacher comes, everyone has to run back to their own bed. The game
is in English; most buttons also carry a small Japanese subtitle under the English word.
That is intended: do not report the Japanese text as "text in another language".
There is no account, no login and no ads.

The whole app is one game canvas: the accessibility tree is almost empty. Work from
screenshots and tap by coordinates. Never long-press: tap briefly. To move a character you
drag (touch, move, release).

## THIS IS A TEST VERSION: no real purchases
The app has a Shop with prices, but the store is not connected in this build.
- The Shop, and every locked character or pillow, is behind a parental gate: a card asks
  "What is <number in words> plus <number in words>?" with a number keypad. You may solve
  it (add the two numbers and type the result) to see what is behind it.
- Behind the gate a yellow card says "TEST VERSION" with a big "Unlock for testing" button
  and a "Back" button. Do NOT tap "Unlock for testing" and do not try to buy anything:
  tap "Back". Only report the card if it has no way out or its text is cut.

## Home screen
- Several characters sitting on futons in the bedroom (they move a little: that is
  expected).
- The "MAKURA POP!" logo.
- A big "PLAY" button, and buttons for "Collection" and "Shop".
- Tapping a character selects it (some characters are locked with a padlock).

## Playing
- The first game starts with a short tutorial with steps (MOVE, THROW, BEDTIME, SUPER) and
  "PLAY" / "HOME" pills at the top. Follow it.
- In the game you run around the bedroom and throw your pillow at the other kids. When a
  sign says the teacher is coming ("TEACHER IS COMING!", "TO YOUR BED!"), run to your own
  bed. A "SUPER" meter fills when you hit others.
- There is a pause. The game ends with an end screen (points, "Tap to play again", HOME).

## Out of scope (do not test, do not report)
- Speed. This emulator has no graphics card and draws the game by software, so it is slow
  here and not on real phones. Do NOT report slowness, low frame rate, stutter, choppy
  videos or long loading. Do report it if the app never finishes loading after 90 seconds,
  or stays on a blank or black screen.
- Sound and music (the emulator has no audio).
- Playing well. You act too slowly to win a real-time game. Losing or getting "OUT!" is
  expected: it is the way to reach the end screen.
- Real purchases (see above).
- Right-to-left layout: the game does not support Arabic or Hebrew, and it is in English
  whatever the phone language is.
- On an iPad the game may show in a phone-sized frame. That is expected.

## "Not responding" on Android (expected here, do not stop)
On this Android emulator the system may show "MAKURA POP! isn't responding" (in the phone's
language) because the emulator is slow. This is NOT a crash and it does NOT count for the
rule about stopping after two crashes. Tap "Wait" (Aguarde / Esperar / the local word) and
go on with the list. Mention once how many times it appeared, and do not write it up as a
problem. A black screen while the game loads (up to 90 seconds) is the same thing.
If you are short of time, do the list in this order: 1, 2, 3, 4, 6, 5, 7, 8, 9.

## In scope
1. Start: the app opens; how long until the first tap is accepted; what the home screen
   looks like on your screen size. Screenshot of the home screen.
2. Tap two or three of the sitting characters, then PLAY.
3. The tutorial: go through every step. Screenshot of each step. Then answer plainly:
   after the tutorial, did you understand HOW to throw the pillow (tap? release after a
   drag? a button?), and did throwing work the way the tutorial said? Say exactly what you
   did and what happened.
4. A full game: move, throw pillows, pause and resume, run to your bed when the teacher
   comes, and let the game run until it ends. Screenshot during the game and of the end
   screen. Then use both ways out of the end screen (play again, HOME).
5. Collection: open it, look at every tab (FRIENDS, POWERS, RANKS) and every text, tap a
   few items, close it.
6. Shop: open it (parental gate first, see above), look at every page and tab, open one
   locked item to see the TEST VERSION card, tap Back, close the Shop. Also try a wrong
   answer in the parental gate once and see what happens.
7. The Android Back button (or the iOS swipe-back gesture) on every screen: home, tutorial,
   in a game, paused, end screen, Collection, Shop, parental gate. Say what it did each time.
8. Send the app to the background in the middle of a game and bring it back.
9. Rotate the phone once: the game is portrait only and should stay usable.

## What matters most here
- Does the tutorial make clear how to throw the pillow? (see step 3)
- Text cut off, or text that touches or crosses the border of its sign, card, pill or
  button. Say the exact text and the screen.
- A button that does not answer when tapped (try it twice before reporting).
- A black, blank or frozen screen, or a crash.
- A screen with no way out (no button and Back does nothing).
- Things on top of each other: a sign covering a counter, a button hidden under the status
  bar, the notch or the navigation bar.
- Anything a 6 to 10 year old child, or the adult setting it up, would not understand.

## Report language
Write report.md in Spanish (plain, no jargon). Keep the issue titles in findings.json in Spanish too.
