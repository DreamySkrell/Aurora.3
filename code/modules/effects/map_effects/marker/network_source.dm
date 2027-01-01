/// Network source marker. Marks where the pipes and cables of a network come from, such as a substation.
/// Used by the SleepyDMM map editor: the pipes and cables it generates for a network keep a short way back to this marker.
/// One marker is for both pipes and cables. Put one per network, on a tile of that network's areas,
/// near the pipe and cable ends that lead into it. By itself does nothing in game.
/obj/effect/map_effect/marker/network_source
	name = "network source marker"
	desc = "See comments/documentation in code."
	color = "#ffd24a"
