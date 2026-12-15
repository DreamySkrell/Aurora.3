# Inventory tree sidebar: design and implementation plan

Mockup (interactive): https://claude.ai/artifact/S3CdWuecynfbsoZo6aF14P

## Summary

The sidebar on this branch (`HumanToolbar`) already uses the dead space left of the square map, which is the
right base. The remaining problem is storage: every opened container becomes a floating `ItemStorage` window
over the map. An engineer with a belt, backpack and toolbox open loses a large part of their view.

This plan keeps the sidebar and changes how storage is shown:

- **Containers open inside the sidebar, as a tree**, not as floating windows. Opening a box inside a backpack
  nests it under the backpack, and the backpack stays open. Several containers can be open at once.
- **Items are small icon cells (about 40px), not labelled tiles.** The name and what a click does appear in one
  info line at the bottom of the sidebar while the item is hovered.
- **Pinned containers** (the tool belt, say) sit in a fixed strip near the top, always open, with optional
  hotkeys.
- **Nearby containers** (a toolbox on the floor, an open crate) appear in the same tree under "Nearby".
- **Worn equipment** folds into a collapsible section, since clothing rarely changes during a round.
- **The map has no HUD drawn over it.**

## Status

- **Phases 1 and 2: done, server side only.** The code is in `code/_onclick/hud/human_toolbar_storage.dm`, with
  hooks in `storage.dm` and `human_toolbar.dm` and a unit test (`human_toolbar_storage_tree`).
- **Phase 3: done, except the worn-equipment grid.** The tree is drawn by
  `tgui/packages/tgui/interfaces/HumanToolbar/StorageTree.tsx`, styled at the end of `HumanToolbar.scss`, and
  wired into the sidebar's "Storage" section. Items can be dragged between containers (the `moveStorageItem`
  action). Holsters, the chassis hatch and pockets stay in a "Pockets" list under the tree. The worn grid is
  not done: the Equipment button still opens the Equipment window.
- **Phase 3b: done.**
  - **Popping out:** any container in the tree can pop out into its own `ItemStorage` window. Use the pop-out
    button on its row, or ctrl-click or middle-click the row.
  - **In the tree:** a popped-out container keeps a header row marked "Window", and clicking that row brings
    the window to the front.
  - **Putting it back:** closing the window puts the container back in the tree, collapsed. The window's
    pop-in button, or the row's, puts it back open.
  - **Nested containers:** opening a container from inside a popped-out window pops it out too.
  - **Hotkeys:** a pinned container that is popped out takes no hotkey numbers while it is out.
  - **Windows preference:** with Windows selected there is no tree, so there is nothing to pop in to.
    Everything opens as a window, as before.
- **Phase 4: done.** The pinned hotkeys are the hidden verb `draw-pinned N`, bound to `SHIFT+1-9` in hotkey
  mode and `CTRL+SHIFT+1-9` in both modes (`interface/skin.dmf`). A pinned container's items are sorted by
  name, so their numbers don't change when a tool is put back. If the active hand is full, the held item goes
  back into the same container first, which makes one key a tool swap. Pressing the key for a container
  opens it in place. The numbers show on the pinned cells.
- **Phase 5: done.**
  - **Containers Open In (Sidebar / Windows):** a new player preference on the UI tab, defaulting to Sidebar.
    It applies at once: switching closes whatever is open in the old mode.
  - **Saved pins:** pins on worn slots are saved per player (not per character) as slot labels, for example
    "Belt", so a container worn there later starts pinned again. Pins on held or nested containers last only
    for the round.
  - **Migration:** `SQL/migrate-2023/V034__sidebar_storage.sql` adds both columns to `ss13_player_preferences`.
  - **Cleanup:** smaller than planned. `ItemStorage` and the `openStorage` shortcuts stay, because the Windows
    preference and the pop-outs need them. With the tree on, the shortcut list now only carries holsters and the
    chassis hatch.
