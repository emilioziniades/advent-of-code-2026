defmodule AocTest do
  use ExUnit.Case,
    async: true,
    parameterize: [
      %{day: 1, part: 1, type: "example", expected: 186_276, testfn: &Aoc.Day01.part1/1}
    ]

  test "solution", %{day: day, part: part, type: type, expected: expected, testfn: testfn} do
    path = "data/#{type}/day#{Integer.to_string(day) |> String.pad_leading(2, "0")}.txt"
    file = File.read!(path)
    assert testfn.(file) == expected
  end
end
