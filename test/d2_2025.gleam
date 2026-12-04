import days/d2_2025 as d2
import gleam/list
import utils.{assert_list}

const examples = [
  #("11-22", [11, 22]),
  #("95-115", [99]),
  #("998-1012", [1010]),
  #("1188511880-1188511890", [1_188_511_885]),
  #("222220-222224", [222_222]),
  #("1698522-1698528", []),
  #("446443-446449", [446_446]),
  #("38593856-38593862", [3_859_385]),
]

pub fn day2_2025_part1_test() {
  examples
  |> list.fold(Nil, fn(_acc, x) {
    assert d2.part1_invalid(x.0) == x.1
  })
}

pub fn day2_2025_part2_test() {
  assert d2.part2("rrbbyy") == 32
  assert d2.part2("vrvbvg") == 33
  assert d2.part2("groovyyoyo") == 55
  assert d2.part2("roygbvroygbvroygbv") == 103
}