- **Not compiled yet.** BYOND wasn't available when this was written, so it has not been through DreamMaker or
  the test run.

How the code differs from the plan below:
- **Signals instead of a list on each container.** The toolbar listens to the containers it draws:
  `COMSIG_STORAGE_CONTENTS_CHANGED` (sent from `update_storage_ui()`), `COMSIG_STORAGE_CLOSED_ALL`,
  `COMSIG_MOVABLE_MOVED` and `COMSIG_QDELETING`. Storage items get no new var.
- **Equipping and dropping are caught by a fingerprint.** Each update compares a short fingerprint of the
  worn and held containers, so equip, drop and hand changes need no extra signals.
- **Sprites were already cached.** `icon2base64html()` already caches by icon and icon_state, so encoding isn't
  the cost. The cost is sending the same data URIs again. The tree now refers to sprites by key, and a
  separate `storageSprites` table is sent only when the set of sprites changes.
- **Periodic rebuild.** The tree is rebuilt at least every 2 seconds, to catch changes that send no signal,
  such as stack amounts and renames. It is only sent if it changed.
- **Holsters and the IPC chassis hatch** stay in the existing `storage` shortcut list. They are not tree nodes.

## Sidebar layout, top to bottom

| Section | Contents | Notes |
|---|---|---|
| Status | Body doll (damage colours + aim zone in one widget), health/stamina/air bars, status chips | Merges the existing `TargetingDoll` and health doll |
| Intents and actions | Help/Disarm/Grab/Harm; Run/Walk, Throw, Drop, Resist, Rest | Already exists; make it more compact |
| Hands | Two large slots, active one highlighted, swap button | Already exists (`sidebar_hands()`) |
| Pinned | Containers the player pinned, always open, item cells numbered for hotkeys | New |
| Carried | Tree of carried containers: back, belt, suit storage, webbing, held containers | Replaces "Quick Storage" shortcuts |
| Nearby | Containers within reach that are not carried | New |
| Worn | Collapsible grid of equipment slots, including pockets | Replaces the floating Equipment window by default |
| Info line | Name and what clicking does for the hovered item | New |

The sidebar scrolls when it overflows. Sections can be collapsed, and their collapsed state is kept per client.

## What already exists on this branch

- `code/_onclick/hud/human_toolbar.dm`: `/datum/human_toolbar`, the TGUI datum for the sidebar. It is docked
  into `mapwindow.hud_toolbar`, and `layout_human_toolbar()` sizes the map next to it. Updates are coalesced:
  data is sent only when the JSON snapshot changes.
- `sidebar_storage_targets()` / `sidebar_storage_data()`: list worn storage (back, belt, pocket storage,
  holsters, webbing, the IPC chassis hatch) as shortcuts. The `openStorage` action calls `container.open(H)`,
  which opens a floating window.
- `code/game/objects/items/weapons/storage/storage.dm`: the storage UI is TGUI now (`ItemStorage`). Most of the
  data the tree needs is already there: `storage_ui_groups()`, `storage_ui_item_detail()`, `storage_ui_capacity()`,
  `storage_ui_accessible()` (adjacency plus locked parent containers), `can_be_inserted()`, and an `ItemStorage`
  `ui_act` that routes item clicks through `usr.ClickOn(item, modifiers)`.
- `code/modules/mob/living/carbon/human/equipment_menu.dm`: the Equipment window and pocket data
  (`pocket_slot_data()`, `headtail_pocket_data()`).

The main change is moving storage contents out of per-container `ItemStorage` windows and into the
`HumanToolbar` data.

## Implementation

### Phase 1: storage tree data (DM)

1. **Track which containers each user has open.** Add `var/list/open_storage_refs` (an ordered list of refs) to
   `/datum/human_toolbar`. Opening, closing and pinning a container only edits this list; no window is opened.
   Keep it per toolbar datum, since it is UI state and not item state.

