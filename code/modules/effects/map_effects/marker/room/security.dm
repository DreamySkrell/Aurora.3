ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/security)
	name = "security room marker"

/obj/effect/map_effect/marker/room/security/armory
	name = "armory room marker"
	required = list(
		ROOM_BASICS,
		"weapon storage" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/guncabinet, /obj/structure/weapons_rack),
	)
	recommended = list(
		"recharger" = ROOM_ANY_OF(/obj/structure/machinery/recharger),
		"weapons" = ROOM_ANY_OF(/obj/item/gun),
	)

/// Where the security staff get their personal equipment from.
/obj/effect/map_effect/marker/room/security/equipment
	name = "security equipment room marker"
	required = list(
		ROOM_BASICS,
		"security lockers" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/security),
	)
	recommended = list(
		"flashlights" = ROOM_ANY_OF(/obj/item/flashlight),
		"radios" = ROOM_ANY_OF(/obj/item/radio),
		"recharger" = ROOM_ANY_OF(/obj/structure/machinery/recharger),
		"security vendor" = ROOM_ANY_OF(/obj/structure/machinery/vending/security),
	)

/obj/effect/map_effect/marker/room/security/checkpoint
	name = "security checkpoint room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(1),
		ROOM_COMPUTER,
	)
	recommended = list(
		"recharger" = ROOM_ANY_OF(/obj/structure/machinery/recharger),
		"security locker" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/security),
	)

/// Shared part of the brig, where multiple prisoners can be held.
/obj/effect/map_effect/marker/room/security/brig
	name = "communal brig room marker"
	required = list(
		ROOM_BASICS_LARGE,
		ROOM_TABLES(1),
		ROOM_SEATS(1),
	)
	recommended = list(
		"flasher" = ROOM_ANY_OF(/obj/structure/machinery/flasher),
		"food or drinks" = ROOM_ANY_OF( \
			/obj/structure/machinery/appliance/cooker/microwave, \
			/obj/structure/reagent_dispensers/water_cooler, \
			/obj/structure/machinery/vending/snack, \
			/obj/item/storage/box/snack \
		),
	)

/// Cell for a single prisoner to stay in. No alarms are required, as to not have the prisoner mess with them.
/obj/effect/map_effect/marker/room/security/brig_cell
	name = "brig cell room marker"
	required = list(
		ROOM_LIT,
		ROOM_VENTILATED,
		"bed" = ROOM_ANY_OF(/obj/structure/bed/padded, /obj/structure/bed/roller),
	)
	recommended = list(
		"bedsheet" = ROOM_ANY_OF(/obj/item/bedsheet),
		"flasher" = ROOM_ANY_OF(/obj/structure/machinery/flasher),
		"prisoner locker" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/brig),
	)

/// Where prisoners are processed, or held for only a short time.
/obj/effect/map_effect/marker/room/security/holding_cell
	name = "holding cell room marker"
	required = list(
		ROOM_BASICS,
		ROOM_SEATS(1),
	)
	recommended = list(
		ROOM_TABLES(1),
		"prisoner locker" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/brig),
		"sentencing console" = ROOM_ANY_OF(/obj/structure/machinery/computer/sentencing),
	)

/obj/effect/map_effect/marker/room/security/interrogation
	name = "interrogation room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(2),
	)
	recommended = list(
		"tape recorder" = ROOM_ANY_OF(/obj/item/taperecorder),
	)

/obj/effect/map_effect/marker/room/security/interrogation_monitoring
	name = "interrogation monitoring room marker"
	required = list(
		ROOM_BASICS,
		ROOM_SEATS(1),
	)
	recommended = list(
		"telescreen" = ROOM_ANY_OF(/obj/structure/machinery/computer/security/telescreen),
	)

/obj/effect/map_effect/marker/room/security/investigations_office
	name = "investigations office room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(1),
		ROOM_COMPUTER,
	)
	recommended = list(
		"camera" = ROOM_ANY_OF(/obj/item/camera),
		"crime scene kit" = ROOM_ANY_OF(/obj/item/storage/briefcase/crimekit),
		"filing cabinet" = ROOM_ANY_OF(/obj/structure/filingcabinet),
		"investigator locker" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/investigator),
		"tape recorder" = ROOM_ANY_OF(/obj/item/taperecorder),
	)

/obj/effect/map_effect/marker/room/security/forensics
	name = "forensics lab room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		"DNA analyzer" = ROOM_ANY_OF(/obj/structure/machinery/dnaforensics),
		"microscope" = ROOM_ANY_OF(/obj/structure/machinery/microscope),
	)
	recommended = list(
		"evidence bags" = ROOM_ANY_OF(/obj/item/storage/box/evidence),
		"microscope slides" = ROOM_ANY_OF(/obj/item/storage/box/slides),
		"swabs" = ROOM_ANY_OF(/obj/item/storage/box/swabs),
	)

/obj/effect/map_effect/marker/room/security/autopsy
	name = "autopsy room marker"
	required = list(
		ROOM_BASICS,
		"operating table" = ROOM_ANY_OF(/obj/structure/machinery/optable, /obj/structure/bed/roller),
		"autopsy tools" = ROOM_ANY_OF(/obj/item/storage/box/fancy/tray/autopsy, /obj/item/autopsy_scanner),
	)
	recommended = list(
		"body bags" = ROOM_ANY_OF(/obj/item/storage/box/bodybags, /obj/item/bodybag),
		"morgue tray" = ROOM_ANY_OF(/obj/structure/morgue),
		"sharps box" = ROOM_ANY_OF(/obj/item/storage/box/unique/sharps),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"sterile gloves" = ROOM_ANY_OF(/obj/item/storage/box/gloves, /obj/item/clothing/gloves/latex),
		"sterile masks" = ROOM_ANY_OF(/obj/item/storage/box/masks, /obj/item/clothing/mask/surgical),
	)

/obj/effect/map_effect/marker/room/security/evidence_storage
	name = "evidence storage room marker"
	required = list(
		ROOM_BASICS,
		"evidence storage" = ROOM_ANY_OF(/obj/structure/closet/secure_closet/evidence, /obj/structure/machinery/smartfridge/tradeshelf/evidence),
	)
	recommended = list(
		"evidence bags" = ROOM_ANY_OF(/obj/item/storage/box/evidence),
		"hand labeler" = ROOM_ANY_OF(/obj/item/hand_labeler),
	)

/// The part of the firing range that is being shot at.
/obj/effect/map_effect/marker/room/security/firing_range
	name = "firing range room marker"
	required = list(
		ROOM_LIT,
		"target stake" = ROOM_ANY_OF(/obj/structure/target_stake),
	)
