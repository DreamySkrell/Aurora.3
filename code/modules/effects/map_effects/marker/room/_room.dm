// ---- Requirement helpers.
// Every room marker has two lists, `required` and `recommended`, of `"human readable name" = requirement`.
// The macros below make the requirements. They only expand to constant lists,
// so that external tools can read them straight from the type tree, without running the game.

/// Key in a requirement: least amount that must be in the room.
#define ROOM_REQ_MIN "min"
/// Key in a requirement: most that can be in the room. No limit if missing.
#define ROOM_REQ_MAX "max"
/// Key in a requirement: list of options, amounts of all of them are added up.
/// An option is either a type (subtypes count too), or a list of types that only count as a complete set.
#define ROOM_REQ_OPTIONS "options"

/// At least one of any of the options.
#define ROOM_ANY_OF(options...) list(ROOM_REQ_MIN = 1, ROOM_REQ_OPTIONS = list(##options))
/// At least `amount` of the options, in any mix.
#define ROOM_AT_LEAST(amount, options...) list(ROOM_REQ_MIN = amount, ROOM_REQ_OPTIONS = list(##options))
/// Exactly `amount` of the options, in any mix.
#define ROOM_EXACTLY(amount, options...) list(ROOM_REQ_MIN = amount, ROOM_REQ_MAX = amount, ROOM_REQ_OPTIONS = list(##options))

// ---- Requirements shared by many rooms, to be put inside of the `required` or `recommended` lists.

/// Room is lit up.
#define ROOM_LIT \
	"light" = ROOM_ANY_OF(/obj/structure/machinery/light)

/// Room has air going in and out.
#define ROOM_VENTILATED \
	"air vent" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/vent_pump/on), \
	"air scrubber" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/vent_scrubber/on)

/// Room has one of each alarm. Rooms end at firedoors, so this is one per each firedoor-separated part.
#define ROOM_ALARMS \
	"air alarm" = ROOM_EXACTLY(1, /obj/structure/machinery/alarm), \
	"fire alarm" = ROOM_EXACTLY(1, /obj/structure/machinery/firealarm)

/// Same as `ROOM_ALARMS`, but for rooms large enough that they may want more than one.
#define ROOM_ALARMS_LARGE \
	"air alarm" = ROOM_ANY_OF(/obj/structure/machinery/alarm), \
	"fire alarm" = ROOM_ANY_OF(/obj/structure/machinery/firealarm)

/// What pretty much every normal room must have.
/// There is no APC here, as these are per area, and not per room.
#define ROOM_BASICS \
	ROOM_LIT, \
	ROOM_VENTILATED, \
	ROOM_ALARMS

/// Same as `ROOM_BASICS`, but for large rooms.
#define ROOM_BASICS_LARGE \
	ROOM_LIT, \
	ROOM_VENTILATED, \
	ROOM_ALARMS_LARGE

/// At least `amount` of anything that can be sat on.
#define ROOM_SEATS(amount) \
	"seat" = ROOM_AT_LEAST(amount, /obj/structure/bed/stool, /obj/item/material/stool)

/// At least `amount` of tables, desks, counters.
#define ROOM_TABLES(amount) \
	"table" = ROOM_AT_LEAST(amount, /obj/structure/table)

/// Any modular computer, be it a console, laptop, or wall mounted.
#define ROOM_COMPUTER \
	"computer" = ROOM_ANY_OF(/obj/item/modular_computer)

/// Machines needed to do chemistry.
#define ROOM_CHEMISTRY \
	"chemical dispenser" = ROOM_ANY_OF(/obj/structure/machinery/chemical_dispenser), \
	"ChemMaster" = ROOM_ANY_OF(/obj/structure/machinery/chem_master), \
	"chemical heater" = ROOM_ANY_OF(/obj/structure/machinery/chem_heater), \
	"reagent grinder" = ROOM_ANY_OF(/obj/structure/machinery/reagentgrinder), \
	"beakers" = ROOM_ANY_OF(/obj/item/reagent_containers/glass/beaker, /obj/item/storage/box/beakers)

