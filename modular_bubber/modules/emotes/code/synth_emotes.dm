// Silicon (and synth) emotes, ported from Bubberstation's
// modular_skyrat/modules/emotes/code/synth_emotes.dm.
//
// PORTED FROM: modular_skyrat/modules/emotes/code/synth_emotes.dm
//
// Adaptation notes vs. Bubber:
// - dwoop's `allowed_species = list(/datum/species/synthetic, /datum/species/protean)`
//   is dropped; it's open to everyone now.
// - blink/wink get EMOTE_VISIBLE explicitly: Voidcrew's /datum/emote/silicon base
//   is EMOTE_AUDIBLE, while Bubber's was visible by default.

///Silicon emotes get a slightly longer cooldown than the living ones.
/datum/emote/silicon
	cooldown = 2 SECONDS

/datum/emote/silicon/yes
	key = "yes"
	message = "emits an affirmative blip."
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/synth_yes.ogg'

/datum/emote/silicon/no
	key = "no"
	message = "emits a negative blip."
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/synth_no.ogg'

/datum/emote/silicon/beep2
	key = "beep2"
	key_third_person = "beeps sharply"
	message = "beeps sharply."
	message_param = "beeps sharply at %t."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/twobeep.ogg'

/datum/emote/silicon/laughtrack
	key = "laughtrack"
	message = "plays a laughtrack."
	emote_type = EMOTE_AUDIBLE
	sound = 'sound/items/sitcom_laugh/SitcomLaugh2.ogg'

/datum/emote/silicon/wink
	key = "wink"
	key_third_person = "winks"
	message = "winks."
	emote_type = EMOTE_VISIBLE
	sound = 'modular_bubber/sound/mobs/humanoids/human/wink/wink.ogg'

/datum/emote/silicon/blink
	key = "blink"
	key_third_person = "blinks"
	message = "blinks."
	emote_type = EMOTE_VISIBLE
	sound = 'modular_bubber/sound/mobs/humanoids/human/blink/blink.ogg'

///Bubber gated this to synthetics/proteans; open to everyone now.
/datum/emote/living/dwoop
	key = "dwoop"
	key_third_person = "dwoops"
	message = "chirps happily!"
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/dwoop.ogg'
	cooldown = 2 SECONDS