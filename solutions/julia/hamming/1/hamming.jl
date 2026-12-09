function distance(s1::AbstractString, s2::AbstractString)::Int
  length(s1) == length(s2) || throw(ArgumentError("length of s1 not equal to length of s2."))
  pairs = zip(s1, s2)
  diffs = map((t::Tuple) -> t[1] == t[2] ? 0 : 1, pairs)
  reduce(+, 0, diffs)
end