// Modular shelves: a gun rack and a standard shelf. The cargo shelf lives in
// voidcrew/modules/storage/cargo_shelf.dm; this file no longer defines one.

/obj/item/rack_parts/gun
	name = "gun rack parts"
	desc = "Parts of a gun rack."
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 2)

/obj/item/rack_parts/gun/attack_self(mob/user)
	if(building)
		return
	building = TRUE
	to_chat(user, span_notice("You start constructing a gun rack..."))
	if(do_after(user, 50, target = user, progress=TRUE))
		if(!user.temporarilyRemoveItemFromInventory(src))
			return
		var/obj/structure/rack/gunrack/R = new /obj/structure/rack/gunrack(get_turf(src))
		user.visible_message("<span class='notice'>[user] assembles \a [R].\
			</span>", span_notice("You assemble \a [R]."))
		R.add_fingerprint(user)
		qdel(src)
	building = FALSE

/obj/structure/rack/gunrack/atom_deconstruct(disassembled = TRUE)
	set_density(FALSE)
	var/obj/item/rack_parts/gun/newparts = new(loc)
	transfer_fingerprints_to(newparts)
	qdel(src)

/obj/item/rack_parts/shelf
	name = "shelf parts"
	desc = "Parts of a standard shelf."
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 2)

/obj/item/rack_parts/shelf/attack_self(mob/user)
	if(building)
		return
	building = TRUE
	to_chat(user, span_notice("You start constructing a standard shelf..."))
	if(do_after(user, 50, target = user, progress=TRUE))
		if(!user.temporarilyRemoveItemFromInventory(src))
			return
		var/obj/structure/rack/shelf/R = new /obj/structure/rack/shelf(get_turf(src))
		user.visible_message("<span class='notice'>[user] assembles \a [R].\
			</span>", span_notice("You assemble \a [R]."))
		R.add_fingerprint(user)
		qdel(src)
	building = FALSE

/obj/structure/rack/shelf/atom_deconstruct(disassembled = TRUE)
	set_density(FALSE)
	var/obj/item/rack_parts/shelf/newparts = new(loc)
	transfer_fingerprints_to(newparts)
	qdel(src)

