// Heads with a department have its color. All others have command's, each in a slightly darker or lighter shade.

ABSTRACT_TYPE(/area/hedgemaze/command)
	name = "Command (PARENT AREA - DON'T USE)"
	color = /datum/define/hedgemaze/colors::command_decal
	holomap_color = HOLOMAP_AREACOLOR_COMMAND
	department = LOC_COMMAND

// ----------------------------------- heads of staff offices

ABSTRACT_TYPE(/area/hedgemaze/command/heads)
	name = "Head of Staff's Office (PARENT AREA - DON'T USE)"
	area_lighting = LIGHT_HIGHSEC_COLORS
	area_flags = AREA_FLAG_RAD_SHIELDED
	sound_environment = SOUND_AREA_SMALL_ENCLOSED
	lightswitch = FALSE

/area/hedgemaze/command/heads/captain
	name = "Captain's Office"
	color = "#475362"
	sound_environment = SOUND_AREA_MEDIUM_SOFTFLOOR

/area/hedgemaze/command/heads/xo
	name = "Executive Officer's Office"
	color = "#2f3640"

/area/hedgemaze/command/heads/hos
	name = "Head of Security's Office"
	color = /datum/define/hedgemaze/colors::security_decal
	area_flags = AREA_FLAG_HIDE_FROM_HOLOMAP
	ambience = AMBIENCE_HIGHSEC

/area/hedgemaze/command/heads/rd
	name = "RD's Office"
	color = /datum/define/hedgemaze/colors::research_decal

/area/hedgemaze/command/heads/ce
	name = "CE's Office"
	color = /datum/define/hedgemaze/colors::engineering_decal

/area/hedgemaze/command/heads/cmo
	name = "CMO's Office"
	color = /datum/define/hedgemaze/colors::medical_decal

/area/hedgemaze/command/heads/om
	name = "OM's Office"
	color = /datum/define/hedgemaze/colors::operations_decal

// ----------------------------------- other offices

/area/hedgemaze/command/vacant_office
	name = "Vacant Office"
	color = "#2b323c"
	sound_environment = SOUND_AREA_SMALL_ENCLOSED
	lightswitch = FALSE

// ----------------------------------- bridge

ABSTRACT_TYPE(/area/hedgemaze/command/bridge)
	name = "Bridge (PARENT AREA - DON'T USE)"
	area_lighting = LIGHT_CLINICAL_COLORS
	no_light_control = TRUE

/area/hedgemaze/command/bridge/atrium
	name = "Bridge Atrium"
	color = /datum/define/hedgemaze/colors::command_decal

/area/hedgemaze/command/bridge/stairwell
	name = "Bridge Stairwell"
	color = "#4a5666"
	area_flags = AREA_FLAG_RAD_SHIELDED
	sound_environment = SOUND_AREA_SMALL_ENCLOSED
	ambience = AMBIENCE_HIGHSEC

/area/hedgemaze/command/bridge/washroom
	name = "Bridge Washroom"
	color = "#546173"
	area_flags = AREA_FLAG_RAD_SHIELDED
	sound_environment = SOUND_AREA_SMALL_ENCLOSED
	no_light_control = FALSE
	lightswitch = FALSE

/area/hedgemaze/command/bridge/crew_storage
	name = "Bridge Crew Storage"
	color = "#515e6f"

/area/hedgemaze/command/bridge/supply_closet
	name = "Bridge Supply Closet"
	color = "#576577"

/area/hedgemaze/command/bridge/lounge
	name = "Bridge Lounge"
	color = "#4e5a6a"

/area/hedgemaze/command/bridge/conference
	name = "Bridge Conference Room"
	color = "#323a44"
	ambience = list()
	sound_environment = SOUND_AREA_MEDIUM_SOFTFLOOR
	area_flags = AREA_FLAG_RAD_SHIELDED

/area/hedgemaze/command/bridge/cic
	name = "Combat Information Center"
	color = "#282f37"
	area_lighting = LIGHT_HIGHSEC_COLORS
	area_flags = AREA_FLAG_RAD_SHIELDED | AREA_FLAG_HIDE_FROM_HOLOMAP

/area/hedgemaze/command/bridge/authentication_terminal
	name = "Authentication Terminal Safe"
	color = "#22282f"
	area_lighting = LIGHT_HIGHSEC_COLORS
	area_flags = AREA_FLAG_RAD_SHIELDED | AREA_FLAG_HIDE_FROM_HOLOMAP

/area/hedgemaze/command/bridge/vault
	name = "Bridge Vault"
	color = "#414c59"
	area_lighting = LIGHT_HIGHSEC_COLORS
	area_flags = AREA_FLAG_RAD_SHIELDED | AREA_FLAG_HIDE_FROM_HOLOMAP
	sound_environment = SOUND_AREA_SMALL_ENCLOSED
	ambience = AMBIENCE_HIGHSEC

/// Where the bridge is connected to the ship's main power and air.
/area/hedgemaze/command/bridge/substation
	name = "Bridge Substation"
	color = "#353d48"
	area_flags = AREA_FLAG_RAD_SHIELDED | AREA_FLAG_HIDE_FROM_HOLOMAP
	area_lighting = LIGHT_ENGINEERING_COLORS
	sound_environment = SOUND_AREA_SMALL_ENCLOSED
	ambience = AMBIENCE_SUBSTATION
	no_light_control = FALSE
