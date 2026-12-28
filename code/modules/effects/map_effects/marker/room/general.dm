// Rooms that do not belong to any one department.

ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/general)
	name = "general room marker"

/obj/effect/map_effect/marker/room/general/hallway
	name = "hallway room marker"
	required = list(
		ROOM_BASICS_LARGE,
	)
	recommended = list(
		"emergency closet" = ROOM_ANY_OF(/obj/structure/closet/emcloset, /obj/structure/closet/walllocker/emerglocker),
		"fire closet" = ROOM_ANY_OF(/obj/structure/closet/firecloset, /obj/structure/closet/walllocker/firecloset),
		"fire extinguisher" = ROOM_ANY_OF(/obj/structure/extinguisher_cabinet, /obj/item/extinguisher),
		"first aid" = ROOM_ANY_OF(/obj/structure/closet/walllocker/medical/firstaid, /obj/item/storage/firstaid),
	)

/obj/effect/map_effect/marker/room/general/hangar
	name = "hangar room marker"
	required = list(
		ROOM_BASICS_LARGE,
	)
	recommended = list(
		"emergency closet" = ROOM_ANY_OF(/obj/structure/closet/emcloset, /obj/structure/closet/walllocker/emerglocker),
		"fire extinguisher" = ROOM_ANY_OF(/obj/structure/extinguisher_cabinet, /obj/item/extinguisher),
		"first aid" = ROOM_ANY_OF(/obj/structure/closet/walllocker/medical/firstaid, /obj/item/storage/firstaid),
		"portable air pump" = ROOM_ANY_OF(/obj/structure/machinery/portable_atmospherics/powered/pump),
		"portable air scrubber" = ROOM_ANY_OF(/obj/structure/machinery/portable_atmospherics/powered/scrubber),
	)

/obj/effect/map_effect/marker/room/general/office
	name = "office room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(1),
	)
	recommended = list(
		ROOM_COMPUTER,
		"filing cabinet" = ROOM_ANY_OF(/obj/structure/filingcabinet),
		"paper shredder" = ROOM_ANY_OF(/obj/structure/machinery/papershredder),
		"photocopier" = ROOM_ANY_OF(/obj/structure/machinery/photocopier),
		"pen" = ROOM_ANY_OF(/obj/item/pen),
	)

/obj/effect/map_effect/marker/room/general/meeting_room
	name = "meeting room marker"
	required = list(
		ROOM_BASICS_LARGE,
		ROOM_TABLES(1),
		ROOM_SEATS(4),
	)
	recommended = list(
		"holopad" = ROOM_ANY_OF(/obj/structure/machinery/hologram/holopad),
		"presentation tools" = ROOM_ANY_OF(/obj/item/storage/slide_projector, /obj/item/portable_whiteboard, /obj/structure/whiteboard),
	)

/obj/effect/map_effect/marker/room/general/break_room
	name = "break room marker"
	required = list(
		ROOM_BASICS_LARGE,
		ROOM_TABLES(1),
		ROOM_SEATS(2),
	)
	recommended = list(
		"food or drinks" = ROOM_ANY_OF( \
			/obj/structure/machinery/vending/snack, \
			/obj/structure/machinery/vending/cola, \
			/obj/structure/machinery/vending/coffee, \
			/obj/structure/machinery/chemical_dispenser/coffee, \
			/obj/structure/machinery/chemical_dispenser/coffeemaster \
		),
		"microwave" = ROOM_ANY_OF(/obj/structure/machinery/appliance/cooker/microwave),
		"water cooler" = ROOM_ANY_OF(/obj/structure/reagent_dispensers/water_cooler),
	)

/obj/effect/map_effect/marker/room/general/lounge
	name = "lounge room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(2),
	)
	recommended = list(
		"newscaster" = ROOM_ANY_OF(/obj/structure/machinery/newscaster),
		"vending machine" = ROOM_ANY_OF(/obj/structure/machinery/vending),
	)

/// Shared washroom, with any toilets or showers being in their own stalls, so in separate rooms.
/obj/effect/map_effect/marker/room/general/washroom
	name = "washroom room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"mirror" = ROOM_ANY_OF(/obj/structure/mirror),
	)
	recommended = list(
		"toiletries" = ROOM_ANY_OF(/obj/structure/machinery/vending/lavatory, /obj/item/soap, /obj/random/soap),
	)

