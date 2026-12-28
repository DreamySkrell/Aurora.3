ABSTRACT_TYPE(/obj/effect/map_effect/marker/room/service)
	name = "service room marker"

/obj/effect/map_effect/marker/room/service/kitchen
	name = "kitchen room marker"
	required = list(
		ROOM_BASICS_LARGE,
		ROOM_TABLES(1),
		"cooking appliance" = ROOM_ANY_OF(/obj/structure/machinery/appliance/cooker),
		"food storage" = ROOM_ANY_OF( \
			/obj/structure/closet/secure_closet/refrigerator, \
			/obj/structure/closet/secure_closet/freezer, \
			/obj/structure/closet/crate/freezer, \
			/obj/structure/machinery/smartfridge \
		),
		"knife" = ROOM_ANY_OF(/obj/item/material/knife, /obj/item/material/kitchen/utensil/knife, /obj/structure/machinery/vending/dinnerware),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
	)
	recommended = list(
		"reagent grinder" = ROOM_ANY_OF(/obj/structure/machinery/reagentgrinder),
		"dinnerware" = ROOM_ANY_OF(/obj/structure/machinery/vending/dinnerware),
		"rolling pin" = ROOM_ANY_OF(/obj/item/material/kitchen/rollingpin),
		"universal enzyme" = ROOM_ANY_OF(/obj/item/reagent_containers/food/condiment/enzyme),
	)

/obj/effect/map_effect/marker/room/service/kitchen_freezer
	name = "kitchen freezer room marker"
	required = list(
		ROOM_BASICS,
	)
	recommended = list(
		"gibber" = ROOM_ANY_OF(/obj/structure/machinery/gibber),
		"meat spike" = ROOM_ANY_OF(/obj/structure/kitchenspike),
	)

/// The part behind the bar counter.
/obj/effect/map_effect/marker/room/service/bar
	name = "bar room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		"alcohol" = ROOM_ANY_OF(/obj/structure/machinery/chemical_dispenser/bar_alc, /obj/structure/machinery/vending/boozeomat),
		"soft drinks" = ROOM_ANY_OF(/obj/structure/machinery/chemical_dispenser/bar_soft, /obj/structure/machinery/vending/boozeomat),
	)
	recommended = list(
		"drinkingware" = ROOM_ANY_OF(/obj/structure/machinery/vending/boozeomat, /obj/structure/machinery/vending/dinnerware/bar, /obj/item/storage/box/drinkingglasses),
		"shaker" = ROOM_ANY_OF(/obj/item/reagent_containers/food/drinks/shaker),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
	)

/// The part behind the cafe counter.
/obj/effect/map_effect/marker/room/service/cafe
	name = "cafe room marker"
	required = list(
		ROOM_BASICS,
		ROOM_TABLES(1),
		"coffee" = ROOM_ANY_OF( \
			/obj/structure/machinery/chemical_dispenser/coffee, \
			/obj/structure/machinery/chemical_dispenser/coffeemaster, \
			/obj/structure/machinery/vending/coffee \
		),
	)
	recommended = list(
		"microwave" = ROOM_ANY_OF(/obj/structure/machinery/appliance/cooker/microwave),
		"sink" = ROOM_ANY_OF(/obj/structure/sink),
		"soft drinks" = ROOM_ANY_OF(/obj/structure/machinery/chemical_dispenser/bar_soft),
	)

/// Where people eat, and not where the food is made.
/obj/effect/map_effect/marker/room/service/dining_hall
	name = "dining hall room marker"
	required = list(
		ROOM_BASICS_LARGE,
		ROOM_TABLES(1),
		ROOM_SEATS(4),
	)
	recommended = list(
		"condiments" = ROOM_ANY_OF(/obj/item/reagent_containers/food/condiment),
		"vending machine" = ROOM_ANY_OF(/obj/structure/machinery/vending),
	)

/obj/effect/map_effect/marker/room/service/hydroponics
	name = "hydroponics room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"hydroponics trays" = ROOM_ANY_OF(/obj/structure/machinery/portable_atmospherics/hydroponics),
		"seeds" = ROOM_ANY_OF(/obj/structure/machinery/seed_storage, /obj/item/seeds),
		"nutrients" = ROOM_ANY_OF(/obj/structure/machinery/vending/hydronutrients, /obj/item/reagent_containers/glass/fertilizer),
		"water source" = ROOM_ANY_OF(/obj/structure/sink, /obj/structure/reagent_dispensers/watertank),
	)
	recommended = list(
		"biogenerator" = ROOM_ANY_OF(/obj/structure/machinery/biogenerator),
		"bucket" = ROOM_ANY_OF(/obj/item/reagent_containers/glass/bucket),
		"seed extractor" = ROOM_ANY_OF(/obj/structure/machinery/seed_extractor),
	)

/obj/effect/map_effect/marker/room/service/chapel
	name = "chapel room marker"
	required = list(
		ROOM_BASICS,
		ROOM_SEATS(2),
	)
	recommended = list(
		ROOM_TABLES(1),
		"candles" = ROOM_ANY_OF(/obj/item/flame/candle, /obj/item/storage/box/fancy/candle_box),
		"religious books" = ROOM_ANY_OF(/obj/structure/bookcase, /obj/item/storage/bible),
	)

/obj/effect/map_effect/marker/room/service/library
	name = "library room marker"
	required = list(
		ROOM_BASICS_LARGE,
		"bookcase" = ROOM_ANY_OF(/obj/structure/bookcase),
		ROOM_SEATS(1),
	)
	recommended = list(
		ROOM_TABLES(1),
		"book binder" = ROOM_ANY_OF(/obj/structure/machinery/bookbinder),
		"book scanner" = ROOM_ANY_OF(/obj/structure/machinery/libraryscanner),
		"library console" = ROOM_ANY_OF(/obj/structure/machinery/librarycomp),
	)

/obj/effect/map_effect/marker/room/service/custodial
	name = "custodial closet room marker"
	required = list(
		ROOM_BASICS,
		"cleaning supplies" = ROOM_ANY_OF( \
			/obj/structure/closet/secure_closet/custodial, \
			/obj/structure/cart/storage/janitorialcart, \
			/obj/item/mop \
		),
		"water source" = ROOM_ANY_OF(/obj/structure/sink, /obj/structure/reagent_dispensers/watertank),
	)
	recommended = list(
		"bucket" = ROOM_ANY_OF(/obj/item/reagent_containers/glass/bucket, /obj/structure/mopbucket),
		"replacement lights" = ROOM_ANY_OF(/obj/item/storage/box/lights),
		"space cleaner" = ROOM_ANY_OF(/obj/structure/reagent_dispensers/peppertank/spacecleaner, /obj/item/reagent_containers/spray/cleaner),
		"trash bags" = ROOM_ANY_OF(/obj/item/storage/bag/trash),
	)
