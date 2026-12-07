import days/d7
import gleam/list
import utils.{assert_examples}

const example =
  "A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B"

pub fn day7_part1_test() {
  assert example |> d7.part1 == "10185,13797"
}

pub fn day7_part2_test() {
  Nil
}
