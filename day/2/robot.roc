app [main!] { cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import cli.Stdin
import cli.Stdout
import Farm exposing [to_color, travel]

main! = |_args| Stdin.read_to_end!()?
	|> List.keep_oks(to_color)
	|> List.fold(0, travel)
	|> U64.to_str
	|> Stdout.line!
