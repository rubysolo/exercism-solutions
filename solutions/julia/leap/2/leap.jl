function is_leap_year(year::Int)
  quadrennial(year) && !centennial(year) || quadricentennial(year)
end

function divisible_by(divisor::Int, dividend::Int)
  dividend % divisor == 0
end

function quadrennial(year::Int)
  divisible_by(4, year)
end

function centennial(year::Int)
  divisible_by(100, year)
end

function quadricentennial(year::Int)
  divisible_by(400, year)
end