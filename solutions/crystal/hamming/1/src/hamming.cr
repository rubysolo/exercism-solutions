class Hamming
  def Hamming.compute(left : String, right : String) : Int
    validate(left, right)

    left.split("")
        .zip(right.split(""))
        .reject { |l, r| l == r }
        .size
  end

  def Hamming.validate(left : String, right : String)
    unless left.size == right.size
      raise ArgumentError.new("strands must be the same length!")
    end
  end
end