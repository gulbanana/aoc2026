app [main!] { cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import cli.Stdin
import cli.Stdout

colors = "roygbv".to_utf8()

to_color = |i| colors.find_first_index(|c| c == i)

travel = |distance, waypoint| {
	color = distance % 6
	if color < waypoint {
		distance + waypoint - color
	} else {
		distance + (waypoint + 6) - color
	}
}

main! = |_args| Stdin.read_to_end!()?
	|> List.keep_oks(to_color)
	|> List.fold(0, travel)
	|> U64.to_str
	|> Stdout.line!
