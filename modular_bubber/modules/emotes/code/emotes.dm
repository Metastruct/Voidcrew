// Emote port from Bubberstation (modular_skyrat/modules/emotes/code/emotes.dm).
//
// New emotes are declared here as fresh subtypes; changes to EXISTING emotes are
// either var re-declarations (a later declaration wins) or inline PORT EDIT hooks
// in the core files, per modular_bubber's readme.
//
// PORTED FROM: modular_skyrat/modules/emotes/code/emotes.dm
//
// Adaptation notes vs. Bubber:
// - `can_use_flags = EMOTE_CANUSE_REQUIRE_HANDS` becomes Voidcrew's `hands_use_check`.
// - Bubber's `mob_type_allowed_typecache` restrictions (carbon/pai) and species
//   gates (howl's canine trait, dwoop's allowed_species) are dropped: these emotes
//   are open to everyone. Species-flavored sounds still vary by species where the
//   sound itself supports it (see chitter).
// - Bubber's vox-only sound branches are dropped (Voidcrew has no vox species);
//   the vox sound stays on quill, which is just a rustle.

// ---------------------------------------------------------------------------
// Core re-declarations
// ---------------------------------------------------------------------------

/datum/emote
	/// If TRUE, this emote's sound still plays while the user's speech is muffled
	/// (gas mask etc.). Checked by /datum/element/muffles_speech.
	var/muzzle_ignore = FALSE

///Me-verb emotes should not have a cooldown check, and brains shouldn't get them.
/datum/emote/living/custom
	mob_type_blacklist_typecache = list(/mob/living/brain)
	cooldown = 0
	stat_allowed = SOFT_CRIT

/datum/emote/living/custom/check_cooldown(mob/user, intentional)
	return TRUE

///Imaginary friend emotes should not have a cooldown check either.
/datum/emote/imaginary_friend/check_cooldown(mob/user, intentional)
	return TRUE

///The blush emote now plays a sound too.
/datum/emote/living/blush
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/blush.ogg'

/datum/emote/living/yawn
	message_robot = "synthesizes a yawn."
	message_AI = "synthesizes a yawns."

/datum/emote/living/snore
	vary = TRUE

///Bubber's head tilt adds an AI-display flavour message; the key/message match
///Voidcrew's existing tilt emote, so only the message is merged in.
/datum/emote/living/tilt
	message_AI = "tilts the image on their display."

/datum/emote/living/surrender
	muzzle_ignore = TRUE

/datum/emote/living/sniff
	muzzle_ignore = TRUE

/datum/emote/living/carbon/human/clear_throat
	emote_type = EMOTE_AUDIBLE
	vary = TRUE

// ---------------------------------------------------------------------------
// Sound merges for existing emotes (get_sound procs the core doesn't define)
// ---------------------------------------------------------------------------

///Bubber gives burps gendered carbon sounds; Voidcrew's burp is silent.
/datum/emote/living/burp/get_sound(mob/living/user)
	if(!iscarbon(user))
		return
	if(user.gender == MALE)
		return 'modular_bubber/sound/skyrat/emotes/emotes/male/burp_m.ogg'
	return 'modular_bubber/sound/skyrat/emotes/emotes/female/burp_f.ogg'

/datum/emote/living/carbon/human/clear_throat/get_sound(mob/living/user)
	if(!iscarbon(user))
		return
	if(user.gender == MALE)
		return 'modular_bubber/sound/skyrat/emotes/emotes/male/clear_m.ogg'
	return 'modular_bubber/sound/skyrat/emotes/emotes/female/clear_f.ogg'

///Bubber's clap needs two usable hands, not just unblocked ones.
/datum/emote/living/carbon/clap/can_run_emote(mob/living/carbon/user, status_check = TRUE, intentional, params)
	if(!istype(user) || user.usable_hands < 2)
		return FALSE
	return ..()

// ---------------------------------------------------------------------------
// New emotes
// ---------------------------------------------------------------------------

