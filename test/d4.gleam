import days/d4
import gleam/list
import utils.{assert_examples}

const examples = [
  #("rgbrgbrgbr", 3),
  #("?rv", 2),
  #("o??v???y", 5),
  #("??bg?v??", 4),
  #("??b?????", 1),
  #("???", 1),
]

pub fn day4_part1_test() {
  examples
  |> list.map(fn(x) { #(x.0, x.1) })
  |> assert_examples(d4.part1)
}