2. **Collect the tree's root containers.** Generalise `sidebar_storage_targets()` into
   `sidebar_storage_roots()`. It should return containers carried by the mob, including in hands (only
   `/obj/item/storage`, `/obj/item/storage/internal`, holsters and the chassis hatch), each tagged with its slot
   label.

3. **Serialise the tree.** Add `/obj/item/storage/proc/sidebar_node(mob/user, list/open_refs, depth)`, built
   on `storage_ui_groups()`:
   ```
   list(
     "ref", "name", "slot", "sprite",
     "used", "capacity",            // numbers, not the preformatted "3 / 7 slots"
     "open" = (REF(src) in open_refs),
     "items" = open ? list(list("ref","name","sprite","count","detail","container"), ...) : null,
     "children" = list(sidebar_node(child) for each open child container)
   )
   ```
   - Send `items` only for open nodes. A closed node is one row of header data.
   - Recurse only into children that are open. Cap the depth at 4 (backpack > box > pouch > ... is enough) to
     stop pathological nesting.
   - Reuse `storage_ui_accessible(user)` on every node so locked lockboxes and closed parents behave as they do
     today.

4. **Add the tree to `ui_data`.** Add `"pinned"`, `"carried"` and `"nearby"` lists to `/datum/human_toolbar/ui_data`.
   Remove `"storage"` (the shortcut list) once the frontend has switched over.

5. **Nearby containers.** Scan `orange(1, H)` (reach range) for `/obj/item/storage` that pass
   `storage_ui_accessible(H)` and are not already in the carried tree. To keep the list short, list a nearby
   container only if it is open or the player clicked it. Clicking a container on the map would add it to
   `open_storage_refs` instead of opening a window. Closets and crates are not `/obj/item/storage`: they dump
   their contents onto the turf when opened, so they are out of scope here (see Open questions).

6. **Actions on `/datum/human_toolbar/ui_act`:**
   - `toggleStorage(ref)`: open or close a node. Validate the ref against the current roots and their
     descendants, and check `storage_ui_accessible`. On first open, run the `on_found()` loop from
     `show_to()` (it handles booby traps, mousetraps and similar) and play `use_sound`.
   - `pinStorage(ref)`: add or remove the container from `pinned_refs`.
   - `storageItem(containerRef, itemRef, modifiers)`: same checks as the existing `ItemStorage` `"item"`
     branch: the item's `loc` must be the container, and the click goes through `usr.ClickOn(item, ...)`. This
     keeps every existing item interaction working (taking an item, using the held item on it, alt-click, and
     so on).
   - `storageStore(containerRef)`: the existing `"store"` branch. Clicking a container's header while holding
     an item calls `usr.ClickOn(container)`.
   - Every action re-checks the `heldRef` guard already used in `ItemStorage` so that clicks on stale data are
     ignored.

7. **Pause the floating windows.** Change `/obj/item/storage/proc/open(mob/user)` (and `show_to()`): if the user
   has an active `human_toolbar`, add the container to `open_storage_refs` and queue a toolbar update instead of
   calling `ui_interact()`. Keep `ItemStorage` as the fallback for mobs without the sidebar (non-humans,
   observers, or the sidebar turned off). `close()` and `close_all()` must also remove the ref from every
   toolbar that has it open. Use a lazy list on the storage item listing the toolbar datums that have it open,
   so closing does not need to scan every client.

### Phase 2: updates and performance

The toolbar currently rebuilds all of its data and compares JSON snapshots. Adding container contents makes
those snapshots much larger and moving items much more frequent, so:

- **Mark only the changed container as dirty.** In `handle_item_insertion()`, `remove_from_storage()` and the
  deferred variants, where `update_storage_ui()` is called today, also tell each toolbar that has this
  container open, and queue the existing coalesced `flush_update()` for it.
- **Send storage as its own key.** Send `"storageTree"` in `ui.send_update()` separately from the rest of the
  toolbar data, so a changing health bar does not re-send the inventory and moving an item does not re-send
  the health data. Health updates already work this way.
