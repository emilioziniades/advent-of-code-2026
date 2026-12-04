defmodule AocTest do
  use ExUnit.Case,
    async: true,
    parameterize: [
      %{day: 1, type: :example, expected: 186_276, testfn: &Aoc.Day01.part1/1},
      %{day: 1, type: :input, expected: 182_499_840, testfn: &Aoc.Day01.part1/1},
      %{day: 1, type: :example, expected: 193_050, testfn: &Aoc.Day01.part2/1},
      %{day: 1, type: :input, expected: 138_043_584, testfn: &Aoc.Day01.part2/1},
      %{day: 2, type: :input, expected: 3582, testfn: &Aoc.Day02.part1/1},
      %{day: 2, type: :input, expected: 5695, testfn: &Aoc.Day02.part2/1},
      %{day: 3, type: :input, expected: 279, testfn: &Aoc.Day03.part1/1},
      %{day: 3, type: :input, expected: 1110, testfn: &Aoc.Day03.part2/1},
      %{day: 4, type: :example, expected: 16, testfn: &Aoc.Day04.part1/1}
    ]

  test "solution", %{day: day, type: type, expected: expected, testfn: testfn} do
    path = "data/#{type}/day#{Integer.to_string(day) |> String.pad_leading(2, "0")}.txt"

    if type == :input && !File.exists?(path) do
      File.mkdir("data/input")

      aoc_cookie =
        case System.get_env("AOC_COOKIE") do
          nil -> assert false, "AOC_COOKIE not set"
          cookie -> cookie
        end

      case(
        Req.get("https://adventofcode.com/2026/day/#{day}/input",
          headers: [cookie: "session=#{aoc_cookie}"]
        )
      ) do
        {:ok, %Req.Response{status: 200, body: body}} ->
          File.write(path, body)

        {:ok, %Req.Response{status: status}} ->
          assert false, "fetch: non-200 status: #{status}"

        {:error, exception} ->
          assert false, "fetch: exception: #{exception}"
      end
    end

    file = File.read!(path)
    assert expected == testfn.(file)
  end
end
