ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/operations)
	name = "operations room marker"

/obj/effect/map_effect/marker/room/operations/warehouse
	name = "warehouse room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"storage" = ROOM_ANY_OF(/obj/structure/closet/crate, /obj/structure/crate_shelf, /obj/structure/table/rack),
	)
	recommended = list(
		"destination tagger" = ROOM_ANY_OF(/obj/item/destTagger),
		"hand labeler" = ROOM_ANY_OF(/obj/item/hand_labeler),
		"package wrapper" = ROOM_ANY_OF(/obj/item/stack/packageWrap),
	)

/// Where the cargo orders are handled.
/obj/effect/map_effect/marker/room/operations/office
	name = "operations office room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(1),
		ROOM_COMPUTER,
	)
	recommended = list(
		"autolathe" = ROOM_ANY_OF(/obj/structure/machinery/fabricator/autolathe),
		"filing cabinet" = ROOM_ANY_OF(/obj/structure/filingcabinet),
		"materials" = ROOM_ANY_OF(/obj/item/stack/material),
	)

/obj/effect/map_effect/marker/room/operations/mail_room
	name = "mail room marker"
	required = list(
		ROOM_BASICS,
		"destination tagger" = ROOM_ANY_OF(/obj/item/destTagger),
		"package wrapper" = ROOM_ANY_OF(/obj/item/stack/packageWrap),
	)
	recommended = list(
		ROOM_TABLES(1),
		"disposal outlet" = ROOM_ANY_OF(/obj/structure/disposaloutlet),
		"hand labeler" = ROOM_ANY_OF(/obj/item/hand_labeler),
	)

/// The part with the goods.
/obj/effect/map_effect/marker/room/operations/shop
	name = "shop room marker"
	required = list(
		ROOM_BASICS,
		"shelves" = ROOM_ANY_OF(/obj/structure/machinery/smartfridge/tradeshelf, /obj/structure/table/rack),
	)
	recommended = list(
		"ATM" = ROOM_ANY_OF(/obj/structure/machinery/atm),
	)

/// Where the miners get their equipment from.
/obj/effect/map_effect/marker/room/operations/mining_equipment
	name = "mining equipment room marker"
	required = list(
		ROOM_BASICS,
		"mining lockers" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/miner),
	)
	recommended = list(
		"suit cooling units" = ROOM_ANY_OF(/obj/item/suit_cooling_unit),
		"voidsuits" = ROOM_ANY_OF(/obj/structure/machinery/suit_cycler/mining, /obj/structure/machinery/suit_storage_unit),
	)

/obj/effect/map_effect/marker/room/operations/refinery
	name = "ore refinery room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"ore processor" = ROOM_ANY_OF(/obj/structure/machinery/mineral/processing_unit),
		"ore processor console" = ROOM_ANY_OF(/obj/structure/machinery/mineral/processing_unit_console),
		"unloading machine" = ROOM_ANY_OF(/obj/structure/machinery/mineral/unloading_machine),
		"stacking machine" = ROOM_ANY_OF(/obj/structure/machinery/mineral/stacking_machine),
		"stacking machine console" = ROOM_ANY_OF(/obj/structure/machinery/mineral/stacking_unit_console),
	)
	recommended = list(
		"mining equipment vendor" = ROOM_ANY_OF(/obj/structure/machinery/mineral/equipment_vendor),
		"ore box" = ROOM_ANY_OF(/obj/structure/ore_box),
	)

/// Where exosuits and robots are made.
/obj/effect/map_effect/marker/room/operations/robotics
	name = "robotics workshop room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"mechatronic fabricator" = ROOM_ANY_OF(/obj/structure/machinery/r_n_d/fabricator/mecha_part_fabricator),
	)
	recommended = list(
		"cell charger" = ROOM_ANY_OF(/obj/structure/machinery/cell_charger),
		"circuit imprinter" = ROOM_ANY_OF(/obj/structure/machinery/r_n_d/fabricator/circuit_imprinter),
		"exosuit recharger" = ROOM_ANY_OF(/obj/structure/machinery/mech_recharger),
		"research console" = ROOM_ANY_OF(/obj/structure/machinery/computer/rdconsole),
	)

/// Where prosthetics are installed, and synthetics are repaired.
/obj/effect/map_effect/marker/room/operations/robotics_surgery
	name = "robotics surgery room marker"
	required = list(
		ROOM_BASICS,
		"operating table" = ROOM_ANY_OF(/obj/structure/machinery/optable, /obj/structure/bed/roller),
		"surgery tools" = ROOM_ANY_OF(/obj/item/storage/firstaid/surgery, /obj/item/storage/box/fancy/tray),
	)
	recommended = list(
		"cleaner" = ROOM_ANY_OF(/obj/item/reagent_containers/spray/cleaner, /obj/item/reagent_containers/spray/sterilizine),
		"recharging station" = ROOM_ANY_OF(/obj/structure/machinery/recharge_station),
		"robotics vendor" = ROOM_ANY_OF(/obj/structure/machinery/vending/robotics),
		"sharps box" = ROOM_ANY_OF(/obj/item/storage/box/unique/sharps),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
	)
