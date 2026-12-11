import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/result
import gleam/set
import gleam/string
import lib/vec2.{type Vec2}
import utils.{bimap}

type TreeGrid {
  TreeGrid(height: Int, width: Int, vals: List(List(Bool)))
}

type TreeSet =
  set.Set(Vec2)

fn tree_indexes(grid: TreeGrid) -> TreeSet {
  list.index_fold(grid.vals, set.new(), fn(acc, line, y) {
    set.union(
      acc,
      list.index_fold(line, set.new(), fn(acc, val, x) {
        case val {
          True -> set.insert(acc, vec2.new(x, y))
          False -> acc
        }
      }),
    )
  })
}

fn parse_input(input: String) -> #(TreeGrid, TreeSet) {
  let vals =
    input
    |> string.trim
    |> string.split("\n")
    |> list.map(string.to_graphemes)
    |> list.map(list.map(_, with: fn(x) { x == "#" }))

  let height = list.length(vals)
  let width = list.first(vals) |> result.unwrap([]) |> list.length

  let grid = TreeGrid(height:, width:, vals:)
  let poses: TreeSet = tree_indexes(grid)
  #(grid, poses)
}

fn make_square(p1: Vec2, p2: Vec2) -> List(Vec2) {
  // Rotate the vector right and use it to make 4 points
  let d_w = p2.y - p1.y
  let d_h = p1.x - p2.x
  [p1, p2, vec2.new(p1.x + d_w, p1.y + d_h), vec2.new(p2.x + d_w, p2.y + d_h)]
}

fn square_in(trees: TreeSet, p1: Vec2, p2: Vec2) -> Bool {
  make_square(p1, p2)
  |> list.all(set.contains(trees, _))
}

pub fn part1(input: String) -> Int {
  let #(_grid, trees) = parse_input(input)
  let grid_lines =
    set.fold(trees, dict.new(), fn(acc, tree) {
      dict.upsert(acc, tree.y, fn(l) {
        option.unwrap(l, []) |> list.prepend(tree)
      })
    })

  dict.fold(grid_lines, 0, fn(acc, _key, row) {
    let pairs = list.combination_pairs(row)
    list.fold(pairs, acc, fn(acc, pair) {
      case square_in(trees, pair.0, pair.1) {
        True -> acc + 1
        False -> acc
      }
    })
  })
}

pub fn part2(input: String) -> Int {
  let #(_grid, trees) = parse_input(input)

  let pairs =
    trees
    |> set.to_list
    |> list.sort(fn(p1, p2) {
      order.break_tie(int.compare(p1.y, p2.y), int.compare(p1.x, p2.x))
    })
    |> list.combination_pairs
    |> list.filter(fn(t) { t.0.x >= t.1.x })

  pairs
  |> list.map(bimap(_, make_square))
  |> list.filter(list.all(_, set.contains(trees, _)))
  // |> list.filter(bimap(_, square_in(trees,_,_)))
  |> list.length
}
