import days/d1
import days/d11
import days/d2
import days/d2_2025
import days/d3
import days/d4
import days/d5
import days/d6
import days/d7
import days/d8
import days/d9
import gleam/int
import gleam/io
import utils

pub fn main() -> Nil {
  io.println("Hello from aoc_2026!")
  day11()
}

pub fn day1() -> Nil {
  let input = utils.read_day(1)
  io.println("Day 1 Part 1 : " <> { d1.part1(input) |> int.to_string })
  io.println("Day 1 Part 2 : " <> { d1.part2(input) |> int.to_string })
}

pub fn day2() -> Nil {
  let input = utils.read_day(2)
  io.println("Day 2 Part 1 : " <> { d2.part1(input) |> int.to_string })
  io.println("Day 2 Part 2 : " <> { d2.part2(input) |> int.to_string })
}

pub fn day2_2025() -> Nil {
  let input = utils.read_day(20_252)
  io.println("Day 2 Part 1 : " <> { d2_2025.part1(input) |> int.to_string })
  io.println("Day 2 Part 2 : " <> { d2_2025.part2(input) |> int.to_string })
}

pub fn day3() -> Nil {
  let input = utils.read_day(3)
  io.println("Day 3 Part 1 : " <> { d3.part1(input) |> int.to_string })
  io.println("Day 3 Part 2 : " <> { d3.part2(input) |> int.to_string })
}

pub fn day4() -> Nil {
  let input = utils.read_day(4)
  io.println("Day 4 Part 1 : " <> { d4.part1(input) |> int.to_string })
  io.println("Day 4 Part 2 : " <> { d4.part2(input) |> int.to_string })
}

pub fn day5() -> Nil {
  let input = utils.read_day(5)
  io.println("Day 5 Part 1 : " <> { d5.part1(input) |> int.to_string })
  io.println("Day 5 Part 2 : " <> { d5.part2(input) |> int.to_string })
}

pub fn day6() -> Nil {
  let input = utils.read_day(6)
  io.println("Day 6 Part 1 : " <> { d6.part1(input) |> int.to_string })
  io.println("Day 6 Part 2 : " <> { d6.part2(input, 2026) })
}

pub fn day7() -> Nil {
  let input = utils.read_day(7)
  io.println("Day 7 Part 1 : " <> { d7.part1(input) })
  io.println("Day 7 Part 2 : " <> { d7.part2(input) })
}

pub fn day8() -> Nil {
  let input = utils.read_day(8)
  io.println("Day 8 Part 1 : " <> { d8.part1(input) })
  io.println("Day 8 Part 2 : " <> { d8.part2(input) })
}

pub fn day9() -> Nil {
  let input = utils.read_day(9)
  io.println("Day 9 Part 1 : " <> { d9.part1(input) })
  io.println("Day 9 Part 2 : " <> { d9.part2(input) |> int.to_string })
}

pub fn day11() -> Nil {
  let input = utils.read_day(11)
  io.println("Day 11 Part 1 : " <> { d11.part1(input) })
  io.println("Day 11 Part 2 : " <> { d11.part2(input) })
}
