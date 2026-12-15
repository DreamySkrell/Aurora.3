// Storage tree for the human sidebar: containers expand inline in the sidebar
// instead of opening ItemStorage windows. See INVENTORY_SIDEBAR_PLAN.md.

/// How many containers deep the tree nests before it stops drawing children.
#define SIDEBAR_STORAGE_MAX_DEPTH 4
/// Rebuild the tree at least this often, to catch changes that send no signal (stack amounts, renames).
#define SIDEBAR_STORAGE_REFRESH (2 SECONDS)

/datum/human_toolbar
	/// Show containers in the sidebar tree instead of ItemStorage windows.
	/// Set from the owner's "Containers Open In" preference (see set_tree_storage()).
	var/tree_storage = FALSE
	/// Containers the user has expanded, in the order they were opened.
	var/list/obj/item/storage/open_storage = list()
	/// Containers pinned to the hotkey strip. A pinned container is always expanded.
	var/list/obj/item/storage/pinned_storage = list()
	/// Containers popped out into ItemStorage windows. The tree shows only their header row.
	var/list/obj/item/storage/popped_storage = list()
	/// Every container drawn in the last tree the client was sent. Actions are validated against it.
	var/list/obj/item/storage/shown_storage = list()
	/// Containers whose signals we listen to: shown, expanded or pinned.
	var/list/obj/item/storage/watched_storage = list()
	/// Set when a watched container changes; the next flush rebuilds the tree.
	var/storage_dirty = TRUE
	var/last_storage_build = 0
	var/last_storage_roots
	var/last_storage_snapshot
	var/last_storage_sprites

/// The sidebar that shows this mob's storage, if storage opens in the sidebar for them.
/mob/proc/get_storage_sidebar()
	var/datum/human_toolbar/toolbar = hud_used?.toolbar
	if(toolbar?.tree_storage && toolbar.active && toolbar.hud?.mymob == src)
		return toolbar

/// Switch between the storage tree and ItemStorage windows. Containers open in the old mode are closed.
/datum/human_toolbar/proc/set_tree_storage(enabled)
	enabled = !!enabled
	if(tree_storage == enabled)
		return
	var/mob/user = hud?.mymob
	if(user)
		if(enabled)
			// Close any ItemStorage windows; their containers can be reopened in the sidebar.
			for(var/datum/tgui/ui as anything in user.tgui_open_uis.Copy())
				if(istype(ui.src_object, /obj/item/storage))
					ui.close()
		else
			for(var/obj/item/storage/container as anything in open_storage.Copy())
				close_storage_node(container)
	tree_storage = enabled
	clear_storage_tree()
	var/datum/tgui/ui = user && SStgui.get_open_ui(user, src)
	if(ui?.initialized)
		// Hide the tree, or send it in full, and refresh the shortcut list either way.
		ui.send_update(enabled ? ui_data(user) : (toolbar_data(user) + list("storageTree" = null, "storageSprites" = null)))

/datum/human_toolbar/proc/clear_storage_tree()
	for(var/obj/item/storage/container as anything in watched_storage)
		unwatch_storage(container)
	watched_storage.Cut()
	open_storage.Cut()
	pinned_storage.Cut()
	popped_storage.Cut()
	shown_storage.Cut()
	storage_dirty = TRUE
	last_storage_roots = null
	last_storage_snapshot = null
	last_storage_sprites = null

/datum/human_toolbar/proc/mark_storage_dirty()
	SIGNAL_HANDLER
	storage_dirty = TRUE
	queue_update()

/datum/human_toolbar/proc/owner_moved()
	SIGNAL_HANDLER
	// Moving can take expanded containers out of reach.
	if(length(open_storage) || length(pinned_storage))
		mark_storage_dirty()

/datum/human_toolbar/proc/is_storage_expanded(obj/item/storage/container)
	return (container in open_storage) || (container in pinned_storage)

/// Whether the tree draws this container's contents: expanded and not popped out into a window.
/datum/human_toolbar/proc/is_storage_drawn(obj/item/storage/container)
	return is_storage_expanded(container) && !(container in popped_storage)

/// Move a container out of the tree into its own ItemStorage window.
/datum/human_toolbar/proc/pop_out_storage(obj/item/storage/container, mob/user)
	if(QDELETED(container) || !container.storage_ui_accessible(user))
		return FALSE
	if(!(container in popped_storage))
		if(!is_storage_expanded(container))
			for(var/obj/item/item in container.contents)
				if(item.on_found(user))
					return FALSE
		open_storage -= container
		popped_storage += container
		watch_storage(container)
		mark_storage_dirty()
	focus_storage_window(container, user)
	return TRUE

