defmodule Lasagna do
  def expected_minutes_in_oven do
    40
  end

  def remaining_minutes_in_oven(oven_time_so_far) do
    expected_minutes_in_oven() - oven_time_so_far
  end

  def preparation_time_in_minutes(layer_count) do
    layer_count * 2
  end

  def total_time_in_minutes(layer_count, oven_time_so_far) do
    preparation_time_in_minutes(layer_count) + oven_time_so_far
  end

  def alarm do
    "Ding!"
  end
end
