// Species-specific scream sounds ported from Bubberstation.
//
// PORTED FROM: Bubberstation modular_skyrat/modules/emotes/code/tongue_screams.dm.
// Bubber hangs these off the species' tongue organ via an `emote_sounds` override
// list; Voidcrew has no such mechanism, so the same content lives here as plain
// /datum/species/proc/get_scream_sound() additions, which is how Voidcrew already
// routes species voices. These species ship without a scream sound at all, so
// every proc here is a pure addition (no core file touched).

/// Skeletons rattle instead of screaming.
/datum/species/skeleton/get_scream_sound(mob/living/carbon/human/human)
	return 'modular_bubber/sound/skyrat/emotes/voice/scream_skeleton.ogg'

/// Jellypeople squelch.
/datum/species/jelly/get_scream_sound(mob/living/carbon/human/human)
	return 'modular_bubber/sound/skyrat/emotes/emotes/jelly_scream.ogg'

/// Zombies wail; mixed with the Bubber zombie tongue pool.
/datum/species/zombie/get_scream_sound(mob/living/carbon/human/human)
	return pick(
		'sound/effects/hallucinations/veryfar_noise.ogg',
		'sound/effects/hallucinations/wail.ogg',
		'sound/effects/hallucinations/far_noise.ogg',
		'modular_bubber/sound/skyrat/emotes/emotes/zombie_scream.ogg',
		)

/// Flypeople buzz like moths.
/datum/species/fly/get_scream_sound(mob/living/carbon/human/human)
	return 'modular_bubber/sound/skyrat/emotes/voice/scream_moth.ogg'