/// Washroom for one person, with everything in the one room.
/obj/effect/map_effect/marker/room/general/washroom/private
	name = "private washroom room marker"
	required = list(
		ROOM_LIT,
		"toilet" = ROOM_ANY_OF(/obj/structure/toilet),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"mirror" = ROOM_ANY_OF(/obj/structure/mirror),
	)
	recommended = list(
		ROOM_VENTILATED,
		ROOM_ALARMS,
		"shower" = ROOM_ANY_OF(/obj/structure/machinery/shower),
		"toiletries" = ROOM_ANY_OF(/obj/structure/machinery/vending/lavatory, /obj/item/soap, /obj/random/soap),
	)

/obj/effect/map_effect/marker/room/general/toilet_stall
	name = "toilet stall room marker"
	required = list(
		ROOM_LIT,
		"toilet" = ROOM_EXACTLY(1, /obj/structure/toilet),
	)

/obj/effect/map_effect/marker/room/general/locker_room
	name = "locker room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"lockers" = ROOM_AT_LEAST(2, /obj/structure/closet/secure_closet),
	)
	recommended = list(
		ROOM_SEATS(1),
		"clothing" = ROOM_ANY_OF(/obj/structure/machinery/vending/wardrobe, /obj/structure/closet/wardrobe, /obj/structure/undies_wardrobe),
		"washing machine" = ROOM_ANY_OF(/obj/structure/machinery/washing_machine),
	)

/obj/effect/map_effect/marker/room/general/gym
	name = "gym room marker"
	required = list(
		ROOM_BASICS,
		"exercise equipment" = ROOM_ANY_OF(/obj/structure/punching_bag, /obj/structure/weightlifter),
	)
	recommended = list(
		"first aid" = ROOM_ANY_OF(/obj/structure/closet/walllocker/medical/firstaid, /obj/item/storage/firstaid),
		"towels" = ROOM_ANY_OF(/obj/item/towel),
		"water" = ROOM_ANY_OF(/obj/structure/reagent_dispensers/water_cooler, /obj/item/reagent_containers/food/drinks/waterbottle),
	)

/obj/effect/map_effect/marker/room/general/cryogenics
	name = "cryogenic storage room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"cryopod" = ROOM_ANY_OF(/obj/structure/machinery/cryopod),
		"cryopod console" = ROOM_ANY_OF(/obj/structure/machinery/computer/cryopod),
	)
	recommended = list(
		"emergency closet" = ROOM_ANY_OF(/obj/structure/closet/emcloset, /obj/structure/closet/walllocker/emerglocker),
	)

/obj/effect/map_effect/marker/room/general/synthetic_charging
	name = "synthetic charging room marker"
	required = list(
		ROOM_BASICS,
		"recharging station" = ROOM_ANY_OF(/obj/structure/machinery/recharge_station),
	)
	recommended = list(
		"cell charger" = ROOM_ANY_OF(/obj/structure/machinery/cell_charger),
		"robotic storage" = ROOM_ANY_OF(/obj/structure/machinery/cryopod/robot),
	)

/obj/effect/map_effect/marker/room/general/tool_storage
	name = "tool storage room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"tools" = ROOM_ANY_OF( \
			/obj/structure/machinery/vending/tool, \
			/obj/structure/closet/toolcloset, \
			/obj/item/storage/toolbox/mechanical, \
			/obj/item/storage/belt/utility, \
			/obj/random/tool \
		),
	)
	recommended = list(
		"cell charger" = ROOM_ANY_OF(/obj/structure/machinery/cell_charger),
		"assembly parts" = ROOM_ANY_OF(/obj/structure/machinery/vending/assist),
	)

/obj/effect/map_effect/marker/room/general/eva_storage
	name = "EVA storage room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"voidsuits" = ROOM_ANY_OF( \
			/obj/structure/machinery/suit_cycler, \
			/obj/structure/machinery/suit_storage_unit, \
			/obj/item/clothing/suit/space, \
			/obj/item/rig \
		),
	)
	recommended = list(
		"air supply" = ROOM_ANY_OF(/obj/structure/dispenser, /obj/item/tank/oxygen, /obj/item/tank/air),
		"breath masks" = ROOM_ANY_OF(/obj/item/clothing/mask/breath),
		"jetpacks" = ROOM_ANY_OF(/obj/item/tank/jetpack),
		"magboots" = ROOM_ANY_OF(/obj/item/clothing/shoes/magboots),
		"suit cooling units" = ROOM_ANY_OF(/obj/item/suit_cooling_unit),
	)
