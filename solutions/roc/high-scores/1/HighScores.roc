HighScores :: {}.{
	latest : List(U64) -> Try(U64, _)
	latest = |scores| {
        List.last(scores)
	}

	personal_best : List(U64) -> Try(U64, _)
	personal_best = |scores| {
		List.max(scores)
	}

	personal_top_three : List(U64) -> List(U64)
	personal_top_three = |scores| {
        scores
        |> List.sort_reversed()
        |> List.take_first(3)
	}
}