/// Open a popped-out container's window, or bring it to the front.
/datum/human_toolbar/proc/focus_storage_window(obj/item/storage/container, mob/user)
	if(!user?.client)
		return
	var/datum/tgui/ui = SStgui.get_open_ui(user, container)
	if(ui?.window)
		winset(user, ui.window.id, "focus=true")
		return
	container.ui_interact(user)

/// Put a popped-out container back in the tree, expanded or collapsed, and close its window.
/datum/human_toolbar/proc/pop_in_storage(obj/item/storage/container, mob/user, expand = TRUE)
	if(!(container in popped_storage))
		return FALSE
	// Out of the list first, so the window's ui_close() doesn't treat this as a plain close.
	popped_storage -= container
	SStgui.get_open_ui(user, container)?.close()
	if(expand && container.storage_ui_accessible(user))
		open_storage |= container
	mark_storage_dirty()
	return TRUE

/// The popped-out window was closed: the container goes back in the tree, collapsed.
/datum/human_toolbar/proc/storage_window_closed(obj/item/storage/container)
	if(!(container in popped_storage))
		return
	popped_storage -= container
	mark_storage_dirty()

/datum/human_toolbar/proc/open_storage_node(obj/item/storage/container, mob/user)
	if(QDELETED(container) || !container.storage_ui_accessible(user))
		return FALSE
	if(is_storage_expanded(container))
		return TRUE
	// Same as show_to(): opening a container can spring whatever is inside.
	for(var/obj/item/item in container.contents)
		if(item.on_found(user))
			return FALSE
	open_storage += container
	watch_storage(container)
	mark_storage_dirty()
	return TRUE

/datum/human_toolbar/proc/close_storage_node(obj/item/storage/container)
	if(!(container in open_storage))
		return FALSE
	open_storage -= container
	mark_storage_dirty()
	return TRUE

/datum/human_toolbar/proc/toggle_storage_pin(obj/item/storage/container, mob/living/carbon/human/H)
	var/pinning = !(container in pinned_storage)
	if(pinning)
		if(!is_carried_by(container, H))
			return FALSE
		pinned_storage += container
		watch_storage(container)
	else
		pinned_storage -= container
	save_storage_pin(container, H, pinning)
	mark_storage_dirty()
	return TRUE

/// Remember a pin on a worn slot, so the next container worn there starts pinned. Held and nested pins are not saved.
/datum/human_toolbar/proc/save_storage_pin(obj/item/storage/container, mob/living/carbon/human/H, pinned)
	var/datum/preferences/prefs = H.client?.prefs
	if(!prefs)
		return
	var/label = H.sidebar_storage_targets()[container]
	if(!label)
		return
	if(pinned)
		if(label in prefs.sidebar_storage_pins)
			return
		prefs.sidebar_storage_pins += label
	else
		if(!(label in prefs.sidebar_storage_pins))
			return
		prefs.sidebar_storage_pins -= label
	prefs.save_preferences()

/// Pin worn containers whose slot the owner pinned before.
/datum/human_toolbar/proc/apply_saved_pins(mob/living/carbon/human/H, list/roots)
	var/list/saved = H.client?.prefs?.sidebar_storage_pins
	if(!length(saved))
		return
	var/list/worn = H.sidebar_storage_targets()
	for(var/obj/item/storage/container in worn)
		if((worn[container] in saved) && !(container in pinned_storage))
			pinned_storage += container
			watch_storage(container)

/datum/human_toolbar/proc/forget_storage(obj/item/storage/container)
	open_storage -= container
	pinned_storage -= container
	popped_storage -= container
	shown_storage -= container
	unwatch_storage(container)
	watched_storage -= container
	mark_storage_dirty()

/datum/human_toolbar/proc/storage_deleted(obj/item/storage/container)
	SIGNAL_HANDLER
	forget_storage(container)

/datum/human_toolbar/proc/storage_closed(obj/item/storage/container)
	SIGNAL_HANDLER
	close_storage_node(container)

/datum/human_toolbar/proc/watch_storage(obj/item/storage/container)
	if(container in watched_storage)
		return
	watched_storage += container
	RegisterSignals(container, list(COMSIG_STORAGE_CONTENTS_CHANGED, COMSIG_MOVABLE_MOVED), PROC_REF(mark_storage_dirty))
	RegisterSignal(container, COMSIG_STORAGE_CLOSED_ALL, PROC_REF(storage_closed))
	RegisterSignal(container, COMSIG_QDELETING, PROC_REF(storage_deleted))

