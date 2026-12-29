// Selectable laugh/scream voice types, ported from Bubberstation's
// modular_skyrat/modules/emotes/code/{laugh,scream}_datums.dm.
//
// Players pick one in their character preferences (character_laugh /
// character_scream); the pick lands on human.selected_laugh /
// human.selected_scream and the laugh/scream emotes prefer it over the
// species default sound (see the PORT EDITs in code/modules/mob/living/emote.dm
// and code/modules/mob/living/carbon/human/emote.dm).
//
// PORTED FROM: modular_skyrat/modules/emotes/code/laugh_datums.dm + scream_datums.dm
//
// Adaptation notes vs. Bubber:
// - The vox and serpentid types are dropped (Voidcrew has neither species, and
//   their sounds weren't ported).
// - The xeno scream keeps Bubber's alien roars (ported under
//   modular_bubber/sound/skyrat/xenos/).

// ---------------------------------------------------------------------------
// Laugh types
// ---------------------------------------------------------------------------

/datum/laugh_type
	var/name
	var/list/male_laughsounds
	var/list/female_laughsounds

/datum/laugh_type/none //Why would you want this?
	name = "No Laugh"
	male_laughsounds = null
	female_laughsounds = null

/datum/laugh_type/human
	name = "Human Laugh"
	male_laughsounds = list(
		'sound/mobs/humanoids/human/laugh/manlaugh1.ogg',
		'sound/mobs/humanoids/human/laugh/manlaugh2.ogg',
	)
	female_laughsounds = list(
		'modular_bubber/sound/skyrat/emotes/emotes/female/female_giggle_1.ogg',
		'modular_bubber/sound/skyrat/emotes/emotes/female/female_giggle_2.ogg',
		)

/datum/laugh_type/humanmasc
	name = "Masculine Human Laugh"
	male_laughsounds = list(
		'sound/mobs/humanoids/human/laugh/manlaugh1.ogg',
		'sound/mobs/humanoids/human/laugh/manlaugh2.ogg',
	)
	female_laughsounds = null

/datum/laugh_type/humanfemme
	name = "Feminine Human Laugh"
	male_laughsounds = list(
		'modular_bubber/sound/skyrat/emotes/emotes/female/female_giggle_1.ogg',
		'modular_bubber/sound/skyrat/emotes/emotes/female/female_giggle_2.ogg',
	)
	female_laughsounds = null

/datum/laugh_type/lizard
	name = "Lizard Laugh"
	male_laughsounds = list('sound/mobs/humanoids/lizard/lizard_laugh1.ogg',)
	female_laughsounds = null

/datum/laugh_type/felinid
	name = "Felinid Laugh"
	male_laughsounds = list('modular_bubber/sound/skyrat/emotes/emotes/nyahaha1.ogg',
			'modular_bubber/sound/skyrat/emotes/emotes/nyahaha2.ogg',
			'modular_bubber/sound/skyrat/emotes/emotes/nyaha.ogg',
			'modular_bubber/sound/skyrat/emotes/emotes/nyahehe.ogg')
	female_laughsounds = null

/datum/laugh_type/clown
	name = "Clown Laugh"
	male_laughsounds = list(
		'sound/mobs/non-humanoids/clown/hohoho.ogg',
		'sound/mobs/non-humanoids/clown/hehe.ogg',
	)
	female_laughsounds = null

/datum/laugh_type/moth
	name = "Moth and Insect Laugh"
	male_laughsounds = list('modular_bubber/sound/skyrat/emotes/emotes/mothlaugh.ogg')
	female_laughsounds = null

// ---------------------------------------------------------------------------
// Scream types
// ---------------------------------------------------------------------------

/datum/scream_type
	var/name
	var/list/male_screamsounds
	var/list/female_screamsounds

/datum/scream_type/none //Why would you want this?
	name = "No Scream"
	male_screamsounds = null
	female_screamsounds = null

