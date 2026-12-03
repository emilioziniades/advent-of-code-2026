defmodule Aoc.Day03 do
  def part1(input) do
    corners = parse_input(input)

    corners
    |> Enum.map(fn corner -> count_squares(corner, corners) end)
    |> Enum.sum()
  end

  defp count_squares({x, y}, corners) do
    corners
    # build candidate horizontal edges
    |> Enum.filter(fn {x1, y1} -> y == y1 && x1 > x end)
    |> Enum.filter(fn {x1, y1} -> edge_has_square?({x, y}, {x1, y1}, corners) end)
    |> Enum.count()
  end

  defp edge_has_square?({x1, y1}, {x2, y2}, corners) do
    # assumes edge is a horizontal edge
    true = y2 == y1
    true = x2 > x1

    length = x2 - x1

    MapSet.member?(corners, {x1, y1 + length}) && MapSet.member?(corners, {x2, y2 + length})
  end

  def part2(input) do
    corners = parse_input(input)

    corners
    |> Enum.flat_map(fn corner -> get_squares(corner, corners) end)
    |> MapSet.new()
    |> Enum.count()
  end

  defp get_squares({x, y} = corner, corners) do
    corners
    |> Enum.filter(fn c -> c != corner end)
    |> Enum.map(fn {x1, y1} -> get_square({x, y}, {x1, y1}, corners) end)
    |> Enum.reject(&is_nil/1)
  end

  defp get_square({x1, y1} = p1, {x2, y2} = p2, corners) do
    dx = x2 - x1
    dy = y2 - y1

    p3 = {x1 - dy, y1 + dx}
    p4 = {x2 - dy, y2 + dx}

    if MapSet.member?(corners, p3) && MapSet.member?(corners, p4) do
      Enum.sort([p1, p2, p3, p4])
    end
  end

  defp parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)
    |> Enum.map(&Enum.with_index/1)
    |> Enum.with_index()
    |> Enum.flat_map(fn {row, y} -> Enum.map(row, fn {i, x} -> {i, x, y} end) end)
    |> Enum.filter(fn {i, _, _} -> i == "#" end)
    |> Enum.map(fn {_, x, y} -> {x, y} end)
    |> MapSet.new()
  end
end