/datum/human_toolbar/proc/unwatch_storage(obj/item/storage/container)
	UnregisterSignal(container, list(COMSIG_STORAGE_CONTENTS_CHANGED, COMSIG_MOVABLE_MOVED, COMSIG_STORAGE_CLOSED_ALL, COMSIG_QDELETING))

/// Listen to exactly the containers the tree depends on.
/datum/human_toolbar/proc/sync_watched_storage()
	var/list/wanted = shown_storage | open_storage | pinned_storage | popped_storage
	for(var/obj/item/storage/container as anything in watched_storage - wanted)
		unwatch_storage(container)
	watched_storage &= wanted
	for(var/obj/item/storage/container as anything in wanted)
		watch_storage(container)

/// Whether thing is inside holder, at any depth.
/proc/is_carried_by(atom/movable/thing, atom/holder)
	var/atom/A = thing
	while(A && !isturf(A))
		if(A == holder)
			return TRUE
		A = A.loc
	return FALSE

/// Drop expanded containers that went out of reach, and pins on containers the owner no longer carries.
/datum/human_toolbar/proc/prune_storage(mob/living/carbon/human/H)
	for(var/obj/item/storage/container as anything in open_storage.Copy())
		if(QDELETED(container) || !container.storage_ui_accessible(H))
			open_storage -= container
	for(var/obj/item/storage/container as anything in pinned_storage.Copy())
		if(QDELETED(container) || !is_carried_by(container, H))
			pinned_storage -= container
	for(var/obj/item/storage/container as anything in popped_storage.Copy())
		if(QDELETED(container) || !container.storage_ui_accessible(H))
			popped_storage -= container

/// Worn and held containers, each with the label of the slot it is in. Ordered by slot.
/mob/living/carbon/human/proc/sidebar_carried_storage()
	var/list/roots = list()
	var/list/targets = sidebar_storage_targets()
	for(var/obj/item/storage/container in targets)
		roots[container] = targets[container]
	for(var/bp in held_item_slots)
		var/datum/inventory_slot/grip = held_item_slots[bp]
		var/obj/item/storage/held = grip?.holding
		if(istype(held) && !roots[held])
			roots[held] = capitalize(grip.display_name || replacetext(parse_zone(bp), "upper ", ""))
	return roots

/// A cheap fingerprint of the tree's roots, so equipping or dropping a container rebuilds the tree.
/datum/human_toolbar/proc/storage_roots_signature(list/roots)
	var/list/parts = list()
	for(var/obj/item/storage/container as anything in roots)
		parts += "[REF(container)]=[roots[container]]"
	return jointext(parts, ";")

/datum/human_toolbar/proc/storage_tree_data(mob/living/carbon/human/H, list/roots)
	prune_storage(H)
	var/list/sprites = list()
	var/list/shown = list()
	var/list/pinned = list()
	var/list/carried = list()
	var/list/nearby = list()
	for(var/obj/item/storage/container as anything in pinned_storage)
		pinned += list(container.sidebar_node(H, src, 0, roots[container] || container.sidebar_location(H), sprites, shown))
	for(var/obj/item/storage/container as anything in roots)
		if(!(container in pinned_storage))
			carried += list(container.sidebar_node(H, src, 0, roots[container], sprites, shown))
	// Expanded or popped-out containers not drawn yet: on the floor, held by someone else, or in an organ.
	for(var/obj/item/storage/container as anything in open_storage | popped_storage)
		if(container in shown)
			continue
		// A child of a collapsed container. It shows again when its parent expands.
		if(istype(container.loc, /obj/item/storage))
			continue
		var/list/node = container.sidebar_node(H, src, 0, container.sidebar_location(H), sprites, shown)
		if(is_carried_by(container, H))
			carried += list(node)
		else
			nearby += list(node)
	shown_storage = shown
	sync_watched_storage()
	return list("pinned" = pinned, "carried" = carried, "nearby" = nearby, "sprites" = sprites)

/**
 * The storage part of a toolbar update, or null when nothing changed.
 * Tree and sprites are separate keys: the tree changes often, the sprite table rarely.
 */