/datum/emote/living/quill
	key = "quill"
	key_third_person = "quills"
	message = "rustles their quills."
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/voxrustle.ogg'

/datum/emote/living/peep
	key = "peep"
	key_third_person = "peeps"
	message = "peeps like a bird!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/peep_once.ogg'

/datum/emote/living/peep2
	key = "peep2"
	key_third_person = "peeps twice"
	message = "peeps twice like a bird!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/peep.ogg'

/datum/emote/living/snap2
	key = "snap2"
	key_third_person = "snaps twice"
	message = "snaps twice."
	message_param = "snaps twice at %t."
	emote_type = EMOTE_AUDIBLE
	hands_use_check = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/snap2.ogg'

/datum/emote/living/snap3
	key = "snap3"
	key_third_person = "snaps thrice"
	message = "snaps thrice."
	message_param = "snaps thrice at %t."
	emote_type = EMOTE_AUDIBLE
	hands_use_check = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/snap3.ogg'

/datum/emote/living/awoo
	key = "awoo"
	key_third_person = "awoos"
	message = "lets out an awoo!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/awoo.ogg'

/datum/emote/living/nya
	key = "nya"
	key_third_person = "nyas"
	message = "lets out a nya!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/nya.ogg'

/datum/emote/living/weh
	key = "weh"
	key_third_person = "wehs"
	message = "lets out a weh!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/weh.ogg'

/datum/emote/living/mothsqueak
	key = "msqueak"
	key_third_person = "lets out a tiny squeak"
	message = "lets out a tiny squeak!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/zubbers/emotes/mothsqueak.ogg'

/datum/emote/living/mousesqueak
	key = "squeak"
	key_third_person = "squeaks"
	message = "squeaks!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'sound/mobs/non-humanoids/mouse/mousesqueek.ogg'

/datum/emote/living/merp
	key = "merp"
	key_third_person = "merps"
	message = "merps!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/merp.ogg'

/datum/emote/living/bark
	key = "bark"
	key_third_person = "barks"
	message = "barks!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/bark2.ogg'

/datum/emote/living/squish
	key = "squish"
	key_third_person = "squishes"
	message = "squishes!"
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/slime_squish.ogg'

///Bubber's meow is open to everyone; cat-tongue users still get the carbon
///meow first (both register the "meow" key, can_run_emote sorts it out).
/datum/emote/living/meow
	key = "meow"
	key_third_person = "meows"
	message = "meows!"
	message_mime = "meows silently."
	emote_type = EMOTE_VISIBLE | EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/meow.ogg'

/datum/emote/living/hiss
	key = "hiss1"
	key_third_person = "hisses"
	message = "hisses!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/hiss.ogg'

/datum/emote/living/chitter
	key = "chitter"
	key_third_person = "chitters"
	message = "chitters!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE

/datum/emote/living/chitter/get_sound(mob/living/user)
	if(ismoth(user))
		return 'modular_bubber/sound/skyrat/emotes/emotes/mothchitter.ogg'
	return 'sound/mobs/non-humanoids/insect/chitter.ogg'

/datum/emote/living/clap1
	key = "clap1"
	key_third_person = "claps once"
	message = "claps once."
	emote_type = EMOTE_AUDIBLE
	hands_use_check = TRUE
	vary = TRUE

/datum/emote/living/clap1/get_sound(mob/living/user)
	return pick('modular_bubber/sound/zubbers/emotes/claponce1.ogg',
				'modular_bubber/sound/zubbers/emotes/claponce2.ogg')

/datum/emote/living/clap1/can_run_emote(mob/living/carbon/user, status_check = TRUE, intentional, params)
	if(!istype(user) || user.usable_hands < 2)
		return FALSE
	return ..()

/datum/emote/living/slowclap
	key = "slowclap"
	message = "activates their slow clap processor."
	emote_type = EMOTE_AUDIBLE
	sound = 'sound/machines/slowclap.ogg'

/datum/emote/living/blink2
	key = "blink2"
	key_third_person = "blinktwice"
	message = "blinks twice."
	message_AI = "has their display flicker twice."

