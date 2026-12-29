// Bubber core emote additions (living), ported from Bubberstation.
//
// PORTED FROM: code/modules/mob/living/emote.dm
//
// gulp's sound files were copied to modular_bubber/sound/mobs/humanoids/human/gulp/.

/datum/emote/living/gulp
	key = "gulp"
	key_third_person = "gulps"
	message = "gulps nervously."
	message_mime = "gulps silently!"
	vary = TRUE
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE

/datum/emote/living/gulp/get_sound(mob/living/user)
	return pick('modular_bubber/sound/mobs/humanoids/human/gulp/gulp1.ogg',
				'modular_bubber/sound/mobs/humanoids/human/gulp/gulp2.ogg')

/datum/emote/living/wheeze
	key = "wheeze"
	key_third_person = "wheezes"
	message = "wheezes!"
	emote_type = EMOTE_AUDIBLE