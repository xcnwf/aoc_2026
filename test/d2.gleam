import days/d2

pub fn day2_part1_test() {
  assert d2.part1("obbvb") == 16
  assert d2.part1("roygbv") == 11
  assert d2.part1("vbgyor") == 30
  assert d2.part1("vvvvvv") == 35
}

pub fn day2_part2_test() {
  assert d2.part2("rrbbyy") == 32
  assert d2.part2("vrvbvg") == 33
  assert d2.part2("groovyyoyo") == 55
  assert d2.part2("roygbvroygbvroygbv") == 103
}
