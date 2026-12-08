import days/d8

const example =
  "Seed: abcde
Password start: 60
Password length: 8
"

pub fn day8_part1_test() {
  assert example |> d8.part1 |> echo == "dceacbed"
}

pub fn day8_part2_test() {
  assert example |> d8.part2 |> echo == "edebcaac"
}
