defmodule Teenager do
  def hey(input) do
    cond do
      silent?(input)   -> "Fine. Be that way."
      asking?(input)   -> "Sure."
      shouting?(input) -> "Woah, chill out!"
      true             -> "Whatever."
    end
  end

  defp shouting?(input), do: String.upcase(input) == input
  defp asking?(input),   do: String.last(input) == "?"
  defp silent?(input),   do: String.rstrip(input) == ""
end