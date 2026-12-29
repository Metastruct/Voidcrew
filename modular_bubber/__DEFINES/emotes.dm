// Emote port (Bubberstation modular_skyrat/modules/emotes) shared defines.

// Name -> typepath maps of the selectable laugh/scream voice types, filled by
// port_init_emote_voice_types() from global_vars::Initialize() (the GLOBAL_LIST_EMPTY
// lists aren't ready during subsystem PreInit).
// Used by /datum/preference/choiced/laugh and /datum/preference/choiced/scream.
GLOBAL_LIST_EMPTY(laugh_types)
GLOBAL_LIST_EMPTY(scream_types)

// Tongue-pink for the ported tongue emote overlay (Bubber's colors.dm).
#define COLOR_TONGUE_PINK "#ff6ea0"