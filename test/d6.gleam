import days/d6

const example =
  "7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3"

pub fn day6_part1_test() {
  assert example |> d6.part1 == 6
}

pub fn day6_part2_test() {
  assert example |> d6.part2(7) == "12,22"
}
