function distance(s1::AbstractString, s2::AbstractString)::Int
  length(s1) == length(s2) || throw(ArgumentError("length of s1 not equal to length of s2."))
  diffs = split(s1, "") .!= split(s2, "")
  sum(diffs)
end