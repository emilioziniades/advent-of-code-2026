defmodule Aoc.Day01 do
  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_k, v} -> v end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {k, _v} -> k end)
    |> Enum.product()
  end
end
