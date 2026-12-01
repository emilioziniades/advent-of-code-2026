defmodule Aoc.Day01 do
  def part1(input) do
    solve(input, :desc)
  end

  def part2(input) do
    solve(input, :asc)
  end

  def solve(input, order) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_k, v} -> v end, order)
    |> Enum.take(3)
    |> Enum.map(fn {k, _v} -> k end)
    |> Enum.product()
  end
end
