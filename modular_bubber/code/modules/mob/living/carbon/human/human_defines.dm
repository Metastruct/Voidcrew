// Vars the port adds to /mob/living/carbon/human, declared here so human_defines.dm is
// left alone.

/mob/living/carbon/human
	/// Enables the emissive eye overlay for this character.
	var/emissive_eyes = FALSE
	/// Selected laugh voice type (character_laugh preference); null falls back to the species laugh.
	var/datum/laugh_type/selected_laugh
	/// Selected scream voice type (character_scream preference); null falls back to the species scream.
	var/datum/scream_type/selected_scream
