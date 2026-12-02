defmodule Aoc.Day02 do
  @letters %{?r => 0, ?o => 1, ?y => 2, ?g => 3, ?b => 4, ?v => 5}

  def move(next, position) do
    current_letter = Integer.mod(position, 6)
    next_letter = @letters[next]
    # mod(n-1, 6) + 1 in order to wrap distance between 1 and 6
    distance_to_next = Integer.mod(next_letter - current_letter - 1, 6) + 1
    position + distance_to_next
  end

  def part1(input) do
    x = input |> String.trim() |> String.to_charlist()
    Enum.reduce(x, 0, &move/2)
  end
end
