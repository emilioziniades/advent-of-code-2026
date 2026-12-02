defmodule AocTest.Day02 do
  use ExUnit.Case, async: true

  for {input, expected} <- [
        {"obbvb", 16},
        {"roygbv", 11},
        {"vbgyor", 30},
        {"vvvvvv", 35}
      ] do
    test "day02-part1-example-#{input}" do
      assert Aoc.Day02.part1(unquote(input)) == unquote(expected)
    end
  end

  for {input, expected} <- [
        {"rybryb", 32},
        {"vrvbvg", 33},
        {"groovyyoyo", 55},
        {"roygbvroygbvroygbv", 103}
      ] do
    test "day02-part2-example-#{input}" do
      assert Aoc.Day02.part2(unquote(input)) == unquote(expected)
    end
  end
end
