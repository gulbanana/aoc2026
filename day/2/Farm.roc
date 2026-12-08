colors = "roygbv".to_utf8()

Farm :: [].{
	to_color = |i| colors.find_first_index(|c| c == i)

	to_insn = |c| Str.from_utf8([colors.get(c)?])

	travel = |distance, waypoint| {
		color = distance % 6
		if color < waypoint {
			distance + waypoint - color
		} else {
			distance + (waypoint + 6) - color
		}
	}
}

expect "obbvb".to_utf8().keep_oks(Farm.to_color).fold(0, Farm.travel) == 16