/datum/scream_type/human
	name = "Human Scream"
	male_screamsounds = list(
		'modular_bubber/sound/skyrat/emotes/voice/scream_m1.ogg',
		'modular_bubber/sound/skyrat/emotes/voice/scream_m2.ogg',
	)
	female_screamsounds = list(
		'modular_bubber/sound/skyrat/emotes/voice/scream_f1.ogg',
		'modular_bubber/sound/skyrat/emotes/voice/scream_f2.ogg',
	)

/datum/scream_type/human_two
	name = "Human Scream 2"
	male_screamsounds = list(
		'sound/mobs/humanoids/human/scream/malescream_1.ogg',
		'sound/mobs/humanoids/human/scream/malescream_2.ogg',
		'sound/mobs/humanoids/human/scream/malescream_3.ogg',
		'sound/mobs/humanoids/human/scream/malescream_4.ogg',
		'sound/mobs/humanoids/human/scream/malescream_5.ogg',
		'sound/mobs/humanoids/human/scream/malescream_6.ogg',
	)
	female_screamsounds = list(
		'sound/mobs/humanoids/human/scream/femalescream_1.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_2.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_3.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_4.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_5.ogg',
	)


/datum/scream_type/human_masc
	name = "Masculine Human Scream"
	male_screamsounds = list(
		'modular_bubber/sound/skyrat/emotes/voice/scream_m1.ogg',
		'modular_bubber/sound/skyrat/emotes/voice/scream_m2.ogg',
		'sound/mobs/humanoids/human/scream/malescream_1.ogg',
		'sound/mobs/humanoids/human/scream/malescream_2.ogg',
		'sound/mobs/humanoids/human/scream/malescream_3.ogg',
		'sound/mobs/humanoids/human/scream/malescream_4.ogg',
		'sound/mobs/humanoids/human/scream/malescream_5.ogg',
		'sound/mobs/humanoids/human/scream/malescream_6.ogg',
	)
	female_screamsounds = null

/datum/scream_type/human_femme
	name = "Feminine Human Scream"
	male_screamsounds = list(
		'sound/mobs/humanoids/human/scream/femalescream_1.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_2.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_3.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_4.ogg',
		'sound/mobs/humanoids/human/scream/femalescream_5.ogg',
		'modular_bubber/sound/skyrat/emotes/voice/scream_f1.ogg',
		'modular_bubber/sound/skyrat/emotes/voice/scream_f2.ogg',
	)
	female_screamsounds = null

/datum/scream_type/robotic
	name = "Robotic Scream"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/voice/scream_silicon.ogg')
	female_screamsounds = null

/datum/scream_type/wilhelm
	name = "Classic Scream"
	male_screamsounds = list('sound/mobs/humanoids/human/scream/wilhelm_scream.ogg')
	female_screamsounds = null

/datum/scream_type/lizard
	name = "Lizard Scream"
	male_screamsounds = list(
		'sound/mobs/humanoids/lizard/lizard_scream_1.ogg',
		'sound/mobs/humanoids/lizard/lizard_scream_2.ogg',
		'sound/mobs/humanoids/lizard/lizard_scream_3.ogg',
	)
	female_screamsounds = null

/datum/scream_type/lizard2
	name = "Lizard Scream 2"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/voice/scream_lizard.ogg')
	female_screamsounds = null

/datum/scream_type/cat
	name = "Cat Scream"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/voice/scream_cat.ogg')
	female_screamsounds = null

/datum/scream_type/moth
	name = "Moth Scream"
	male_screamsounds = list(
		'modular_bubber/sound/skyrat/emotes/voice/scream_moth.ogg',
		'sound/mobs/humanoids/moth/scream_moth.ogg',
	)
	female_screamsounds = null

/datum/scream_type/jelly
	name = "Jelly Scream"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/emotes/jelly_scream.ogg')
	female_screamsounds = null

/datum/scream_type/xeno
	name = "Xeno Scream"
	male_screamsounds = list(
		'sound/mobs/non-humanoids/hiss/hiss6.ogg',
		'modular_bubber/sound/skyrat/xenos/alien_roar1.ogg',
		'modular_bubber/sound/skyrat/xenos/alien_roar2.ogg',
	)
	female_screamsounds = null

