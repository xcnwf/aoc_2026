import days/d3

const inputs_1 = [
  "#...#
.....
.....
.....
#...#",

  ".#..#
.....
.....
.#..#
.....",

  ".....
.....
.##..
.##..
.....",

  "#.###
.##.#
##.##
.#.#.
.##.#",
]

const inputs_2 = [
  "#..#
.##.
.##.
#..#",

  "#...#
.....
..#.#
.....
#.#.#",

  "#...#..
.......
..#...#
.......
#...#..
.......
..#...#",

  ".##..
.##.#
.....
#.##.
..##.",
]

const input_5 =
  "#.#.#
.....
#.#.#
.....
#.#.#"

const input_30 =
  "#####
#####
#####
#####
#####"

pub fn assert_list(l: List(a), f: fn(a) -> Int, val: Int) -> Nil {
  case l {
    [] -> Nil
    [hd, ..tl] -> {
      assert f(hd) == val
      assert_list(tl, f, val)
    }
  }
}

pub fn day3_part1_test() {
  assert_list(inputs_1, d3.part1, 1)
  assert_list(inputs_2, d3.part1, 2)
  assert d3.part1(input_5) == 5
  assert d3.part1(input_30) == 30
}

pub fn day3_part2_test() {
  assert d3.part2(
      ".#...
....#
.....
#....
...#.",
    )
    == 1
}
