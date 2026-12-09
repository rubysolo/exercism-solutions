function is_leap_year(year::Int)
  divisible_by(4)(year) && !divisible_by(100)(year) || divisible_by(400)(year)
end

function divisible_by(divisor::Int)
  function(dividend::Int)
    dividend % divisor == 0
  end
end