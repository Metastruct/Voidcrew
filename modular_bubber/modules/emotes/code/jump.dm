// Jump emote tweaks: a lower cooldown, plus the "landing drift" that nudges
// you off-center when you spam-jump in place.
//
// PORTED FROM: Bubberstation code/modules/mob/emote.dm (META EDIT - JUMP_LANDING_DRIFT)
//
// The per-jump bounce animation itself (jump_animation) already exists in
// Voidcrew's core /datum/emote/jump; only the drift and the cooldown are added
// here. The run_emote hook that calls apply_jump_landing_drift() is an inline
// PORT EDIT in code/modules/mob/emote.dm, since procs can't be redefined.

/// Offset source key for the pixel offset applied while jump-emote-spamming.
#define JUMP_LANDING_DRIFT_OFFSET "jump_landing_drift"

/datum/emote/jump
	cooldown = 0
	/// Per-mob jump-spam tracking: mob -> list(streak count, world.time of last jump)
	var/list/jump_spam_state = list()

#define JUMP_DRIFT_REPEAT_WINDOW (2 SECONDS)
#define JUMP_DRIFT_STREAK_THRESHOLD 6
/// Nudges the mob 1-2px off-center via the offset-stacking system, but only once they've jumped several times in a row, so spamming jump in place doesn't keep landing on the exact same spot. The next jump after the streak lapses snaps back to center.
/datum/emote/jump/proc/apply_jump_landing_drift(mob/user)
	if(!isliving(user))
		return
	var/mob/living/living_user = user
	var/list/state = jump_spam_state[living_user]
	var/is_repeat = state && (world.time - state[2] <= JUMP_DRIFT_REPEAT_WINDOW)

	if(!is_repeat)
		jump_spam_state[living_user] = list(1, world.time)
		living_user.remove_offsets(JUMP_LANDING_DRIFT_OFFSET)
		return

	var/streak = state[1] + 1
	jump_spam_state[living_user] = list(streak, world.time)
	if(streak < JUMP_DRIFT_STREAK_THRESHOLD)
		return

	living_user.add_offsets(JUMP_LANDING_DRIFT_OFFSET, x_add = pick(-2, -1, 1, 2), y_add = pick(-2, -1, 1, 2))
#undef JUMP_DRIFT_REPEAT_WINDOW
#undef JUMP_DRIFT_STREAK_THRESHOLD

#undef JUMP_LANDING_DRIFT_OFFSET
