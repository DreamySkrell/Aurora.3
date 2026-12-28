ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/engineering)
	name = "engineering room marker"

/// Where the engineering staff get their equipment from.
/obj/effect/map_effect/marker/room/engineering/equipment
	name = "engineering equipment room marker"
	required = list(
		ROOM_BASICS,
		"tools" = ROOM_ANY_OF( \
			/obj/structure/machinery/vending/tool, \
			/obj/structure/machinery/vending/engivend, \
			/obj/structure/closet/secure_closet/engineering_personal, \
			/obj/item/storage/toolbox/mechanical, \
			/obj/item/storage/belt/utility \
		),
		"building materials" = ROOM_ANY_OF(/obj/item/stack/material/steel, /obj/item/stack/material/glass),
	)
	recommended = list(
		"electrical supplies" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/engineering_electrical, /obj/item/storage/toolbox/electrical),
		"welding supplies" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/engineering_welding, /obj/structure/reagent_dispensers/fueltank),
		"voidsuits" = ROOM_ANY_OF(/obj/structure/machinery/suit_cycler/engineering, /obj/structure/machinery/suit_storage_unit),
	)

/obj/effect/map_effect/marker/room/engineering/tech_storage
	name = "technical storage room marker"
	required = list(
		ROOM_BASICS,
		"circuit boards" = ROOM_ANY_OF(/obj/item/circuitboard),
		"stock parts" = ROOM_ANY_OF(/obj/item/stock_parts),
	)
	recommended = list(
		"insulated gloves" = ROOM_ANY_OF(/obj/item/clothing/gloves/yellow),
		"multitool" = ROOM_ANY_OF(/obj/item/multitool),
		"tools" = ROOM_ANY_OF(/obj/structure/machinery/vending/tool, /obj/structure/machinery/vending/engivend, /obj/item/storage/toolbox),
	)

/// Small unmanned room, so no atmospherics or alarms are required.
/obj/effect/map_effect/marker/room/engineering/substation
	name = "power substation room marker"
	required = list(
		ROOM_LIT,
		"SMES" = ROOM_ANY_OF(/obj/structure/machinery/power/smes),
		"power terminal" = ROOM_ANY_OF(/obj/structure/machinery/power/terminal),
		"breaker box" = ROOM_ANY_OF(/obj/structure/machinery/power/breakerbox),
	)
	recommended = list(
		"power sensor" = ROOM_ANY_OF(/obj/structure/machinery/power/sensor),
	)

/obj/effect/map_effect/marker/room/engineering/smes
	name = "SMES room marker"
	required = list(
		ROOM_BASICS,
		"SMES" = ROOM_ANY_OF(/obj/structure/machinery/power/smes),
		"power terminal" = ROOM_ANY_OF(/obj/structure/machinery/power/terminal),
	)
	recommended = list(
		"breaker box" = ROOM_ANY_OF(/obj/structure/machinery/power/breakerbox),
		"power sensor" = ROOM_ANY_OF(/obj/structure/machinery/power/sensor),
	)

/// The chamber with the supermatter crystal itself. It has its own atmosphere, so nothing usual is required.
/obj/effect/map_effect/marker/room/engineering/supermatter_core
	name = "supermatter core room marker"
	required = list(
		"supermatter crystal" = ROOM_EXACTLY(1, /obj/structure/machinery/power/supermatter),
		"gas injector" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/outlet_injector),
		"gas outlet" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/vent_pump),
		"gas sensor" = ROOM_ANY_OF(/obj/structure/machinery/air_sensor),
	)
	recommended = list(
		"mass driver" = ROOM_ANY_OF(/obj/structure/machinery/mass_driver),
	)

/obj/effect/map_effect/marker/room/engineering/supermatter_monitoring
	name = "supermatter monitoring room marker"
	required = list(
		ROOM_BASICS,
		"supermatter core console" = ROOM_ANY_OF(/obj/structure/machinery/computer/general_air_control/supermatter_core),
	)
	recommended = list(
		ROOM_COMPUTER,
		ROOM_SEATS(1),
	)

/// The chamber with the fusion core itself. It has its own atmosphere, so nothing usual is required.
/obj/effect/map_effect/marker/room/engineering/fusion_core
	name = "fusion core room marker"
	required = list(
		"fusion core" = ROOM_EXACTLY(1, /obj/structure/machinery/power/fusion_core),
	)
	recommended = list(
		"gas injector" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/outlet_injector),
		"gas sensor" = ROOM_ANY_OF(/obj/structure/machinery/air_sensor),
	)