/datum/human_toolbar/proc/storage_update(mob/living/carbon/human/H, force = FALSE)
	if(!tree_storage)
		return null
	var/list/roots = H.sidebar_carried_storage()
	var/roots_signature = storage_roots_signature(roots)
	var/stale = world.time - last_storage_build >= SIDEBAR_STORAGE_REFRESH
	if(!force && !storage_dirty && !stale && roots_signature == last_storage_roots)
		return null
	storage_dirty = FALSE
	last_storage_build = world.time
	if(roots_signature != last_storage_roots)
		apply_saved_pins(H, roots)
	last_storage_roots = roots_signature
	var/list/tree = storage_tree_data(H, roots)
	var/list/sprites = tree["sprites"]
	tree -= "sprites"
	. = list()
	var/tree_snapshot = json_encode(tree)
	if(force || tree_snapshot != last_storage_snapshot)
		last_storage_snapshot = tree_snapshot
		.["storageTree"] = tree
	var/sprite_keys = jointext(sort_list(sprites), ";")
	if(force || sprite_keys != last_storage_sprites)
		last_storage_sprites = sprite_keys
		.["storageSprites"] = sprites
	if(!length(.))
		return null

/// Find a container the client may act on: one drawn in the tree, or one inside an expanded container.
/datum/human_toolbar/proc/locate_storage(ref)
	var/obj/item/storage/container = locate(ref)
	if(!istype(container) || QDELETED(container))
		return null
	if(container in shown_storage)
		return container
	var/obj/item/storage/parent = container.loc
	if((parent in shown_storage) && is_storage_expanded(parent))
		return container
	return null

/datum/human_toolbar/proc/storage_act(action, list/params, mob/living/carbon/human/H)
	if(!tree_storage)
		return
	var/obj/item/storage/container = locate_storage(params["ref"])
	if(!container || !container.storage_ui_accessible(H) || H.shared_ui_interaction(container) != UI_INTERACTIVE)
		return TRUE
	var/obj/item/held = H.get_active_hand()
	// Storing and item clicks depend on what the client thought was in hand.
	if((action in list("storeInStorage", "storageItem")) && params["heldRef"] != (held ? REF(held) : null))
		return TRUE
	switch(action)
		if("toggleStorage")
			if(container in popped_storage)
				focus_storage_window(container, H)
			else if(is_storage_expanded(container))
				close_storage_node(container)
			else
				container.open(H)
		if("popOutStorage")
			pop_out_storage(container, H)
		if("popInStorage")
			pop_in_storage(container, H)
		if("pinStorage")
			toggle_storage_pin(container, H)
		if("storeInStorage")
			if(held && held != container)
				H.ClickOn(container, "left=1")
		if("storageItem")
			if(!is_storage_expanded(container))
				return TRUE
			var/obj/item/item = locate(params["item"]) in container.contents
			if(!istype(item))
				return TRUE
			var/list/modifiers = list()
			var/button = params["middle"] ? "middle" : (params["right"] ? "right" : "left")
			modifiers[button] = 1
			for(var/key in list("shift", "alt", "ctrl"))
				if(params[key])
					modifiers[key] = 1
			H.ClickOn(item, list2params(modifiers))
		if("moveStorageItem")
			move_storage_item(container, params, H)
	if(H.get_active_hand() != held)
		H.update_hand_uis()
	return TRUE

/// Drag and drop between two containers in the tree.
/datum/human_toolbar/proc/move_storage_item(obj/item/storage/source, list/params, mob/living/carbon/human/H)
	if(!is_storage_expanded(source))
		return
	var/obj/item/item = locate(params["item"]) in source.contents
	var/obj/item/storage/target = locate_storage(params["target"])
	if(!istype(item) || !target || target == source || target == item)
		return
	if(!target.storage_ui_accessible(H) || H.shared_ui_interaction(target) != UI_INTERACTIVE)
		return
	// A container can't go inside something it holds.
	if(is_carried_by(target, item))
		return
	if(item.item_flags & ITEM_FLAG_NO_MOVE)
		return
	if(!target.can_be_inserted(item))
		return
	source.remove_from_storage(item, target)
	target.handle_item_insertion(item, TRUE, null)
	to_chat(H, SPAN_NOTICE("You move \the [item] from \the [source] to \the [target]."))

// Pinned hotkeys: SHIFT+1-9 in hotkey mode, CTRL+SHIFT+1-9 in both modes (interface/skin.dmf).

/mob/living/carbon/human/verb/draw_pinned_item(slot as num)
	set name = "draw-pinned"
	set hidden = TRUE
	var/datum/human_toolbar/toolbar = get_storage_sidebar()
	toolbar?.draw_pinned(src, slot)