/datum/scream_type/raptor //This is the Teshari scream ported from CitRP which was a cockatoo scream edited by BlackMajor.
	name = "Raptor Scream"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/emotes/raptorscream.ogg')
	female_screamsounds = null

/datum/scream_type/rodent //Ported from Polaris/Virgo.
	name = "Rodent Scream"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/emotes/rodentscream.ogg')
	female_screamsounds = null

/datum/scream_type/chicken
	name = "Chicken Scream"
	male_screamsounds = list('sound/mobs/non-humanoids/chicken/bagawk.ogg')
	female_screamsounds = null

/datum/scream_type/ethereal
	name = "Ethereal Scream"
	male_screamsounds = list(
		'sound/mobs/humanoids/ethereal/ethereal_scream_1.ogg',
		'sound/mobs/humanoids/ethereal/ethereal_scream_2.ogg',
		'sound/mobs/humanoids/ethereal/ethereal_scream_3.ogg',
		'sound/mobs/humanoids/ethereal/lustrous_scream_1.ogg',
		'sound/mobs/humanoids/ethereal/lustrous_scream_2.ogg',
		'sound/mobs/humanoids/ethereal/lustrous_scream_3.ogg',
		)
	female_screamsounds = null

/datum/scream_type/zombie
	name = "Zombie Scream"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/emotes/zombie_scream.ogg')
	female_screamsounds = null

/datum/scream_type/monkey
	name = "Monkey Scream"
	male_screamsounds = list(
		'modular_bubber/sound/skyrat/emotes/voice/scream_monkey.ogg',
		'sound/mobs/non-humanoids/monkey/monkey_screech_1.ogg',
		'sound/mobs/non-humanoids/monkey/monkey_screech_2.ogg',
		'sound/mobs/non-humanoids/monkey/monkey_screech_3.ogg',
		'sound/mobs/non-humanoids/monkey/monkey_screech_4.ogg',
		'sound/mobs/non-humanoids/monkey/monkey_screech_5.ogg',
		'sound/mobs/non-humanoids/monkey/monkey_screech_6.ogg',
		'sound/mobs/non-humanoids/monkey/monkey_screech_7.ogg',
	)
	female_screamsounds = null

/datum/scream_type/gorilla
	name = "Gorilla Scream"
	male_screamsounds = list('sound/mobs/non-humanoids/gorilla/gorilla.ogg')
	female_screamsounds = null

/datum/scream_type/skeleton
	name = "Skeleton Scream"
	male_screamsounds = list('modular_bubber/sound/skyrat/emotes/voice/scream_skeleton.ogg')
	female_screamsounds = null

/datum/scream_type/plasmaman
	name = "Plasmaman Scream"
	male_screamsounds = list(
		'sound/mobs/humanoids/plasmaman/plasmeme_scream_1.ogg',
		'sound/mobs/humanoids/plasmaman/plasmeme_scream_2.ogg',
		'sound/mobs/humanoids/plasmaman/plasmeme_scream_3.ogg')
	female_screamsounds = null

// ---------------------------------------------------------------------------
// Global list population
// ---------------------------------------------------------------------------

/// Fills GLOB.laugh_types / GLOB.scream_types (name -> typepath) for the
/// preference dropdowns. Called from global_vars::Initialize() — the GLOBAL_LIST_EMPTY
/// lists don't exist yet during subsystem PreInit.
/proc/port_init_emote_voice_types()
	for(var/spath in subtypesof(/datum/scream_type))
		var/datum/scream_type/S = new spath()
		GLOB.scream_types[S.name] = spath
	sort_list(GLOB.scream_types, GLOBAL_PROC_REF(cmp_typepaths_asc))

	for(var/spath in subtypesof(/datum/laugh_type))
		var/datum/laugh_type/L = new spath()
		GLOB.laugh_types[L.name] = spath
	sort_list(GLOB.laugh_types, GLOBAL_PROC_REF(cmp_typepaths_asc))