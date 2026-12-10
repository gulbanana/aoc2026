app [main!] { cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst", lib: "../../lib.roc" }

import cli.Stdin
import cli.Stdout
import lib.Assert

Point : { x : U64, y : U64 }

Index := List(List(U64)).{
	new = Index.([[]])

	is_eq = |a, b| {
		Index.(a1) = a
		Index.(b1) = b
		a1 == b1
	}

	append_line : Index, U64, U64 -> Index
	append_line = |Index.(index), line, value| {
		var $ix = index
		while $ix.len() <= line {
			$ix = $ix.append([])
		}
		$ix = $ix.set(line, ($ix.get(line) ?? []).append(value)) ?? []
		Index.($ix)
	}

	expect Assert.eq(append_line(Index.([[1, 2]]), 0, 3), Index.([[1, 2, 3]]))
	expect Assert.eq(append_line(Index.([[1], []]), 2, 2), Index.([[1], [], [2]]))

	after : Index, U64, U64 -> List(U64)
	after = |Index.(index), line, value| {
		l = index.get(line) ?? []
		l.drop_if(|v| v <= value)
	}

	expect Assert.eq(after(Index.([[1], [2, 3]]), 1, 1), [2, 3])
	expect Assert.eq(after(Index.([[1], [2, 3]]), 0, 1), [])

	find : Index, U64, U64 -> Bool
	find = |Index.(index), line, value| {
		l = index.get(line) ?? []
		l.any(|v| v == value)
	}
}

parse_map : List(Str) -> List(Point)
parse_map = |lines| {
	cast_index = |(i, l)| (i, l)

	var $ps = []
	for (y, line) in lines.iter().with_index().map(cast_index) {
		for (x, c) in line.iter_utf8().with_index().map(cast_index) {
			if c == '#' {
				$ps = $ps.append({ x, y })
			}
		}
	}
	$ps
}

build_indexes : List(Point) -> { rows : Index, cols : Index }
build_indexes = |points| {
	cols = points.fold(Index.new, |ix, p| ix.append_line(p.x, p.y))
	rows = points.fold(Index.new, |ix, p| ix.append_line(p.y, p.x))
	{ rows, cols }
}

count_squares : List(Point), { rows : Index, cols : Index } -> U64
count_squares = |points, { rows, cols }| {
	tops = points.join_map(|p| rows.after(p.y, p.x).map(|x| (p, { x, y: p.y }, x - p.x)))
	has_bottom = |(tl, tr, side)| cols.find(tl.x, tl.y + side) and cols.find(tr.x, tr.y + side)
	tops.keep_if(has_bottom).len()
}

main! = |_args|
	Stdin.lines()
		|> Stream.collect!
		|> List.keep_oks(|l| l)
		|> parse_map
		|> (|ps| (ps, build_indexes(ps)))
		|> (|(ps, ixs)| count_squares(ps, ixs))
		|> U64.to_str
		|> Stdout.line!

sms1 = ["#.###", ".##.#", "##.##", ".#.#.", ".##.#"]
expect Assert.eq(1, count_squares(sms1 |> parse_map, sms1 |> parse_map |> build_indexes))

mds2 = [".##..", ".##.#", ".....", "#.##.", "..##."]
expect Assert.eq(2, count_squares(mds2 |> parse_map, mds2 |> parse_map |> build_indexes))

lgs2 = ["#...#..", ".......", "..#...#", ".......", "#...#..", ".......", "..#...#"]
expect Assert.eq(2, count_squares(lgs2 |> parse_map, lgs2 |> parse_map |> build_indexes))

fs1 = ["##", "##"]
expect Assert.eq(1, count_squares(fs1 |> parse_map, fs1 |> parse_map |> build_indexes))

fs5 = ["###", "###", "###"]
expect Assert.eq(5, count_squares(fs5 |> parse_map, fs5 |> parse_map |> build_indexes))

fs30 = ["#####", "#####", "#####", "#####", "#####"]
expect Assert.eq(30, count_squares(fs30 |> parse_map, fs30 |> parse_map |> build_indexes))
