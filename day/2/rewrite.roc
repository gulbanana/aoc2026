app [main!] { cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import cli.Stdin
import cli.Stdout

to_color = |c| match c {
	'r' => Ok(0)
	'o' => Ok(1)
	'y' => Ok(2)
	'g' => Ok(3)
	'b' => Ok(4)
	'v' => Ok(5) # v
	_ => Err(EOL)
}

to_insn = |c| match c {
	0 => Ok("r")
	1 => Ok("o")
	2 => Ok("y")
	3 => Ok("g")
	4 => Ok("b")
	5 => Ok("v")
	_ => Err(NotAColor)
}

travel = |distance, waypoint| {
	color = distance % 6
	if color < waypoint {
		distance + waypoint - color
	} else {
		distance + (waypoint + 6) - color
	}
}

increment_group = |value| match value {
	Err(Missing) => Ok(1)
	Ok(count) => Ok(count + 1)
}

decrement_group = |value| match value {
	Err(Missing) => Ok(1)
	Ok(1) => Err(Missing)
	Ok(count) => Ok(count - 1)
}

count_keys = |acc, key| match key {
	Err(EOL) => acc
	Ok(k) => acc.update(k, increment_group)
}

best = |acc, color, compromise| {
	insn = (color + 6 - compromise) % 6
	if acc.contains(insn) {
		insn
	} else {
		best(acc, color, compromise + 1)
	}
}

# gen : Dict(U8, U32), U32 -> Str
gen = |acc, distance| if acc.is_empty() {
	Ok("")
} else {
	current_color = distance % 6
	next_color = best(acc, current_color, 0)
	prefix = gen(acc.update(next_color, decrement_group), travel(distance, next_color))?
	Ok(to_insn(next_color)?.concat(prefix))
}

main! = |_args| Stdin.bytes!()?
	|> List.map(to_color)
	|> List.fold(Dict.empty(), count_keys)
	|> gen(0)?
	|> Stdout.line!
