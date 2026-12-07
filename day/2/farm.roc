app [main!] { cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import cli.Stdin
import cli.Stdout

idx = |c| match c {
	'r' => Ok(0)
	'o' => Ok(1)
	'y' => Ok(2)
	'g' => Ok(3)
	'b' => Ok(4)
	'v' => Ok(5) # v
	_ => Err(EOL)
}

travel = |distance, waypoint| {
	location = distance % 6
	if location < waypoint {
		distance + waypoint - location
	} else {
		distance + (waypoint + 6) - location
	}
}

try_travel = |distance, waypoint| match waypoint {
	Ok(w) => travel(distance, w)
	Err(_) => distance
}

main! = |_args| Stdin.bytes!()?
	|> List.map(idx)
	|> List.fold(0, try_travel)
	|> U32.to_str
	|> Stdout.line!