/obj/effect/map_effect/marker/room/engineering/fusion_monitoring
	name = "fusion monitoring room marker"
	required = list(
		ROOM_BASICS,
		"fusion core console" = ROOM_ANY_OF(/obj/structure/machinery/computer/fusion/core_control),
		"fuel injection console" = ROOM_ANY_OF(/obj/structure/machinery/computer/fusion/fuel_control),
		"gyrotron console" = ROOM_ANY_OF(/obj/structure/machinery/computer/fusion/gyrotron),
	)
	recommended = list(
		ROOM_COMPUTER,
		ROOM_SEATS(1),
	)

/// Between the engine and the rest of the ship, for getting rid of radiation.
/obj/effect/map_effect/marker/room/engineering/decontamination
	name = "engine decontamination room marker"
	required = list(
		ROOM_BASICS,
		"shower" = ROOM_ANY_OF(/obj/structure/machinery/shower),
		"radiation closet" = ROOM_ANY_OF(/obj/structure/closet/radiation),
	)
	recommended = list(
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
	)

/obj/effect/map_effect/marker/room/engineering/atmospherics
	name = "atmospherics room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"gas pump" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/binary/pump),
		"gas filter or mixer" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/omni/filter, /obj/structure/machinery/atmospherics/omni/mixer),
		"connector port" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/portables_connector),
	)
	recommended = list(
		"gas cooler" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/freezer),
		"gas heater" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/heater),
		"gas tank console" = ROOM_ANY_OF(/obj/structure/machinery/computer/general_air_control/large_tank_control),
		"meter" = ROOM_ANY_OF(/obj/structure/machinery/meter),
	)

/// The part with the thrusters. It may be open to space, so no atmospherics or alarms are required.
/obj/effect/map_effect/marker/room/engineering/thrusters
	name = "thrusters room marker"
	required = list(
		ROOM_LIT,
		"thruster" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/engine),
	)
	recommended = list(
		"meter" = ROOM_ANY_OF(/obj/structure/machinery/meter),
	)

/obj/effect/map_effect/marker/room/engineering/gravity_generator
	name = "gravity generator room marker"
	required = list(
		ROOM_BASICS,
		"gravity generator" = ROOM_ANY_OF(/obj/structure/machinery/gravity_generator/main),
	)

/obj/effect/map_effect/marker/room/engineering/shield_generator
	name = "shield generator room marker"
	required = list(
		ROOM_BASICS,
		"shield generator" = ROOM_ANY_OF(/obj/structure/machinery/shield_gen),
		"shield capacitor" = ROOM_ANY_OF(/obj/structure/machinery/shield_capacitor),
	)
	recommended = list(
		"SMES" = ROOM_ANY_OF(/obj/structure/machinery/power/smes),
	)

/// The cooled chamber with the telecomms machinery. No scrubber is required, as it has its own atmosphere.
/obj/effect/map_effect/marker/room/engineering/telecomms
	name = "telecommunications room marker"
	required = list(
		ROOM_LIT,
		ROOM_ALARMS_LARGE,
		"telecomms machinery" = ROOM_ANY_OF(/obj/structure/machinery/telecomms),
	)
	recommended = list(
		"NTNet relay" = ROOM_ANY_OF(/obj/structure/machinery/ntnet_relay),
	)

/obj/effect/map_effect/marker/room/engineering/telecomms_control
	name = "telecommunications control room marker"
	required = list(
		ROOM_BASICS,
		"telecomms console" = ROOM_ANY_OF(/obj/structure/machinery/computer/telecomms),
	)
	recommended = list(
		ROOM_SEATS(1),
		"message monitoring console" = ROOM_ANY_OF(/obj/structure/machinery/computer/message_monitor),
		"subspace parts" = ROOM_ANY_OF(/obj/item/stock_parts/subspace),
	)

/obj/effect/map_effect/marker/room/engineering/drone_fabrication
	name = "drone fabrication room marker"
	required = list(
		ROOM_BASICS,
		"drone fabricator" = ROOM_ANY_OF(/obj/structure/machinery/drone_fabricator),
	)
	recommended = list(
		"drone control console" = ROOM_ANY_OF(/obj/structure/machinery/computer/drone_control),
		"recharging station" = ROOM_ANY_OF(/obj/structure/machinery/recharge_station),
	)
