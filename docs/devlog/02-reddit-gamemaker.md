Title: How I turned an uninteresting/unrewarding mechanic into a core foundation for my game

---

[VIDEO: one turn in the ink view]

I've been working on a dice building roguelike for about 13 months now, and for a long time I had this mechanic "Intel" that functioned alongside Block and Attack.

The idea behind it was somewhat simple (or so I thought) - gain Intel this turn so that next turn you'd learn more about enemy intents, draw more dice or be able to play more.

After a bunch of playtesting and getting feedback from friends/family it was clear it was trying to do too much at once, and it didn't really feel intuitive to anyone - playing a die on Intel just felt wasted.

After a summer hiatus, when I came back to development in October I tried to align all my thinking (and hopefully my problem solving) back to the game's core theme: You're reading through an old captain's logbook, influencing events that have already happened and rewriting events of the past.

I guess in that moment it became pretty clear to me that instead of it being about predicting what was about to happen, I could use Intel to rewrite it. So I reworked Intel to Ink and worked with Claude to create this lovely shader for when you're in Ink View.

Ink dice fill your inkwell, and now you spend it with a quill. Press Tab and the fight turns into a page from the logbook, and you can:

* Rewrite enemy intents (change them from one move to another)
* Reveal their exact attack/block/buff/debuff values (normally they just show ranges)
* Reorder when an enemy's move happens in your action queue
* Reroll or redraw a die


The thing I like most is that it's the same job Intel was trying to do - information and more control - but it now sits on top of your turn instead of competing with your attacks and blocks for a die. And it's the theme doing the work, not a tooltip.

I guess the point I'm making here is that if anyone is stuck with a mechanic or feature of their game that isn't quite feeling right, I strongly suggest you go back to the game design doc, or whatever your "north star" is for what your game is about. Sometimes that will have the answer :)
