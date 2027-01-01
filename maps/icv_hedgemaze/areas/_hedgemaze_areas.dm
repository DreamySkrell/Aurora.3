/**
 * Areas of the ICV Hedgemaze.
 *
 * This file only has the master area. The other files in this folder have the rest, one per department.
 * Abstract areas are only there to be inherited from, and should not be mapped.
 * Every area that is mapped should have its own color, so that it can be told apart from others in the map editor.
 */

ABSTRACT_TYPE(/area/hedgemaze)
	name = "Hedgemaze (PARENT AREA - DON'T USE)"
	icon_state = "white128a"
	color = "#ff00f2"
	station_area = TRUE
	ambience = AMBIENCE_GENERIC
