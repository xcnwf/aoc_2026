import gleam/int
import gleam/list
import gleam/result
import simplifile

pub fn read_day(d: Int) -> String {
  let cur_dir = simplifile.current_directory() |> result.unwrap("")
  let file_path = cur_dir <> "/inputs/d" <> int.to_string(d) <> ".txt"
  simplifile.read(file_path) |> result.unwrap("")
}

pub fn read_day_with(d: Int, with: fn(String) -> value) -> value {
  with(read_day(d))
}

pub fn bimap(t: #(a, b), f: fn(a, b) -> c) -> c {
  f(t.0, t.1)
}

pub fn assert_list(l: List(a), f: fn(a) -> Int, val: Int) -> Nil {
  case l {
    [] -> Nil
    [hd, ..tl] -> {
      assert f(hd) == val
      assert_list(tl, f, val)
    }
  }
}

pub fn assert_examples(
  examples: List(#(String, a)),
  f: fn(String) -> a,
) -> Nil {
  examples
  |> list.fold(Nil, fn(_acc, x) {
    assert f(x.0) == x.1
  })
}