- **Stop re-encoding sprites on every update.** The existing code calls `icon2base64html()` per item on every
  update, and a backpack has about 20 items. Cache by `"[icon]-[icon_state]-[color]"` (and appearance when
  overlays matter) in a global assoc list, or move to a spritesheet asset. Send the cache key and let the
  frontend look up the image. This is the largest performance risk.
- **Watch for containers moving out of reach.** Re-check accessibility when the mob moves (the existing
  `COMSIG_MOVABLE_MOVED`) and when a container moves (drop, throw, handed to someone else). Nodes that are no
  longer accessible are removed from `open_storage_refs` on the next flush.

### Phase 3: frontend (TGUI)

New components under `tgui/packages/tgui/interfaces/HumanToolbar/`:

- `StorageTree.tsx` renders a list of nodes. A header row holds a chevron, sprite, name, slot label,
  used/capacity and a pin button. An open node then shows its cell grid, followed by its children at the next
  indent, with a thin guide line for each depth.
- `StorageCell.tsx`: a 40×40 button showing the sprite, a count or stack badge, a dot for containers, and an
  optional hotkey number. Click, shift-click and alt-click are passed through as modifiers.
- `PinnedStrip.tsx`: open pinned containers, numbered across the strip.
- `InfoLine.tsx`: the hovered item's name and what a click does (one line, as in the mockup).
- `WornGrid.tsx`: the collapsible equipment grid, reusing `EquipmentMenu` slot data and actions. The existing
  floating Equipment window stays available for strip and inspect flows, and for users who prefer it.

Drag and drop: `HumanToolbar` already has a `drag` action between hands and equipment. Extend it so a
`StorageCell` can be dragged onto a hand, a slot or another container's header, and resolve the move on the DM
side through the existing `MouseDrop` paths, as `ui_act`'s `drag` branch does today.

Styling: reuse `HumanToolbar.scss` tokens. Cells and rows go in a new `_storage-tree.scss`. Remove the old
"Quick Storage" shortcut styles once the tree replaces them.

### Phase 3b: pop-out windows (optional, per container)

The tree is the default, but any container can be popped out into a floating window that the player can drag
around, the way `ItemStorage` windows work today. This suits large containers, containers the player wants
beside the map while working, and sorting items between two containers side by side.

- **What can pop out:** anything with a node in the tree, whether held, worn, nested or nearby. If closets and
  crates get a storage view later (see Open questions), they can pop out too.
- **How:** a pop-out button on each header row (next to pin), and middle-click or ctrl-click on the header.
  Dragging a header row out of the sidebar onto the map would also be nice, but it's optional because TGUI
  can't easily drag between windows.
- **Reuse `ItemStorage`.** A popped-out container is just the existing `ItemStorage` TGUI window. Its
  `ui_data`/`ui_act`, `initialOffset` stacking and compact mode already work. Keep its code and its
  `ui_interact()` path rather than deleting them in Phase 5.
- **State:** add `popped_refs` on `/datum/human_toolbar`, next to `open_storage_refs`. A popped-out container
  shows as a header-only row in the tree with a "popped out" marker; clicking that row brings the window
  to the front. Closing the window (its X) moves the container back into the tree, closed. Popping a container
  back in from its window (a button in the `ItemStorage` title bar) puts it back in the tree, open.
- **Nested containers inside a pop-out:** clicking a box inside a popped-out backpack opens the box in its own
  window (as now), so a pop-out never needs to draw a tree.
- **Reach and locks:** unchanged. `ItemStorage`'s `ui_status` already closes the window when the container is
  out of reach or locked, and the same check removes the ref from `popped_refs`.
- **Saved position:** TGUI already remembers window positions per interface. Saving a position for each
  container type (for example, the toolbox always opens bottom-right) is a stretch goal.
- **Preference:** "Open containers in: Sidebar / Floating windows" sets the default for a plain click. The
  pop-out button and modifier click always do the opposite, so either choice still allows both.

