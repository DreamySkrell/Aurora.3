ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/medical)
	name = "medical room marker"

/obj/effect/map_effect/marker/room/medical/surgery
	name = "surgery room marker"
	required = list(
		ROOM_BASICS,
		"operating table" = ROOM_ANY_OF(/obj/structure/machinery/optable, /obj/structure/bed/roller),
		"surgery tools" = ROOM_ANY_OF(/obj/item/storage/firstaid/surgery, /obj/item/storage/box/fancy/tray),
		"IV drip" = ROOM_ANY_OF(/obj/structure/machinery/iv_drip),
		"sharps box" = ROOM_ANY_OF(/obj/item/storage/box/unique/sharps),
		"anesthetics" = ROOM_ANY_OF( \
			/obj/structure/closet/secure_closet/medical2, \
			list(/obj/item/tank/anesthetic, /obj/item/clothing/mask/breath/medical) \
		),
	)
	recommended = list(
		"operating computer" = ROOM_ANY_OF(/obj/structure/machinery/computer/operating),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"sterile gloves" = ROOM_ANY_OF(/obj/item/storage/box/gloves, /obj/item/clothing/gloves/latex),
		"sterile masks" = ROOM_ANY_OF(/obj/item/storage/box/masks, /obj/item/clothing/mask/surgical),
		"cleaner" = ROOM_ANY_OF(/obj/item/reagent_containers/spray/cleaner, /obj/item/reagent_containers/spray/sterilizine),
	)

/obj/effect/map_effect/marker/room/medical/exam
	name = "exam room marker"
	required = list(
		ROOM_BASICS,
		"bed" = ROOM_ANY_OF(/obj/structure/bed/padded, /obj/structure/bed/roller),
		ROOM_SEATS(1),
	)
	recommended = list(
		"curtain" = ROOM_ANY_OF(/obj/structure/curtain),
		"medical records" = ROOM_ANY_OF(/obj/structure/filingcabinet/medical, /obj/item/modular_computer),
		"sharps box" = ROOM_ANY_OF(/obj/item/storage/box/unique/sharps),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
	)

/// Where most patients are brought to, also known as the general treatment room, or emergency room.
/obj/effect/map_effect/marker/room/medical/treatment
	name = "treatment room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"patient bed" = ROOM_ANY_OF(/obj/structure/bed/roller, /obj/structure/bed/padded, /obj/structure/roller_rack, /obj/structure/machinery/sleeper),
		"IV drip" = ROOM_ANY_OF(/obj/structure/machinery/iv_drip),
		"medical supplies" = ROOM_ANY_OF( \
			/obj/structure/machinery/vending/medical, \
			/obj/structure/machinery/vending/wallmed1, \
			/obj/structure/machinery/vending/wallmed2, \
			/obj/structure/closet/walllocker/medical, \
			/obj/item/storage/firstaid \
		),
	)
	recommended = list(
		"body scanner" = ROOM_ANY_OF(list(/obj/structure/machinery/bodyscanner, /obj/structure/machinery/body_scanconsole)),
		"blood packs" = ROOM_ANY_OF(/obj/item/reagent_containers/blood),
		"cryo cell" = ROOM_ANY_OF(/obj/structure/machinery/atmospherics/unary/cryo_cell),
		"sharps box" = ROOM_ANY_OF(/obj/item/storage/box/unique/sharps),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"sleeper" = ROOM_ANY_OF(/obj/structure/machinery/sleeper),
		"stasis bags" = ROOM_ANY_OF(/obj/item/bodybag/cryobag),
	)

/obj/effect/map_effect/marker/room/medical/icu
	name = "intensive care unit room marker"
	required = list(
		ROOM_BASICS,
		"patient bed" = ROOM_ANY_OF( \
			/obj/structure/machinery/stasis_bed, \
			/obj/structure/machinery/sleeper, \
			/obj/structure/bed/roller, \
			/obj/structure/bed/padded \
		),
		"IV drip" = ROOM_ANY_OF(/obj/structure/machinery/iv_drip),
	)
	recommended = list(
		"body scanner" = ROOM_ANY_OF(list(/obj/structure/machinery/bodyscanner, /obj/structure/machinery/body_scanconsole)),
		"stasis bed" = ROOM_ANY_OF(/obj/structure/machinery/stasis_bed),
	)

/// Where patients recover.
/obj/effect/map_effect/marker/room/medical/ward
	name = "recovery ward room marker"
	required = list(
		ROOM_BASICS,
		"bed" = ROOM_ANY_OF(/obj/structure/bed/padded, /obj/structure/bed/roller),
		"bedsheet" = ROOM_ANY_OF(/obj/item/bedsheet, /obj/structure/bedsheetbin),
	)
	recommended = list(
		"curtain" = ROOM_ANY_OF(/obj/structure/curtain),
		"IV drip" = ROOM_ANY_OF(/obj/structure/machinery/iv_drip),
		"medical gown" = ROOM_ANY_OF(/obj/item/clothing/under/medical_gown, /obj/structure/closet/secure_closet/personal/patient),
	)

