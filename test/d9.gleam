import days/d9

const example1 =
  "...#..
......
F...F.
L..7..
......
...#.."

const example2 =
  "F-7
|#|
L-J"

const example3 =
  "..........
.|.F..|...
..|....-..
...L.F-..J
L...#...-.
.....-...|
..7#L..|..
|.........
..||..-.-.
.........."

pub fn day9_part1_test() {
  assert example1 |> d9.part1 |> echo == "290_521"
  assert example2 |> d9.part1 |> echo == "50_104"
  assert example3 |> d9.part1 |> echo == "1_853_455"
}

pub fn day9_part2_test() {
  todo
}
