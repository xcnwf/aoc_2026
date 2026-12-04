import days/d1

const input1 =
  "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

pub fn day1_part1_test() {
  assert d1.part1(input1) == 186_276
}

pub fn day1_part2_test() {
  assert d1.part2(input1) == 193_050
}