/obj/effect/map_effect/marker/room/medical/reception
	name = "medical reception room marker"
	required = list(
		ROOM_BASICS_LARGE,
		ROOM_TABLES(1),
		ROOM_SEATS(1),
		ROOM_COMPUTER,
	)
	recommended = list(
		"filing cabinet" = ROOM_ANY_OF(/obj/structure/filingcabinet),
		"ringer" = ROOM_ANY_OF(/obj/structure/machinery/ringer, /obj/structure/machinery/ringer_button),
		"roller beds" = ROOM_ANY_OF(/obj/structure/roller_rack, /obj/structure/bed/roller, /obj/item/roller),
	)

/obj/effect/map_effect/marker/room/medical/pharmacy
	name = "pharmacy room marker"
	required = list(
		ROOM_BASICS,
		ROOM_CHEMISTRY,
	)
	recommended = list(
		"chemical storage" = ROOM_ANY_OF( \
			/obj/structure/closet/secure_closet/chemical, \
			/obj/structure/machinery/smartfridge/secure/medbay, \
			/obj/structure/machinery/smartfridge/chemistry \
		),
		"goggles" = ROOM_ANY_OF(/obj/item/clothing/glasses/safety/goggles),
		"hand labeler" = ROOM_ANY_OF(/obj/item/hand_labeler),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"shower" = ROOM_ANY_OF(/obj/structure/machinery/shower),
	)

/// Storage of general medical supplies, like kits, blood, and so on.
/obj/effect/map_effect/marker/room/medical/storage
	name = "medical storage room marker"
	required = list(
		ROOM_BASICS,
		"first aid kits" = ROOM_ANY_OF(/obj/item/storage/firstaid),
	)
	recommended = list(
		"blood packs" = ROOM_ANY_OF(/obj/item/reagent_containers/blood),
		"IV drip" = ROOM_ANY_OF(/obj/structure/machinery/iv_drip),
		"stasis bags" = ROOM_ANY_OF(/obj/item/bodybag/cryobag),
		"syringes" = ROOM_ANY_OF(/obj/item/storage/box/syringes),
	)

/// Where the medical staff get their personal equipment from.
/obj/effect/map_effect/marker/room/medical/equipment
	name = "medical equipment room marker"
	required = list(
		ROOM_BASICS,
		"medical lockers" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/medical3, /obj/structure/closet/secure_closet/medical_para),
	)
	recommended = list(
		"medical belts" = ROOM_ANY_OF(/obj/item/storage/belt/medical),
		"medical HUDs" = ROOM_ANY_OF(/obj/item/clothing/glasses/hud/health),
		"defibrillator" = ROOM_ANY_OF(/obj/item/defibrillator),
	)

/obj/effect/map_effect/marker/room/medical/first_responder
	name = "first responder room marker"
	required = list(
		ROOM_BASICS,
		"first responder equipment" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/medical_para, /obj/item/storage/belt/medical/paramedic),
		"roller beds" = ROOM_ANY_OF(/obj/structure/roller_rack, /obj/structure/bed/roller, /obj/item/roller),
	)
	recommended = list(
		"GPS" = ROOM_ANY_OF(/obj/item/gps),
		"stasis bags" = ROOM_ANY_OF(/obj/item/bodybag/cryobag),
		"voidsuit" = ROOM_ANY_OF(/obj/structure/machinery/suit_cycler/medical, /obj/item/rig/medical),
	)

/obj/effect/map_effect/marker/room/medical/psychiatry
	name = "psychiatry room marker"
	required = list(
		ROOM_BASICS,
		"patient couch" = ROOM_ANY_OF(/obj/structure/bed/psych, /obj/structure/bed/stool/chair/sofa),
		ROOM_TABLES(1),
		ROOM_SEATS(1),
	)
	recommended = list(
		ROOM_COMPUTER,
		"psychiatric locker" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/psychiatric),
	)

/obj/effect/map_effect/marker/room/medical/morgue
	name = "morgue room marker"
	required = list(
		ROOM_BASICS,
		"morgue trays" = ROOM_ANY_OF(/obj/structure/morgue),
	)
	recommended = list(
		"body bags" = ROOM_ANY_OF(/obj/item/storage/box/bodybags, /obj/item/bodybag),
		"sterile gloves" = ROOM_ANY_OF(/obj/item/storage/box/gloves, /obj/item/clothing/gloves/latex),
	)

/obj/effect/map_effect/marker/room/medical/crematorium
	name = "crematorium room marker"
	required = list(
		ROOM_BASICS,
		"crematorium" = ROOM_ANY_OF(/obj/structure/morgue/crematorium),
	)
	recommended = list(
		// it can only be turned on with the button, though that may be mapped outside of the room
		"crematorium button" = ROOM_ANY_OF(/obj/structure/machinery/button/switch/crematorium),
	)
