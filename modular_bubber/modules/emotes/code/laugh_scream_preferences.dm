// Character preferences for the selectable laugh/scream voice types.
//
// PORTED FROM: modular_skyrat/master_files/code/modules/client/preferences/laugh.dm
// and scream.dm. The exported TGUI features live in
// tgui/packages/meta_tgui/preferences/features/laugh_scream.tsx.

/datum/preference/choiced/laugh
	category = PREFERENCE_CATEGORY_NON_CONTEXTUAL
	savefile_identifier = PREFERENCE_CHARACTER
	savefile_key = "character_laugh"

/// Lazy-init guard: the type list is normally primed by global_vars::Initialize(),
/// but compile_constant_data() can run before that, so initialise on demand instead.
/datum/preference/choiced/laugh/init_possible_values()
	if(!length(GLOB.laugh_types))
		port_init_emote_voice_types()
	return sort_list(assoc_to_keys(GLOB.laugh_types), GLOBAL_PROC_REF(cmp_typepaths_asc))

/datum/preference/choiced/laugh/apply_to_human(mob/living/carbon/human/target, value)
	var/laugh_id = GLOB.laugh_types[value]
	if(laugh_id)
		// PORTED FROM Bubber, minus the leak: drop the previous pick first.
		if(target.selected_laugh)
			qdel(target.selected_laugh)
		target.selected_laugh = new laugh_id

/datum/preference/choiced/scream
	category = PREFERENCE_CATEGORY_NON_CONTEXTUAL
	savefile_identifier = PREFERENCE_CHARACTER
	savefile_key = "character_scream"

/// Lazy-init guard, see the laugh preference.
/datum/preference/choiced/scream/init_possible_values()
	if(!length(GLOB.scream_types))
		port_init_emote_voice_types()
	return sort_list(assoc_to_keys(GLOB.scream_types), GLOBAL_PROC_REF(cmp_typepaths_asc))

/datum/preference/choiced/scream/apply_to_human(mob/living/carbon/human/target, value)
	var/scream_id = GLOB.scream_types[value]
	if(scream_id)
		// PORTED FROM Bubber, minus the leak: drop the previous pick first.
		if(target.selected_scream)
			qdel(target.selected_scream)
		target.selected_scream = new scream_id