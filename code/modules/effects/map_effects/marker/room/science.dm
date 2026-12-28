ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/science)
	name = "science room marker"

/obj/effect/map_effect/marker/room/science/research_lab
	name = "research and development lab room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"research console" = ROOM_ANY_OF(/obj/structure/machinery/computer/rdconsole),
		"destructive analyzer" = ROOM_ANY_OF(/obj/structure/machinery/r_n_d/destructive_analyzer),
		"protolathe" = ROOM_ANY_OF(/obj/structure/machinery/r_n_d/fabricator/protolathe),
		"circuit imprinter" = ROOM_ANY_OF(/obj/structure/machinery/r_n_d/fabricator/circuit_imprinter),
	)
	recommended = list(
		"autolathe" = ROOM_ANY_OF(/obj/structure/machinery/fabricator/autolathe),
		"materials" = ROOM_ANY_OF(/obj/item/stack/material),
		"stock parts" = ROOM_ANY_OF(/obj/item/stock_parts),
		"sulphuric acid" = ROOM_ANY_OF(/obj/structure/reagent_dispensers/acid, /obj/item/reagent_containers/glass/beaker/sulphuric),
	)

/obj/effect/map_effect/marker/room/science/chemistry
	name = "chemistry lab room marker"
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
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
	)

/// The cooled chamber with the server itself. No scrubber or alarms are required, as it has its own atmosphere.
/obj/effect/map_effect/marker/room/science/server
	name = "research server room marker"
	required = list(
		ROOM_LIT,
		"research server" = ROOM_ANY_OF(/obj/structure/machinery/r_n_d/server),
	)

/obj/effect/map_effect/marker/room/science/telescience
	name = "telescience room marker"
	required = list(
		ROOM_BASICS,
		"telescience console" = ROOM_ANY_OF(/obj/structure/machinery/computer/telescience),
	)
	recommended = list(
		"GPS" = ROOM_ANY_OF(/obj/item/gps),
	)

/obj/effect/map_effect/marker/room/science/xenobiology
	name = "xenobiology room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"slime extractor" = ROOM_ANY_OF(/obj/structure/machinery/slime_extractor),
		"monkey cubes" = ROOM_ANY_OF(/obj/item/storage/box/unique/monkeycubes),
	)
	recommended = list(
		"extract storage" = ROOM_ANY_OF(/obj/structure/machinery/smartfridge/secure/extract),
		"slime baton" = ROOM_ANY_OF(/obj/item/melee/baton/slime),
		"slime scanner" = ROOM_ANY_OF(/obj/item/slime_scanner),
		"syringes" = ROOM_ANY_OF(/obj/item/storage/box/syringes),
		"water source" = ROOM_ANY_OF(/obj/structure/sink),
	)

/obj/effect/map_effect/marker/room/science/dissection
	name = "xenobiology dissection room marker"
	required = list(
		ROOM_BASICS,
		"operating table" = ROOM_ANY_OF(/obj/structure/machinery/optable, /obj/structure/bed/roller),
		"surgery tools" = ROOM_ANY_OF(/obj/item/storage/firstaid/surgery, /obj/item/storage/box/fancy/tray),
	)
	recommended = list(
		"autopsy scanner" = ROOM_ANY_OF(/obj/item/autopsy_scanner),
		"operating computer" = ROOM_ANY_OF(/obj/structure/machinery/computer/operating),
		"sharps box" = ROOM_ANY_OF(/obj/item/storage/box/unique/sharps),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"sterile gloves" = ROOM_ANY_OF(/obj/item/storage/box/gloves, /obj/item/clothing/gloves/latex),
	)

/obj/effect/map_effect/marker/room/science/xenobotany
	name = "xenobotany room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"hydroponics trays" = ROOM_ANY_OF(/obj/structure/machinery/portable_atmospherics/hydroponics),
		"lysis-isolation centrifuge" = ROOM_ANY_OF(/obj/structure/machinery/botany/extractor),
		"bioballistic delivery system" = ROOM_ANY_OF(/obj/structure/machinery/botany/editor),
		"seed extractor" = ROOM_ANY_OF(/obj/structure/machinery/seed_extractor),
		"seeds" = ROOM_ANY_OF(/obj/structure/machinery/seed_storage, /obj/item/seeds),
	)
	recommended = list(
		"flora data disks" = ROOM_ANY_OF(/obj/item/disk/botany, /obj/item/storage/box/botanydisk),
		"nutrients" = ROOM_ANY_OF(/obj/structure/machinery/vending/hydronutrients),
		"water source" = ROOM_ANY_OF(/obj/structure/sink),
	)

/obj/effect/map_effect/marker/room/science/anomaly_lab
	name = "anomaly lab room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"anomaly analyser" = ROOM_ANY_OF(list(/obj/structure/machinery/artifact_analyser, /obj/structure/machinery/artifact_scanpad)),
	)
	recommended = list(
		"anomaly batteries" = ROOM_ANY_OF(/obj/item/anobattery),
		"anomaly power utilizer" = ROOM_ANY_OF(/obj/item/anodevice),
	)

/// Where anomalies are contained in.
/// No fire alarm is required, as anomalies can easily start fires.
/obj/effect/map_effect/marker/room/science/anomaly_isolation
	name = "anomaly isolation room marker"
	required = list(
		ROOM_LIT,
		ROOM_VENTILATED,
		"air alarm" = ROOM_EXACTLY(1, /obj/structure/machinery/alarm),
	)
	recommended = list(
		"anomaly harvester" = ROOM_ANY_OF(list(/obj/structure/machinery/artifact_harvester, /obj/structure/machinery/artifact_scanpad)),
		"anomaly container" = ROOM_ANY_OF(/obj/structure/anomaly_container),
	)

/obj/effect/map_effect/marker/room/science/spectrometry
	name = "spectrometry lab room marker"
	required = list(
		ROOM_BASICS,
		"radiocarbon spectrometer" = ROOM_ANY_OF(/obj/structure/machinery/radiocarbon_spectrometer),
	)
	recommended = list(
		"coolant" = ROOM_ANY_OF(/obj/structure/reagent_dispensers/coolanttank),
		"geiger counter" = ROOM_ANY_OF(/obj/item/geiger),
		"nanopaste" = ROOM_ANY_OF(/obj/item/stack/nanopaste),
	)
