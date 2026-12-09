"Sum the squares of the numbers up to the given number"
function square_of_sum(n::Int)
  sum(1:n)^2
end

"Square the sum of the numbers up to the given number"
function sum_of_squares(n::Int)
  map(x -> x^2, 1:n) |> sum
end

"Subtract sum of squares from square of sums"
function difference(n::Int)
  square_of_sum(n) - sum_of_squares(n)
end