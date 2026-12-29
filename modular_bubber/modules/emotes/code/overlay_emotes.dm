// Overlay emotes + emote bodypart overlays, ported from Bubberstation:
// - modular_skyrat/modules/emotes/code/additionalemotes/overlay_emote.dm
// - code/modules/mob/living/emote.dm (tongue/drool overlay usage)
// - code/datums/bodypart_overlays/emote_bodypart_overlay.dm (drool/tongue/blush)
//
// PORTED FROM: modular_skyrat/modules/emotes/code/additionalemotes/overlay_emote.dm
//
// Adaptation notes vs. Bubber:
// - Bubber's `layers = list(EXTERNAL_ADJACENT = BODY_ADJ_LAYER)` bodypart-overlay
//   API is Voidcrew's bitflag `layers`, so the drool/tongue overlays use
//   `layers = EXTERNAL_FRONT` / `EXTERNAL_ADJACENT` directly.
// - `isteshari()` doesn't exist here; the realize emote uses is_species().

// ---------------------------------------------------------------------------
// Overlay emotes (flicked icon above the head)
// ---------------------------------------------------------------------------

/datum/emote
	/// Icon file for the overlay emotes (*sweatdrop, *exclaim, ...).
	var/overlay_emote = 'modular_bubber/icons/skyrat/effects/overlay_effects.dmi'

///Players can hide the emote overlays with a game preference.
/datum/emote/proc/get_toggle(mob/living/user)
	if(user.client)
		if(!user.client.prefs.read_preference(/datum/preference/toggle/do_emote_overlay))
			return FALSE
	return TRUE

/datum/emote/living/sweatdrop
	key = "sweatdrop"
	key_third_person = "sweatdrops"

/datum/emote/living/sweatdrop/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(isliving(user) && get_toggle(user))
		var/mutable_appearance/overlay = mutable_appearance(overlay_emote, "sweatdrop", ABOVE_MOB_LAYER)
		overlay.pixel_x = 10
		overlay.pixel_y = 10
		user.flick_overlay_static(overlay, 50)
		playsound(get_turf(user), 'modular_bubber/sound/skyrat/emotes/emotes/sweatdrop.ogg', 25, TRUE)

/datum/emote/living/exclaim
	key = "exclaim"
	key_third_person = "exclaims"

/datum/emote/living/exclaim/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(isliving(user) && get_toggle(user))
		var/mutable_appearance/overlay = mutable_appearance(overlay_emote, "exclamation", ABOVE_MOB_LAYER)
		overlay.pixel_x = 10
		overlay.pixel_y = 28
		user.flick_overlay_static(overlay, 50)
		playsound(get_turf(user), 'sound/machines/chime.ogg', 25, TRUE)

/datum/emote/living/question
	key = "question"
	key_third_person = "questions"

/datum/emote/living/question/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(isliving(user) && get_toggle(user))
		var/mutable_appearance/overlay = mutable_appearance(overlay_emote, "question", ABOVE_MOB_LAYER)
		overlay.pixel_x = 10
		overlay.pixel_y = 28
		user.flick_overlay_static(overlay, 50)
		playsound(get_turf(user), 'modular_bubber/sound/skyrat/emotes/emotes/question.ogg', 25, TRUE)

/datum/emote/living/realize
	key = "realize"
	key_third_person = "realizes"

/datum/emote/living/realize/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(isliving(user) && get_toggle(user))
		var/mutable_appearance/overlay = mutable_appearance(overlay_emote, "realize", ABOVE_MOB_LAYER)
		if(is_species(user, /datum/species/human/teshari))
			overlay.pixel_y = 10
		else
			overlay.pixel_y = 15
		user.flick_overlay_static(overlay, 50)
		playsound(get_turf(user), 'modular_bubber/sound/skyrat/emotes/emotes/realize.ogg', 25, TRUE)

/datum/emote/living/annoyed
	key = "annoyed"
	key_third_person = "is annoyed"

/datum/emote/living/annoyed/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(isliving(user) && get_toggle(user))
		var/mutable_appearance/overlay = mutable_appearance(overlay_emote, "annoyed", ABOVE_MOB_LAYER)
		overlay.pixel_x = 10
		overlay.pixel_y = 10
		user.flick_overlay_static(overlay, 50)
		playsound(get_turf(user), 'modular_bubber/sound/skyrat/emotes/emotes/annoyed.ogg', 25, TRUE)

// ---------------------------------------------------------------------------
// Emote bodypart overlays (drool, tongue) + tongue emote + drool overlay usage
// ---------------------------------------------------------------------------

///Animated drool under the mouth, drawn in front of the body.
/datum/bodypart_overlay/simple/emote/drool
	icon_state = "drool"
	layers = EXTERNAL_FRONT
	draw_color = COLOR_BLUE_LIGHT
	offset_key = OFFSET_FACE
	attached_body_zone = BODY_ZONE_HEAD

///Tongue sticking out, drawn adjacent like the blush.
/datum/bodypart_overlay/simple/emote/tongue
	icon_state = "tongue"
	layers = EXTERNAL_ADJACENT
	draw_color = COLOR_TONGUE_PINK
	offset_key = OFFSET_FACE
	attached_body_zone = BODY_ZONE_HEAD

///Blushes tinted by blood color instead of flat pink (slimes, blood-deficient humans...).
/datum/bodypart_overlay/simple/emote/blush/color_image(image/overlay, layer, obj/item/bodypart/limb)
	var/base_color = limb.owner?.get_bloodtype()?.get_damage_color(limb.owner)
	if(!base_color)
		return ..()

	var/list/blood_hsl = rgb2num(base_color, COLORSPACE_HSL)
	// take blood color then just make it a lot brighter and desaturate it a bit
	blood_hsl[2] = max(0, blood_hsl[2] - 20)
	blood_hsl[3] = min(100, blood_hsl[3] + 30)

	overlay.color = rgb(blood_hsl[1], blood_hsl[2], blood_hsl[3], space = COLORSPACE_HSL)
	overlay.alpha = 200

///The drool emote now shows the drool overlay for 5.2 seconds.
/datum/emote/living/drool/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/human_user = user
	QDEL_IN(human_user.give_emote_overlay(/datum/bodypart_overlay/simple/emote/drool), 5.2 SECONDS)

/datum/emote/living/tongue
	key = "tongue"
	key_third_person = "tongues"
	message = "sticks their tongue out."

/datum/emote/living/tongue/run_emote(mob/user, params, type_override, intentional)
	if(!ishuman(user))
		. = ..()
		return
	var/mob/living/carbon/human/human_user = user
	if(!human_user.get_organ_slot(ORGAN_SLOT_TONGUE))
		to_chat(human_user, span_warning("You don't have a tongue!"))
		return
	. = ..()
	QDEL_IN(human_user.give_emote_overlay(/datum/bodypart_overlay/simple/emote/tongue), 5.2 SECONDS)