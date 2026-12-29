// Zubbers creature/emote sounds, ported from Bubberstation's modular_zubbers layer.
//
// PORTED FROM: modular_zubbers/code/modules/emotes/emotes.dm
//
// Adaptation notes vs. Bubber:
// - Sound paths remapped: voice sounds -> modular_bubber/sound/zubbers/voice/,
//   emote sounds -> modular_bubber/sound/zubbers/emotes/.
// - `smoo` uses Bubber's goonstation cow sound (goon/sounds/cow.ogg), copied to
//   modular_bubber/sound/zubbers/emotes/cow.ogg.
// - `mah` uses Bubber's skyrat leaplush.ogg, copied to modular_bubber/sound/zubbers/emotes/.
// - `bonk` is intentionally NOT ported: it spawns a `bonkinghand` item that Voidcrew
//   doesn't have (it would need that item ported too).
// - chirp/caw/caw2/snap already exist in Voidcrew, so they are not redeclared here.

/datum/emote/living/mrrp //you play like a cat
	key = "mrrp"
	key_third_person = "mrrps"
	message = "mrrps!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/voice/mrrp.ogg'

/datum/emote/living/fpurr
	key = "fpurr"
	key_third_person = "fpurrs"
	message = "purrs!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/voice/fox_purr.ogg'

/datum/emote/living/prbt //all tesh players will love me
	key = "prbt"
	key_third_person = "prbts"
	message = "prbts!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/voice/prbt.ogg'

/datum/emote/living/gecker
	key = "gecker"
	key_third_person = "geckers"
	message = "geckers!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/voice/foxgecker.ogg'

/datum/emote/living/mar //all shadekin players will love me
	key = "mar"
	key_third_person = "mars"
	message = "lets out a mar!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/emotes/sound_voice_mar.ogg' // Credit to vorestation

/datum/emote/living/meow_alt
	key = "meow1"
	key_third_person = "meowalt"
	message = "meows!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/emotes/meow1.ogg'

/datum/emote/living/mrowl
	key = "mrowl"
	key_third_person = "mrowls"
	message = "mrowls!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/emotes/mrowl.ogg'

/datum/emote/living/flutter //Moth flutter
	key = "flutter"
	key_third_person = "flutters"
	message = "rapidly flutters their wings!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'sound/mobs/humanoids/moth/moth_flutter.ogg'

/datum/emote/living/sigh_exasperated
	key = "esigh" // short for exasperated sigh
	key_third_person = "esighs"
	message = "lets out an exasperated sigh."
	emote_type = EMOTE_AUDIBLE

/datum/emote/living/sigh_exasperated/get_sound(mob/living/user)
	if(iscarbon(user))
		if(user.gender == MALE)
			return 'modular_bubber/sound/zubbers/voice/male_sigh_exasperated.ogg'
		return 'modular_bubber/sound/zubbers/voice/female_sigh_exasperated.ogg'
	return

/datum/emote/living/tail_thump
	key = "tailthump"
	key_third_person = "tailthumps"
	message = "thumps their tail!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/voice/tailthump.ogg' // See https://github.com/shiptest-ss13/Shiptest/pull/2159

/datum/emote/living/tail_thump/can_run_emote(mob/user, status_check, intentional, params)
	var/obj/item/organ/tail/tail = user.get_organ_slot(ORGAN_SLOT_EXTERNAL_TAIL)
	if(isnull(tail))
		return FALSE
	return ..()

/datum/emote/living/squeal
	key = "squeal"
	key_third_person = "squeals"
	message = "squeals!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/voice/squeal.ogg' // See https://github.com/shiptest-ss13/Shiptest/pull/2159

/datum/emote/living/yipyip
	key = "yipyip"
	key_third_person = "yips twice"
	message = "yips twice!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/voice/yip.ogg'

/datum/emote/living/yip
	key = "yip"
	key_third_person = "yips"
	message = "yips!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE

/datum/emote/living/yip/get_sound(mob/living/user)
	return pick('modular_bubber/sound/zubbers/voice/yip1.ogg',
				'modular_bubber/sound/zubbers/voice/yip2.ogg',
				'modular_bubber/sound/zubbers/voice/yip2.ogg')

/datum/emote/living/kweh
	key = "kweh"
	key_third_person = "kwehs"
	message = "kwehs out loud!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE

/datum/emote/living/kweh/get_sound(mob/living/user)
	return pick('sound/mobs/non-humanoids/raptor/raptor_1.ogg',
				'sound/mobs/non-humanoids/raptor/raptor_4.ogg',
				'sound/mobs/non-humanoids/raptor/raptor_5.ogg')

/datum/emote/living/kweh_sad
	key = "skweh"
	key_third_person = "skwehs"
	message = "kwehs sadly"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE

/datum/emote/living/kweh_sad/get_sound(mob/living/user)
	return pick('sound/mobs/non-humanoids/raptor/raptor_2.ogg',
				'sound/mobs/non-humanoids/raptor/raptor_3.ogg')

/datum/emote/living/xenogrowl
	key = "xenogrowl"
	key_third_person = "xenogrowls"
	message = "growls unnervingly."
	emote_type = EMOTE_AUDIBLE
	sound = 'modular_bubber/sound/zubbers/voice/xenogrowl.ogg'

/datum/emote/living/xenohiss
	key = "xenohiss"
	key_third_person = "xenohisses"
	message = "hisses unnervingly."
	emote_type = EMOTE_AUDIBLE
	sound = 'modular_bubber/sound/zubbers/voice/xenohiss.ogg'

/datum/emote/living/stoatchirp
	key = "schirp" // short for stoatchirp
	key_third_person = "schirps"
	message = "chirp chirp chirps!"
	emote_type = EMOTE_AUDIBLE
	sound = 'sound/mobs/non-humanoids/stoat/stoat_sounds.ogg'

/datum/emote/living/shortmoo
	key = "smoo" // short for shortmoo
	key_third_person = "smoos"
	message = "quickly moos!"
	emote_type = EMOTE_AUDIBLE
	sound = 'modular_bubber/sound/zubbers/emotes/cow.ogg' // Bubber's goon/sounds/cow.ogg

/datum/emote/living/deermah
	key = "mah"
	key_third_person = "mahs"
	message = "bleats like a deer!"
	emote_type = EMOTE_AUDIBLE
	sound = 'modular_bubber/sound/zubbers/emotes/leaplush.ogg'

/datum/emote/living/neigh
	key = "neigh"
	key_third_person = "neighs"
	message = "neighs."
	emote_type = EMOTE_AUDIBLE

/datum/emote/living/neigh/get_sound(mob/living/user)
	return 'sound/mobs/non-humanoids/pony/whinny03.ogg'

/datum/emote/living/neigh2
	key = "neigh2"
	key_third_person = "neighs2"
	message = "lets out a long winded whinny!"
	emote_type = EMOTE_AUDIBLE

/datum/emote/living/neigh2/get_sound(mob/living/user)
	return pick('sound/mobs/non-humanoids/pony/whinny01.ogg',
				'sound/mobs/non-humanoids/pony/whinny02.ogg')

/datum/emote/living/snort
	key = "snort"
	key_third_person = "snorts"
	message = "snorts."
	emote_type = EMOTE_AUDIBLE

/datum/emote/living/snort/get_sound(mob/living/user)
	return 'sound/mobs/non-humanoids/pony/snort.ogg'

/datum/emote/living/bray
	key = "bray"
	key_third_person = "brays"
	message = "brays loudly."
	emote_type = EMOTE_AUDIBLE

/datum/emote/living/bray/get_sound(mob/living/user)
	return 'modular_bubber/sound/zubbers/emotes/bray.ogg'

/datum/emote/living/bellow
	key = "bellow"
	key_third_person = "bellows"
	message = "lets out a deep bellow."
	emote_type = EMOTE_AUDIBLE

/datum/emote/living/bellow/get_sound(mob/living/user)
	return 'modular_bubber/sound/zubbers/emotes/bellow.ogg'

/datum/emote/living/yowl
	key = "yowl"
	key_third_person = "yowls"
	message = "yowls loudly!"
	message_mime = "yowls silently."
	emote_type = EMOTE_VISIBLE | EMOTE_AUDIBLE
	vary = TRUE

/datum/emote/living/yowl/get_sound(mob/living/user)
	return pick('modular_bubber/sound/zubbers/emotes/yowl1.ogg', 'modular_bubber/sound/zubbers/emotes/yowl2.ogg')