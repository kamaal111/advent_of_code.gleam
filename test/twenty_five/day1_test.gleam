import twenty_five/day1

pub fn day1_part1_example_test() {
  let example =
    "
    L68
    L30
    R48
    L5
    R60
    L55
    L1
    L99
    R14
    L82
  "
  assert day1.solve_part1(example) == "3"
}
