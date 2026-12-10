Assert :: [].{
	eq = |actual, expected| {
		if actual != expected {
			dbg expected
			dbg actual
		}
		actual == expected
	}
}
