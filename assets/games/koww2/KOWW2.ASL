' Sequel to "The Adventures of Koww the Magician" by Brian the Great

define game <The Adventures of Koww the Magician II -- Escape from the NecroYaks>
	asl-version <200>
	game version <1.0>
	game author <Claude, after Brian the Great>
	game copyright <(c) 2026>
	game info <Koww has learned that the grass is NOT greener on the other side.  Now to get home.>
	start <The Wrong Side>
	possitems <used scroll, fly scroll, bucket, milk, shaggy rug, old horns, goblin spit, ink, quill, tinsel>
	startitems <used scroll>
	collectables <>
	error <itemunwanted;#quest.error.charactername# stares at it, then at you, then at it again.  No.>
end define

' ************THE WRONG SIDE************
define room <The Wrong Side>
	look <You are on the far side of the chasm.  The grass is brown and crackly, exactly as advertised.  Across the gap you can see your lovely green pasture, being smug.  A flat |bstump|xb and a |bsign|xb are here.  A dead orchard lies north, a bog lies west, and to the east you hear yaks.>
	command <read #v1#> if is <#v1#;sign> then exec <look at sign> else msg <What the hell is a #v1#?>
	command <write #v1#> if is <#v1#;scroll> then do <rewrite> else msg <Your penmanship is bad enough without attempting that.>
	command <use #v1#> if is <#v1#;fly scroll> then do <finishproc> else do <otheruse>
	command <fly> msg <You flap your ears vigorously.  Nothing happens.  You need a fresh scroll.>
	define object <sign>
		prefix <a>
		look <It reads: "|iSCROLLS REFILLED WHILE U WAIT.  Just add ink, a quill, and a flat stump.  Do it yourself.  We have been eaten.|xi">
		take msg <You already tried stealing a sign last game.  Grow as a person.  Or a cow.>
	end define
	define object <stump>
		prefix <the>
		look <A nice flat stump.  It would make a fine writing desk.>
		take msg <It is attached to the planet.>
		use <quill> do <rewrite>
	end define
	define object <chasm>
		prefix <the>
		look <It was a lot more exciting from the other side.>
		take msg <The men in the white coats can't reach you over here.  Small mercies.>
	end define
	north <Dead Orchard>
	west <Bone Bog>
	east <Yak Gate>
end define

define procedure <otheruse>
	if is <#v1#;used scroll> then msg <It fizzles.  Someone used up all the magic.  That someone was you.> else exec <use #v1#;normal>
end define

define procedure <rewrite>
	if got <quill> then do <rewrite2> else msg <Write with what?  Your hoof?  You need a quill.>
end define

define procedure <rewrite2>
	if got <ink> then do <rewrite3> else msg <You scratch at the scroll with a dry quill.  You need ink.>
end define

define procedure <rewrite3>
	lose <used scroll>
	lose <quill>
	lose <ink>
	give <fly scroll>
	msg <Tongue sticking out, you carefully copy the magic words back onto the scroll.  It glows!  You now have a |bfly scroll|xb.  Use it!>
end define

define procedure <finishproc>
	if got <fly scroll> then do <endproc> else msg <You don't have one of those.  You stupid cow.>
end define

define procedure <endproc>
	msg <You fly up and over the chasm!>
	playerwin
end define

' ************DEAD ORCHARD************
define room <Dead Orchard>
	look <Rows of dead trees claw at the gray sky.  One |bpine|xb stands alone, looking as if it was expecting something.  Someone has been doing some very bad farming.>
	south <The Wrong Side>
	define object <scarecrow>
		prefix <a>
		look <A scarecrow dressed in a big shaggy rug.  From a distance, in bad light, to someone very stupid, the rug might look like yak fur.>
		take do <getrug>
	end define
	define object <pine>
		prefix <the>
		look <A scrawny little pine.  It looks like it has never been to a party.>
		take msg <You are a magician, not a lumberjack.>
		use <tinsel> do <yuletide>
	end define
end define

define procedure <getrug>
	msg <You yank the rug off the scarecrow.  Deprived of its only clothing, it collapses from shame.>
	give <shaggy rug>
	hideobject <scarecrow@Dead Orchard>
end define

define procedure <yuletide>
	lose <tinsel>
	msg <You drape the tinsel over the little pine.  One by one, NecroYaks creep out of the gloom to stare.  Nobody has ever decorated anything here before.  The biggest yak wipes away a tear, mumbles |i"Merry Christmas, cow,"|xi and they all shuffle off.>
	msg <Wonderful!  You have just activated the scenario's secret feature!  Unlike last time, there IS more to do here.  Go home.>
end define

' ************BONE BOG************
define room <Bone Bog>
	look <A soggy bog full of bones.  You try not to think about how many of them are beef.  Floating above the muck is a |bGhost Cow|xb.>
	east <The Wrong Side>
	command <milk> do <milking>
	command <milk #v1#> if is <#v1#;self> then do <milking> else msg <You can't milk that.  Please don't try.>
	define object <bucket>
		prefix <a>
		look <An empty bucket.  You and it have an understanding.  If you had it, you could |bmilk|xb yourself.>
		take do <getbucket>
	end define
	define character <Ghost Cow>
		prefix <the>
		gender <she>
		look <She is pale, see-through, and wearing a magnificent pair of horns that are clearly not her own.>
		speak <Mooooo... a hundred years, and not one drop of milk...  Bring me some, dearie, and you may have my spare horns...>
		give <milk> do <ghostmilk>
	end define
end define

define procedure <getbucket>
	give <bucket>
	hideobject <bucket@Bone Bog>
	msg <You take the bucket.>
