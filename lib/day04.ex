defmodule Aoc.Day04 do
  @letters ["r", "o", "y", "g", "b", "v"]

  def part1(input) do
    input |> parse_input() |> Enum.map(&shortest_sequence(&1, ""))
  end

  defp parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> IO.inspect()
  end

  def shortest_sequence(barcode, sequence) do
    IO.inspect(barcode, sequence)

    candidate =
      String.duplicate(
        sequence,
        Integer.floor_div(
          String.length(barcode),
          max(String.length(sequence), 1)
        )
      )

    if String.starts_with?(candidate, barcode) do
      String.length(sequence)
    end

    Enum.map(@letters, fn letter -> sequence <> letter end)
    |> Enum.map(fn seq -> shortest_sequence(barcode, seq) end)
    |> Enum.min()
  end
end
