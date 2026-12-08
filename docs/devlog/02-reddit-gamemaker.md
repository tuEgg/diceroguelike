Title: How I turned an unrewarding mechanic into the core of my game

---

[VIDEO: one turn in the ink view]

I've been working on a dice-building roguelike for about 13 months now, and for most of that time I had this mechanic, "Intel", that sat alongside Attack and Block.

The idea was simple enough (or so I thought) - put dice into Intel this turn, and next turn you'd learn more about enemy intents, draw more dice, or get to play more.

After a bunch of playtesting with friends and family it was pretty clear it was trying to do too much at once, and nobody found it intuitive. Playing a die on Intel just felt like wasting it.

I took a break over the summer, and when I came back in October I tried to line all my thinking (and hopefully my problem solving) back up with the game's core theme: you're reading through an old captain's logbook, rewriting events that have already happened.

That's when it clicked - instead of Intel being about _predicting_ what was about to happen, I could use it to _rewrite_ it. So Intel became Ink, and I worked with Claude on the shader for the Ink View (that part's very much not my own work - shaders are beyond me).

Ink dice fill your inkwell, and you spend it with a quill. Press Tab, the fight turns into a page of the logbook, and you can:

* Rewrite an enemy's intent (it picks a different move)
* Reveal exact attack/block/buff/debuff values (normally you only see a range)
* Move when an enemy acts in your action queue
* Reroll or redraw a die

What I like is it's doing the same job Intel was trying to do - information and control - but you don't have to give up an attack or a block to get it.

So if you're stuck on a mechanic that just isn't feeling right, go back to your design doc, or whatever your "north star" is for what the game's about. Sometimes the answer's already in there :)

Has anyone else had something click like that once it leant into the theme?
