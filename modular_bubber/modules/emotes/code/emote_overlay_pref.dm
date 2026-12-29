// Game preference controlling the overlay emotes (*sweatdrop, *exclaim, ...).
//
// PORTED FROM: modular_skyrat/master_files/code/modules/client/preferences/emote_overlay.dm

/datum/preference/toggle/do_emote_overlay
	category = PREFERENCE_CATEGORY_GAME_PREFERENCES
	default_value = TRUE
	savefile_key = "do_emote_overlay"
	savefile_identifier = PREFERENCE_PLAYER