### Phase 4: hotkeys

1–4 and F1–F4 are already bound in `interface/skin.dmf` (robot modules, intent cycling, adminhelp, ooc, say,
me), so pinned hotkeys need a modifier. Candidates:

- `SHIFT+1`…`SHIFT+9`: free in the current skin (check every macro set).
- A new keybinding verb, `draw-pinned N`, that the player can rebind.

`draw-pinned N` resolves the Nth pinned cell and runs the same path as clicking it with the active hand
(`storageItem` with no modifiers), so all existing rules apply: an occupied hand, `canremove`, `ITEM_FLAG_NO_MOVE`
and so on.

### Phase 5: preferences and cleanup

- Save pinned container *types* or slots (for example "belt slot") per character in client prefs, so the tool
  belt is pinned again next round.
- Add the pref "Open containers in: Sidebar / Floating windows" (see Phase 3b).
- Once the tree is the default, remove `sidebar_storage_data()` and the `openStorage` action. Keep
  `ItemStorage` and its `initialOffset` stacking, because pop-outs use them.

## Edge cases to cover

- **Boxes:** spawning things from a box on first open (`on_found`), mousetraps and grenades in boxes.
- **Lockboxes, secure cases and locked backpacks:** `storage_ui_unlocked()` must hide the contents of the
  locked node *and* everything nested under it.
- **Storage inside clothing** (`/obj/item/storage/internal`): show the clothing item's name and sprite, as
  `sidebar_storage_data()` does now.
- **Holsters and webbing accessories:** these are not `/obj/item/storage`, so they need their own node type
  (holsters have one slot).
- **Stacks and grouped items** (`display_contents_with_number`): one cell with a count, and taking from it
  takes one item, as now.
- **Large containers** (bluespace pockets, 56 slots; crates if they become storage): the grid wraps, but past
  about 24 cells, collapse it and add a filter box.
- **Body swaps, mind transfer, ghosting and re-entering the body:** `open_storage_refs` belongs to the toolbar
  datum, which is replaced when the HUD is. Clear the list on swap so refs from another body don't carry over.
- **Being incapacitated, restrained or handcuffed:** the tree can still be viewed but nothing in it can be
  clicked, matching `shared_ui_interaction`.
- **Someone else opening your backpack** (strip menu, `ItemStorage` on another mob): this still uses the
  floating window, because the tree only shows the viewer's own body and their surroundings.

## Testing

- **Unit tests:** `sidebar_node()` depth cap, nested locked nodes, and ref validation that rejects items from
  outside the tree.
- **Manual test as an engineer:** open the belt, backpack, a box in the backpack and a held toolbox; take a tool
  from each; store an item into each; drop the toolbox (its node disappears); walk away from a nearby container
  (its node closes).
- **Performance:** profile `flush_update` with 20 open nested containers while moving items repeatedly. Compare
  sprite encoding time with and without the cache.
- **Window sizes:** check the existing narrow-window clamp (`min(HUMAN_TOOLBAR_WIDTH, width / 4)`).
  `HUMAN_TOOLBAR_WIDTH` is 235 now; the tree wants about 300 to fit 6 cells per row. Either raise it, or let
  the grid use 5 columns below 280px.

## Open questions

1. **Sidebar width:** raise `HUMAN_TOOLBAR_WIDTH` to about 300, or make it a client pref?
2. **Closets and crates:** they currently dump onto the turf. Showing that turf's items under "Nearby" would be
   useful, but it changes how lockers feel. Defer to a follow-up.
3. **Hotkeys:** SHIFT+number, or a fully rebindable verb?
4. **Pop-out default:** should any container type open as a pop-out by default (very large bluespace pockets,
   crates)?
5. **Intent hotkeys in the mockup:** the mockup shows F1–F4 on the intent buttons. Those keys are taken, so
   show whatever the intent keybinds actually are.
