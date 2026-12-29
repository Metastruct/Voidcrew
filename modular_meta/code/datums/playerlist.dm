// Player list world-topic endpoint, ported from Bubber's modular_zzmeta.
//
// Exposes a JSON list of in-game players (name, job, AFK, headshot) via the standard
// `?playerlist` world topic, for external tooling such as a website status page.
//
// PORTED FROM: Bubberstation modular_zzmeta/code/datums/playerlist.dm
//
// Headshots: Bubber stores a player-uploaded image URL in `dna.features["headshot"]`.
// Voidcrew has no such upload preference (yet), so when it's absent we fall back to
// rendering the character with `getFlatIcon()` - the same renderer behind the
// security-record / wanted-poster mugshots - and hand back a base64 PNG data URI.
// The image is the full standing sprite, so the consumer crops to the head/shoulders
// (the head sits in the top ~half of the 32x32 sprite).

/// Cache lifetime for a generated mugshot
#define META_HEADSHOT_CACHE_TIME 2 MINUTES

/mob/living
	/// Cached `data:image/png;base64,...` mugshot for the player list.
	var/meta_headshot_cache
	/// `world.time` the cache was built at.
	var/meta_headshot_cache_time = 0

/datum/world_topic/playerlist
	keyword = "playerlist"

/datum/world_topic/playerlist/Run(list/input)
	. = list()
	for(var/client/player_client as anything in GLOB.clients)
		var/mob/character = player_client.mob
		// Skip lobby/character-setup connections - there's nothing to report yet.
		if(!istype(character) || isnewplayer(character) || !character.mind)
			continue

		var/list/entry = list()
		entry["ckey"] = player_client.ckey
		entry["name"] = character.real_name || character.name
		entry["job"] = character.mind.assigned_role?.title
		entry["afk"] = !!player_client.is_afk()
		entry["observing"] = isobserver(character)

		var/headshot = meta_playerlist_headshot(character)
		if(headshot)
			entry["headshot"] = headshot

		. += list(entry)

/// A player-supplied headshot URL if the character has one (Bubber's `headshot` DNA
/// feature, not yet ported as a preference, so normally absent), otherwise a freshly
/// rendered mugshot data URI. Returns null when neither is available.
/proc/meta_playerlist_headshot(mob/living/character)
	if(!isliving(character))
		return null

	if(ishuman(character))
		var/mob/living/carbon/human/human = character
		var/uploaded = human.dna?.features?["headshot"]
		if(istext(uploaded) && length(uploaded))
			return uploaded

	if(character.meta_headshot_cache && world.time < character.meta_headshot_cache_time + META_HEADSHOT_CACHE_TIME)
		return character.meta_headshot_cache

	// Force a south-facing render so the headshot is consistent regardless of where the
	// character happens to be looking (same trick as `record.make_photo()`).
	var/mutable_appearance/appearance = new(character.appearance)
	appearance.setDir(SOUTH)

	// Height is drawn in-game with two cooperating pieces: per-overlay pixel offsets for
	// upper/lower body items, and displacement-map filters that stretch the body sprite
	// itself. getFlatIcon() can't apply filters, so the offsets alone would leave
	// hair/eyes/hats floating off the unstretched base sprite. Strip the offsets back
	// out (on copies - the live mob's overlays are shared with the appearance copy - so
	// the player's real appearance is never touched) and let the sprite render as
	// originally designed.
	if(ishuman(character))
		var/mob/living/carbon/human/human = character
		var/list/height_offsets = GLOB.human_heights_to_offsets?["[human.mob_height]"]
		if(length(height_offsets) && (height_offsets[1] || height_offsets[2]))
			appearance.overlays = meta_strip_height_offsets(appearance.overlays, height_offsets[1], height_offsets[2])
			appearance.underlays = meta_strip_height_offsets(appearance.underlays, height_offsets[1], height_offsets[2])

	// `no_anim` keeps animated overlays (e.g. the typing indicator) from turning the flat
	// icon into a multi-frame icon, which `icon2base64()` would export as every frame
	// tiled side by side.
	var/icon/rendered = getFlatIcon(appearance, no_anim = TRUE)
	if(!rendered || !rendered.Width() || !rendered.Height())
		return null

	// getFlatIcon() ignores the mob's transform matrix, so scale the render by the
	// character's body size to match how they actually look in-game.
	if(character.current_size != 1)
		rendered.Scale(
			max(1, round(rendered.Width() * character.current_size)),
			max(1, round(rendered.Height() * character.current_size)),
		)

	var/result = "data:image/png;base64,[icon2base64(rendered)]"
	character.meta_headshot_cache = result
	character.meta_headshot_cache_time = world.time
	return result

/// Recursively strips the `apply_height()` upper/lower body pixel offsets from a list of
/// overlay appearances. Returns a new list of adjusted *copies* - `new(X.appearance)`
/// copies the overlay list but shares the overlay objects with the live mob, so
/// adjusting in place would corrupt the character's real on-screen appearance.
/proc/meta_strip_height_offsets(list/overlays, upper, lower)
	var/list/stripped = list()
	for(var/image/overlay as anything in overlays)
		var/image/copy = new(overlay)
		if(copy.pixel_z == upper)
			copy.pixel_z -= upper
		else if(copy.pixel_z == lower)
			copy.pixel_z -= lower
		if(copy.overlays?.len)
			copy.overlays = meta_strip_height_offsets(copy.overlays, upper, lower)
		if(copy.underlays?.len)
			copy.underlays = meta_strip_height_offsets(copy.underlays, upper, lower)
		stripped += copy
	return stripped

#undef META_HEADSHOT_CACHE_TIME
