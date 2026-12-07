import days/d5
import gleam/list
import utils.{assert_examples}

const example = "[9] [*9] [/2] [1->9] [oct] [bksp]"

pub fn day5_part1_test() {
  assert example |> d5.part1 |> echo == 4268
}

pub fn day5_part2_test() {
  assert example |> d5.part2 |> echo == 35_332_647
}
