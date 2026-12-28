
/// Department colors of the ICV Hedgemaze.
/// Never instantiated, only read at compile time, like `/datum/define/hedgemaze/colors::command_decal`.
/datum/define/hedgemaze/colors
	// command
	var/command_decal = COLOR_DARK_BLUE_GRAY
	var/command_door_fill = COLOR_DARK_BLUE_GRAY
	var/command_door_stripe = COLOR_GOLD

	// medical
	var/medical_decal = COLOR_BLUE_GRAY
	var/medical_decal_alt = COLOR_DARK_ORANGE
	var/medical_door_fill = COLOR_PALE_BLUE_GRAY
	var/medical_door_stripe = COLOR_DARK_BLUE_GRAY

	// security
	var/security_decal = COLOR_RED_GRAY
	var/security_decal_alt = COLOR_DARK_ORANGE
	var/security_door_fill = COLOR_RED_GRAY
	var/security_door_fill_alt = COLOR_GRAY
	var/security_door_stripe = COLOR_DARK_BLUE_GRAY
	var/security_door_stripe_alt = COLOR_DARK_BLUE_GRAY

	// service
	var/service_decal = COLOR_GREEN_GRAY
	var/service_decal_alt = COLOR_DARK_GREEN_GRAY
	var/service_door_fill = COLOR_PALE_GREEN_GRAY
	var/service_door_stripe = COLOR_DARK_GREEN_GRAY

	// operations
	var/operations_decal = COLOR_DARK_BROWN
	var/operations_door_fill = COLOR_DARK_BROWN
	var/operations_door_stripe = COLOR_BROWN

	// research
	var/research_decal = COLOR_PALE_PURPLE_GRAY
	var/research_decal_alt = COLOR_PALE_RED_GRAY
	var/research_door_fill = COLOR_PALE_PURPLE_GRAY
	var/research_door_stripe = COLOR_GRAY70

	// engineering
	var/engineering_decal = COLOR_BROWN
	var/engineering_door_fill = COLOR_BROWN
	var/engineering_door_stripe = COLOR_DARK_BROWN

	// atmospherics
	var/atmospherics_decal = COLOR_BEIGE
	var/atmospherics_door_fill = COLOR_BEIGE
	var/atmospherics_door_stripe = COLOR_PALE_BLUE_GRAY

	// general, for hallways, docks, and other common areas
	var/general_decal = COLOR_GRAY

	// hallway, doors only
	var/hallway_door_fill = COLOR_GRAY20
	var/hallway_door_stripe = COLOR_GRAY

	// restroom, doors only
	var/restroom_door_fill = COLOR_GRAY
	var/restroom_door_stripe = COLOR_GRAY20

	// maintenance, doors only
	var/maintenance_door_fill = COLOR_GRAY20
	var/maintenance_door_stripe = COLOR_BEIGE