/// Room marker, placed anywhere in a room, defines what should be in that room.
/// It does not change or add anything, it is only there to find mapping mistakes.
///
/// There are two kinds of these:
/// - Generic, like `/room/medical/surgery`, that make sense on any map, be it the main ship, an offship, or an away site.
///   These should only require what the room makes no sense without.
/// - Specific to a map, like `/room/horizon/...`.
///
/// Example:
/// ```
/// /obj/effect/map_effect/marker/room/medical/surgery
/// 	name = "surgery room marker"
/// 	required = list(
/// 		ROOM_BASICS,
/// 		"operating table" = ROOM_ANY_OF(/obj/structure/machinery/optable, /obj/structure/bed/roller),
/// 		// either the closet, or both the tank and the mask
/// 		"anesthetics" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/medical2, list(/obj/item/tank/anesthetic, /obj/item/clothing/mask/breath/medical)),
/// 	)
/// ```
///
/// The macros need a backslash at the end of each line if they span multiple lines, and no trailing comma.
///
/// The lists of a subtype replace the lists of its parent, and are not added to them.
ABSTRACT_TYPE(/obj/effect/map_effect/marker/room)
	name = "room marker"
	desc = "See comments/documentation in code."

	/// What the room must have. Assoc list of name to requirement, see the `ROOM_...` macros.
	/// Anything here not being met is a mapping mistake.
	var/list/required

	/// What the room would usually have, but is fine without. Same format as `required`.
	/// Anything here not being met is only a suggestion.
	var/list/recommended

	/// Turfs with any of these are the edges of the room, and are not a part of it, same as walls.
	/// Rooms also end where their area ends.
	var/list/boundary_types = list(
		/obj/structure/machinery/door, // also firedoors, shutters, windoors
		/obj/structure/simple_door,
		/obj/structure/window_frame,
		/obj/structure/window/full,
		/obj/structure/window/shuttle,
		/obj/structure/window/basic/full,
		/obj/structure/window/reinforced/full,
		/obj/structure/grille,
		/obj/effect/map_effect/window_spawner, // gone after init, but this is what is in the map file
	)

/// Returns whether the turf is an edge of the room, instead of being a part of it.
/obj/effect/map_effect/marker/room/proc/is_boundary(turf/checked_turf)
	if(checked_turf.density)
		return TRUE
	for(var/atom/movable/thing as anything in checked_turf)
		if(is_type_in_list(thing, boundary_types))
			return TRUE
	return FALSE

/// Returns list of all turfs of the room this marker is in.
/obj/effect/map_effect/marker/room/proc/get_room_turfs()
	. = list()
	var/turf/start = get_turf(src)
	if(!start || is_boundary(start))
		return

	var/area/room_area = start.loc
	// assoc, so that looking up already visited turfs is fast
	var/list/visited = list()
	visited[start] = TRUE
	. += start

	var/index = 0
	while(index < length(.))
		var/turf/current = .[++index]
		for(var/direction in GLOB.cardinals)
			var/turf/next = get_step(current, direction)
			if(!next || visited[next])
				continue
			visited[next] = TRUE
			if(next.loc == room_area && !is_boundary(next))
				. += next

/// Checks the room against a list of requirements, so either `required` or `recommended`.
/// Things inside of other things, like items in closets, are counted too.
/// Returns list of messages, one for each requirement that is not met. Empty if all is good.
/obj/effect/map_effect/marker/room/proc/get_unmet(list/requirements)
	. = list()
	if(!length(requirements))
		return

	var/list/room_turfs = get_room_turfs()
	if(!length(room_turfs))
		. += "marker is not inside of a room"
		return

	var/list/room_contents = list()
	for(var/turf/room_turf as anything in room_turfs)
		for(var/atom/movable/thing as anything in room_turf)
			room_contents += thing.get_all_contents()

	for(var/requirement_name in requirements)
		var/list/requirement = requirements[requirement_name]
		var/amount = 0
		for(var/option in requirement[ROOM_REQ_OPTIONS])
			amount += count_option(option, room_contents)

		var/amount_min = requirement[ROOM_REQ_MIN]
		var/amount_max = requirement[ROOM_REQ_MAX]
		if(amount >= amount_min && (isnull(amount_max) || amount <= amount_max))
			continue
		. += "[requirement_name]: needs [amount_min == amount_max ? "exactly" : "at least"] [amount_min], has [amount]"

/// Returns how many of the option there are. If the option is a list of types, returns the number of complete sets.
/obj/effect/map_effect/marker/room/proc/count_option(option, list/room_contents)
	. = 0
	if(islist(option))
		var/list/option_set = option
		. = INFINITY
		for(var/option_type in option_set)
			. = min(., count_option(option_type, room_contents))
		return

	for(var/thing in room_contents)
		if(istype(thing, option))
			.++