end define

define procedure <milking>
	if got <bucket> then do <milking2> else msg <Onto the ground?  In THIS economy?  Find a bucket.>
end define

define procedure <milking2>
	lose <bucket>
	give <milk>
	msg <After an awkward few minutes that we will never discuss, you have a bucket of milk.>
end define

define procedure <ghostmilk>
	lose <milk>
	give <old horns>
	say <Ahhhhh...  That goes right through me.  Literally.  Here, take the horns, dearie.>
end define

' ************YAK GATE************
define room <Yak Gate>
	look <A gate made of antlers and poor life choices.  A half-asleep |bsentry|xb slumps beside it.  You could try to |bsneak|xb past him, but only a fellow yak would get through.>
	west <The Wrong Side>
	command <sneak> do <sneakin>
	command <wear #v1#> do <sneakin>
	define character <sentry>
		prefix <the>
		gender <he>
		look <He is very large and very nearsighted.  He seems to identify friends by fur and horns, and nothing else.>
		speak <Zzz... only yaks... shaggy coat... big horns... zzz...>
	end define
end define

define procedure <sneakin>
	if got <shaggy rug> then do <sneakin2> else do <sentrykill>
end define

define procedure <sneakin2>
	if got <old horns> then do <sneakin3> else do <sentrykill>
end define

define procedure <sneakin3>
	msg <You throw on the rug, strap on the horns, and say "Yakkety yak."  The sentry waves you through.>
	goto <NecroYak Camp>
end define

define procedure <sentrykill>
	msg <The sentry opens one eye and sees an underdressed cow.  It is the last thing you do together.>
	playerlose
end define

' ************NECROYAK CAMP************
define room <NecroYak Camp>
	look <Black tents, green fires, and yaks everywhere.  In your disguise, nobody looks twice.  The |bGrand NecroYak|xb lounges here.  A laboratory lies north and the prison pen lies east.>
	west <Yak Gate>
	north <Yak Laboratory>
	east <Prison Pen>
	command <moo> do <blowncover>
	define character <Grand NecroYak>
		prefix <the>
		gender <he>
		look <He wears a crown of tiny skulls and fuzzy slippers.  Evil is mostly a day job.>
		speak <Ah, a new recruit!  We experiment on the prisoner tonight.  Some idiot farmer.  Flew over on a turkey.  Whatever you do, don't go letting him out.>
	end define
end define

define procedure <blowncover>
	msg <You moo.  Every yak in camp turns around.  Yaks grunt.  They do NOT moo.>
	playerlose
end define

' ************YAK LABORATORY************
define room <Yak Laboratory>
	look <Bubbling flasks, ominous charts, and a rubbish heap.  It smells like the Goblin King's breath in here.>
	south <NecroYak Camp>
	command <drink #v1#> if is <#v1#;goblin spit> then do <acidlose> else msg <You find nothing called #v1# that you'd dare to drink.>
	define object <jar>
		prefix <a>
		look <It's YOUR jar of goblin spit!  Barely used!>
		take do <getspit>
	end define
	define object <inkwell>
		prefix <an>
		look <Full of black, glossy ink.  Probably squid.  Hopefully squid.>
		take do <getink>
	end define
	define object <rubbish>
		prefix <the>
		look <Eggshells, broken flasks, and a great wad of |btinsel|xb that some yak was too embarrassed to hang up.>
		take do <gettinsel>
	end define
end define

define procedure <getspit>
	give <goblin spit>
	hideobject <jar@Yak Laboratory>
	msg <You reclaim your spit.  Never has a sentence been less dignified.>
end define

define procedure <getink>
	give <ink>
	hideobject <inkwell@Yak Laboratory>
	msg <You take the ink.>
end define

define procedure <gettinsel>
	give <tinsel>
	hideobject <rubbish@Yak Laboratory>
	msg <You root through the rubbish and come up with the tinsel.  Festive!>
end define

define procedure <acidlose>
	msg <Goblin spit is acid.  The Goblin King TOLD you.>
	playerlose
end define

' ************PRISON PEN************
define room <Prison Pen>
	look <A muddy pen where the NecroYaks keep their guests.>
	west <NecroYak Camp>
	define object <cage>
		prefix <a>
		look <A sturdy cage with a rusty iron lock.  Something corrosive would do nicely.>
		take msg <Too heavy.  Farmer Zeke has been eating well.>
		use <goblin spit> do <freezeke>
	end define
	define character <Farmer Zeke>
		gender <he>
		look <It's Zeke, in a cage, grinning like the idiot that he is.>
		speak <Hey there, good buddy!  I came ta rescue ya!  Git me outta this here cage an' I'll give ya the fancy writin' feather I plucked off ma turkey!>
	end define
end define

define procedure <freezeke>
	lose <goblin spit>
	give <quill>
	msg <The spit sizzles through the lock.  Zeke hands you a quill, whistles for his turkey, and flaps off home without you.>
	hidechar <Farmer Zeke@Prison Pen>
	hideobject <cage@Prison Pen>
end define
'*************END OF ROOM DESCRIPTIONS***********

define text <intro>
Last time on Koww the Magician: you flew across the chasm, found dead grass, and got stuck with the NecroYaks.  Your fly scroll is used up.  Get home!
end define

define text <win>
You touch down in your own pasture of pure, pure green.  Never again will you wonder what lies elsewhere.  Although... that hill over there does look awfully nice...  Stay tuned for "The Adventures of Koww the Magician III -- The Hill Has Eyes (And Udders)!"
end define

define text <lose>
Idiot.  You die.  AGAIN.  HA HA HA HA HA!
end define
