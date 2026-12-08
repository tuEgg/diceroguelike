<!--
Draft for itch: Game Design Log 2. The body is your Reddit post, word for word (typos fixed).
Lines in [BRACKETS] are prompts for you to write, if you want to - delete any you don't.
Nothing in here is written by me except the prompts and the costs list, which you can drop.
-->

# How I turned an uninteresting/unrewarding mechanic into a core foundation for my game

_Game Design Log 2._

I've been working on Tides of Fortune, a dice building roguelike in GameMaker, for about 13 months now, and for a long time I had this mechanic "Intel" that functioned alongside Block and Attack.

The idea behind it was somewhat simple (or so I thought) - gain Intel this turn so that next turn you'd learn more about enemy intents, draw more dice or be able to play more.

[IMAGE: old Intel in a fight, if you have a screenshot from v0.1]

[OPTIONAL: how the thresholds actually worked, or a turn where it went wrong - the devlog has room the Reddit post didn't]

After a bunch of playtesting and getting feedback from friends/family it was clear it was trying to do too much at once, and it didn't really feel intuitive to anyone - playing a die on Intel just felt wasted.

After a summer hiatus, when I came back to development in October I tried to align all my thinking (and hopefully my problem solving) back to the game's core theme: You're reading through an old captain's logbook, influencing events that have already happened and rewriting events of the past.

I guess in that moment it became pretty clear to me that instead of it being about predicting what was about to happen, I could use Intel to rewrite it. So I reworked Intel to Ink and worked with Claude to create this lovely shader for when you're in Ink View.

[GIF: game-maker post.gif]

Ink dice fill your inkwell, and now you spend it with a quill. Press Tab and the fight turns into a page from the logbook, and you can:

* Rewrite enemy intents (change them from one move to another) - 6 ink
* Reveal their exact attack/block/buff/debuff values (normally they just show ranges) - 1 ink
* Move when an enemy acts in your action queue - 3 ink
* Reroll or redraw a die - 3 ink

[OPTIONAL: the bit from Log 1 about Ink nearly being cut on day two and going back to "Insight" - or link back to Log 1 instead]

What I like is it's doing the same job Intel was trying to do - information and control - but you don't have to give up an attack or a block to get it.

[OPTIONAL: anything the r/gamemaker comments asked about]

I guess the point I'm making here is that if anyone is stuck with a mechanic or feature of their game that isn't quite feeling right, I strongly suggest you go back to the game design doc, or whatever your "north star" is for what your game is about. Sometimes that will have the answer :)