/datum/emote/living/rblink
	key = "rblink"
	key_third_person = "rapidblink"
	message = "rapidly blinks!"
	message_AI = "has their display port flash rapidly!"

/datum/emote/living/squint
	key = "squint"
	key_third_person = "squints"
	message = "squints."
	message_AI = "zooms in."

/datum/emote/living/smirk
	key = "smirk"
	key_third_person = "smirks"
	message = "smirks."

/datum/emote/living/eyeroll
	key = "eyeroll"
	key_third_person = "eyerolls"
	message = "rolls their eyes."

/datum/emote/living/huff
	key = "huff"
	key_third_person = "huffs"
	message = "huffs!"

/datum/emote/living/etwitch
	key = "etwitch"
	key_third_person = "eartwitch"
	message = "twitches their ears!"

// Avian revolution
/datum/emote/living/bawk
	key = "bawk"
	key_third_person = "bawks"
	message = "bawks like a chicken."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/bawk.ogg'

/datum/emote/living/caw
	key = "caw"
	key_third_person = "caws"
	message = "caws!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/caw.ogg'

/datum/emote/living/caw2
	key = "caw2"
	key_third_person = "caws twice"
	message = "caws twice!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/caw2.ogg'

/datum/emote/living/blep
	key = "blep"
	key_third_person = "bleps"
	message = "bleps their tongue out. Blep."
	message_AI = "shows an image of a random blepping animal. Blep."
	message_robot = "bleps their robo-tongue out. Blep."

/datum/emote/living/bork
	key = "bork"
	key_third_person = "borks"
	message = "lets out a bork."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/bork.ogg'

/datum/emote/living/hoot
	key = "hoot"
	key_third_person = "hoots"
	message = "hoots!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/hoot.ogg'

/datum/emote/living/growl
	key = "growl"
	key_third_person = "growls"
	message = "lets out a growl."
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/growl.ogg'

/datum/emote/living/woof
	key = "woof"
	key_third_person = "woofs"
	message = "lets out a woof."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/woof.ogg'

///Open to everyone now; Bubber gated this to canines/lycans.
/datum/emote/living/howl
	key = "howl"
	key_third_person = "howls"
	message = "lets out a long howl."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/howl.ogg'

/datum/emote/living/pant
	key = "pant"
	key_third_person = "pants"
	message = "pants like a dog!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/pant.ogg'

/datum/emote/living/baa
	key = "baa"
	key_third_person = "baas"
	message = "lets out a baa."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/baa.ogg'

/datum/emote/living/baa2
	key = "baa2"
	key_third_person = "bleat"
	message = "bleats."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/baa2.ogg'

/datum/emote/living/wurble
	key = "wurble"
	key_third_person = "wurbles"
	message = "lets out a wurble."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/wurble.ogg'

/datum/emote/living/rattle
	key = "rattle"
	key_third_person = "rattles"
	message = "rattles!"
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/rattle.ogg'

/datum/emote/living/cackle
	key = "cackle"
	key_third_person = "cackles"
	message = "cackles hysterically!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/cackle_yeen.ogg'

// Froggie revolution
/datum/emote/living/warble
	key = "warble"
	key_third_person = "warbles"
	message = "warbles!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/warbles.ogg'

/datum/emote/living/trills
	key = "trill"
	key_third_person = "trills"
	message = "trills!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/trills.ogg'

/datum/emote/living/rpurr
	key = "rpurr"
	key_third_person = "rpurrs"
	message = "purrs!"
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/raptor_purr.ogg'

///Open to everyone; cat-tongue users still get the carbon purr first.
/datum/emote/living/purr //Ported from CitRP originally by buffyuwu.
	key = "purr"
	key_third_person = "purrs"
	message = "purrs!"
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/feline_purr.ogg'

/datum/emote/living/moo
	key = "moo"
	key_third_person = "moos"
	message = "moos!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/moo.ogg'

