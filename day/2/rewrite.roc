app [main!] { cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import cli.Stdin
import cli.Stdout

colors = "roygbv".to_utf8()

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

decrement_group = |value| match value {
	Ok(1) => Err(Missing)
	Ok(count) => Ok(count - 1)
	Err(Missing) => crash "key not found"
}

count_keys = |acc, key| acc.update(key, |value| Ok((value ?? 0.U16) + 1))

best = |state, color| {
	for compromise in 0..<6 {
		insn = (color + 6 - compromise) % 6
		if state.contains(insn) {
			return insn
		}
	}
	crash "out of colors"
}

gen = |state, dist, acc| if state.is_empty() {
	Ok(acc)
} else {
	current_color = dist % 6
	next_color = best(state, current_color)
	suffix = to_insn(next_color)?
	gen(state.update(next_color, decrement_group), travel(dist, next_color), acc.concat(suffix))
}

main! = |_args| Stdin.read_to_end!()?
	|> List.keep_oks(to_color)
	|> List.fold(Dict.empty(), count_keys)
	|> gen(0, "")?
	|> Stdout.line!