/// The container and item behind pinned hotkey N, numbered the way the sidebar numbers them.
/datum/human_toolbar/proc/pinned_hotkey_target(mob/living/carbon/human/H, slot)
	var/count = 0
	for(var/obj/item/storage/container as anything in pinned_storage)
		// Popped-out containers show no cells in the strip, so they take no numbers.
		if(QDELETED(container) || (container in popped_storage) || !container.storage_ui_accessible(H))
			continue
		var/list/groups = container.storage_ui_groups()
		// Same order as the pinned strip: by name (see sidebar_node()).
		for(var/key in container.storage_ui_keys_by_name(groups))
			if(++count == slot)
				var/list/group = groups[key]
				return list(container, group[1])
	return null

/**
 * Take pinned item N into the active hand.
 * A held item goes back into the same container first, if it fits, so tools can be swapped with one key.
 * A container item opens in place instead.
 */
/datum/human_toolbar/proc/draw_pinned(mob/living/carbon/human/H, slot)
	if(!isnum(slot) || slot < 1 || slot > 9 || H.incapacitated())
		return
	var/list/target = pinned_hotkey_target(H, round(slot))
	if(!target)
		return
	var/obj/item/storage/container = target[1]
	var/obj/item/item = target[2]
	if(H.shared_ui_interaction(container) != UI_INTERACTIVE)
		return
	if(istype(item, /obj/item/storage))
		if(is_storage_expanded(item))
			close_storage_node(item)
		else
			var/obj/item/storage/nested = item
			nested.open(H)
		return
	var/obj/item/held = H.get_active_hand()
	if(held)
		if((held.item_flags & ITEM_FLAG_NO_MOVE) || !container.can_be_inserted(held, TRUE))
			to_chat(H, SPAN_WARNING("Your hand is full, and \the [held] doesn't fit in \the [container]."))
			return
		container.handle_item_insertion(held, FALSE, H)
		if(H.get_active_hand())
			return
	H.ClickOn(item, "left=1")
	H.update_hand_uis()

// Storage nodes

/// The item whose name and sprite stand for this container in the tree.
/obj/item/storage/proc/sidebar_display_item()
	return src

/obj/item/storage/internal/sidebar_display_item()
	return master_item || src

/// Where a container that is not worn or held is, as shown in its tree row.
/obj/item/storage/proc/sidebar_location(mob/user)
	if(isturf(loc))
		return "Floor"
	if(ismob(loc))
		return loc == user ? "Carried" : "Held by [loc]"
	var/atom/holder = loc
	return capitalize(holder?.name)

/obj/item/storage/proc/sidebar_node(mob/user, datum/human_toolbar/toolbar, depth, slot, list/sprites, list/shown)
	shown += src
	var/obj/item/display = sidebar_display_item()
	var/accessible = storage_ui_accessible(user)
	var/open = accessible && toolbar.is_storage_drawn(src)
	var/pinned = (src in toolbar.pinned_storage)
	// Pinned items are sorted by name so their hotkeys stay put when tools are swapped.
	var/list/entries = open ? storage_ui_entries(sprites, by_name = pinned) : null
	var/list/children = list()
	if(open && depth < SIDEBAR_STORAGE_MAX_DEPTH)
		for(var/obj/item/storage/child in contents)
			// Pinned containers are drawn in the pinned strip instead.
			if((child in toolbar.open_storage) && !(child in toolbar.pinned_storage))
				children += list(child.sidebar_node(user, toolbar, depth + 1, null, sprites, shown))
	return list(
		"ref" = REF(src),
		"name" = display.name,
		"slot" = slot,
		"sprite" = sidebar_sprite_key(display, sprites),
		"open" = open,
		"pinned" = pinned,
		"popped" = (src in toolbar.popped_storage),
		"locked" = !storage_ui_unlocked(),
		"capacity" = storage_ui_capacity(entries ? entries["used"] : storage_ui_used()),
		"items" = entries?["items"],
		"children" = children
	)

/**
 * Store a sprite in the update's sprite table and return its key.
 * The key matches icon2base64html()'s cache, so each sprite is encoded once per round.
 */
/proc/sidebar_sprite_key(atom/A, list/sprites)
	if(!A)
		return null
	var/key = "[istype(A.icon, /icon) ? "[REF(A.icon)]" : A.icon]:[A.icon_state]"
	if(!sprites[key])
		sprites[key] = icon2base64html(A, TRUE)
	return key

#undef SIDEBAR_STORAGE_MAX_DEPTH
#undef SIDEBAR_STORAGE_REFRESH