/datum/emote/living/honk
	key = "honk1"
	key_third_person = "ghonk"
	message = "honks loudly like a goose!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/goose_honk.ogg'

/datum/emote/living/gnash
	key = "gnash"
	key_third_person = "gnashes"
	message = "gnashes."
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'sound/items/weapons/bite.ogg'

/datum/emote/living/thump
	key = "thump"
	key_third_person = "thumps"
	message = "thumps their foot!"
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE
	vary = TRUE
	sound = 'sound/effects/glass/glassbash.ogg'

/datum/emote/living/mggaow
	key = "mggaow"
	key_third_person = "meowloud"
	message = "meows loudly!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/mggaow.ogg'

/datum/emote/living/teshchirp
	key = "teshchirp"
	key_third_person = "chirps!"
	message = "chirps!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/teshchirp.ogg' // Credits to Virgo Station for the files.

/datum/emote/living/teshsqueak
	key = "teshsqueak"
	key_third_person = "squeaks!"
	message = "squeaks!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/teshsqueak.ogg' // Credits to Virgo Station for the files.

/datum/emote/living/teshtrill
	key = "teshtrill"
	key_third_person = "trills!"
	message = "trills!"
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/voice/teshtrill.ogg' // Credits to Virgo Station for the files.

///Beep already exists on brains and silicons; this one is for everyone else.
/datum/emote/beep
	emote_type = EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_bubber/sound/skyrat/emotes/emotes/twobeep.ogg'
	mob_type_allowed_typecache = list(/mob/living)

// ---------------------------------------------------------------------------
// Screams
// ---------------------------------------------------------------------------

// Non-human scream sounds (Bubber's living/scream get_sound). Humans are handled
// by the carbon/human scream emote, which routes through species + the character's
// selected scream type.
/datum/emote/living/scream/get_sound(mob/living/user)
	if(issilicon(user))
		return 'modular_bubber/sound/skyrat/emotes/voice/scream_silicon.ogg'
	if(ismonkey(user))
		return 'modular_bubber/sound/skyrat/emotes/voice/scream_monkey.ogg'
	if(istype(user, /mob/living/basic/gorilla))
		return 'sound/mobs/non-humanoids/gorilla/gorilla.ogg'
	if(isalien(user))
		return 'sound/mobs/non-humanoids/hiss/hiss6.ogg'
	return

// Screams cost a cyborg some cell charge; with an empty cell they fall silent.
/datum/emote/living/scream/can_run_emote(mob/living/user, status_check = TRUE, intentional, params)
	if(iscyborg(user))
		var/mob/living/silicon/robot/robot_user = user
		if(robot_user.cell?.charge < STANDARD_CELL_CHARGE * 0.2)
			to_chat(robot_user, span_warning("Scream module deactivated. Please recharge."))
			return FALSE
		robot_user.cell.use(STANDARD_CELL_CHARGE * 0.2)
	return ..()

// ---------------------------------------------------------------------------
// Sound-key merges
// ---------------------------------------------------------------------------

// The sigh emote plays SFX_MALE_SIGH/SFX_FEMALE_SIGH tokens; re-declaring the
// sound effects here adds Bubber's extra sigh recordings to the same pools.
/datum/sound_effect/male_sigh
	file_paths = list(
		'sound/mobs/humanoids/human/sigh/male_sigh1.ogg',
		'sound/mobs/humanoids/human/sigh/male_sigh2.ogg',
		'sound/mobs/humanoids/human/sigh/male_sigh3.ogg',
		'modular_bubber/sound/skyrat/emotes/emotes/male/male_sigh.ogg',
	)

/datum/sound_effect/female_sigh
	file_paths = list(
		'sound/mobs/humanoids/human/sigh/female_sigh1.ogg',
		'sound/mobs/humanoids/human/sigh/female_sigh2.ogg',
		'sound/mobs/humanoids/human/sigh/female_sigh3.ogg',
		'modular_bubber/sound/skyrat/emotes/emotes/female/female_sigh.ogg',
	)