// Voidcrew's own emote additions (not a Bubber port).
//
// Mirrors the upstream code/modules/mob/living/emote.dm path per modular_meta's
// rules; only our own additions live here, so this file is included after the core
// one and simply adds new /datum/emote subtypes.

/// An awoo/woof hybrid — the "Don't woof!" meme sound.
/datum/emote/living/awoof
	key = "awoof"
	key_third_person = "awoofs"
	message = "lets out an awoof!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_meta/sound/emotes/awoof.ogg'