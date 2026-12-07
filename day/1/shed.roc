app [main!] { cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import cli.Stdout
import cli.File

append_all = |acc, line|
	Ok(acc.append(line?))

increment_group = |value| match value {
	Err(Missing) => Ok(1.I32)
	Ok(count) => Ok(count + 1)
}

count_keys = |acc, key|
	acc.update(key, increment_group)

main! = |_args|
	File.open_reader!("input")?.lines()
		|> Stream.collect!
		|> List.map(|line| I32.from_str(line?))
		|> List.fold_try([], append_all)?
		|> List.fold(Dict.empty(), count_keys)
		|> Dict.to_list
		|> List.sort_by_reversed(|(_k, v)| v) # part 2: sort_by
		|> List.take_first(3)
		|> List.map(|(k, _v)| k)
		|> List.fold(1, |acc, id| acc * id)
		|> I32.to_str
		|> Stdout.line!
