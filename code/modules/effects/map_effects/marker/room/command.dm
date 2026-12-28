ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/command)
	name = "command room marker"

/// Where the ship is controlled from.
/obj/effect/map_effect/marker/room/command/bridge
	name = "bridge room marker"
	required = list(
		ROOM_BASICS_LARGE,
		ROOM_SEATS(1),
		"helm console" = ROOM_ANY_OF(/obj/structure/machinery/computer/ship/helm),
		"engine console" = ROOM_ANY_OF(/obj/structure/machinery/computer/ship/engines),
		"sensors console" = ROOM_ANY_OF(/obj/structure/machinery/computer/ship/sensors),
	)
	recommended = list(
		ROOM_COMPUTER,
		"navigation console" = ROOM_ANY_OF(/obj/structure/machinery/computer/ship/navigation),
		"targeting console" = ROOM_ANY_OF(/obj/structure/machinery/computer/ship/targeting),
	)

/// Office of someone in charge of a department.
/obj/effect/map_effect/marker/room/command/head_office
	name = "head office room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(1),
		ROOM_COMPUTER,
	)
	recommended = list(
		"fax machine" = ROOM_ANY_OF(/obj/structure/machinery/photocopier/faxmachine),
		"filing cabinet" = ROOM_ANY_OF(/obj/structure/filingcabinet),
		"keycard authentication device" = ROOM_ANY_OF(/obj/structure/machinery/keycard_auth),
		"locker" = ROOM_ANY_OF(/obj/structure/closet/secure_closet),
		"paper shredder" = ROOM_ANY_OF(/obj/structure/machinery/papershredder),
		"requests console" = ROOM_ANY_OF(/obj/structure/machinery/requests_console),
		"stamp" = ROOM_ANY_OF(/obj/item/stamp),
	)

/// Office of a representative, consular, liaison, or the like.
/obj/effect/map_effect/marker/room/command/representative_office
	name = "representative office room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		ROOM_SEATS(2),
		ROOM_COMPUTER,
	)
	recommended = list(
		"fax machine" = ROOM_ANY_OF(/obj/structure/machinery/photocopier/faxmachine),
		"filing cabinet" = ROOM_ANY_OF(/obj/structure/filingcabinet),
		"safe" = ROOM_ANY_OF(/obj/item/storage/secure/safe),
		"stamp" = ROOM_ANY_OF(/obj/item/stamp),
		"tape recorder" = ROOM_ANY_OF(/obj/item/taperecorder),
	)

/obj/effect/map_effect/marker/room/command/vault
	name = "vault room marker"
	required = list(
		ROOM_BASICS,
	)
	recommended = list(
		"bluespace inhibitor" = ROOM_ANY_OF(/obj/structure/machinery/anti_bluespace),
		"camera" = ROOM_ANY_OF(/obj/structure/machinery/camera),
		"turret" = ROOM_ANY_OF(/obj/structure/machinery/porta_turret),
	)

/// Where the AI itself is. No vents or scrubbers are required, as nothing there needs to breathe.
/obj/effect/map_effect/marker/room/command/ai_core
	name = "AI core room marker"
	required = list(
		ROOM_LIT,
		ROOM_ALARMS,
	)
	recommended = list(
		"camera" = ROOM_ANY_OF(/obj/structure/machinery/camera),
		"turret" = ROOM_ANY_OF(/obj/structure/machinery/porta_turret),
		"turret controls" = ROOM_ANY_OF(/obj/structure/machinery/turretid),
	)

/obj/effect/map_effect/marker/room/command/ai_upload
	name = "AI upload room marker"
	required = list(
		ROOM_BASICS,
		"AI upload console" = ROOM_ANY_OF(/obj/structure/machinery/computer/aiupload),
	)
	recommended = list(
		"AI modules" = ROOM_ANY_OF(/obj/item/aiModule),
		"camera" = ROOM_ANY_OF(/obj/structure/machinery/camera),
		"robot upload console" = ROOM_ANY_OF(/obj/structure/machinery/computer/borgupload),
		"turret" = ROOM_ANY_OF(/obj/structure/machinery/porta_turret),
	)
