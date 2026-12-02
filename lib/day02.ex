defmodule Aoc.Day02 do
  @letters %{?r => 0, ?o => 1, ?y => 2, ?g => 3, ?b => 4, ?v => 5}

  def move(next, position) do
    current_letter = Integer.mod(position, 6)
    next_letter = @letters[next]
    # mod(n-1, 6) + 1 in order to wrap distance between 1 and 6 instead of 0 and 5
    distance_to_next = Integer.mod(next_letter - current_letter - 1, 6) + 1
    position + distance_to_next
  end

  def part1(input) do
    steps = parse_input(input)
    Enum.reduce(steps, 0, &move/2)
  end

  def part2(input) do
    steps = input |> parse_input() |> max_move()
    Enum.reduce(steps, 0, &move/2)
  end

  def max_move(input) do
    # sort so that it is rvbgyo
    priority = %{@letters | ?r => 6}

    input
    |> Enum.frequencies()
    |> Enum.flat_map(fn {k, v} -> List.duplicate(k, v) end)
    |> Enum.sort_by(fn x -> Map.get(priority, x) end, :desc)
  end

  def parse_input(input) do
    input |> String.trim() |> String.to_charlist()
  end
end
