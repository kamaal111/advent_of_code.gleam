import gleam/int
import gleam/list
import gleam/string

type Direction {
  Left
  Right
}

type Rotation {
  Rotation(direction: Direction, distance: Int)
}

type Dial {
  Dial(position: Int)
}

const dial_upper_bound = 100

const dial_start = 50

pub fn solve_part1(input: String) -> String {
  string.split(input, "\n")
  |> list.filter_map(make_rotation_from_line)
  |> list.fold(from: #(Dial(dial_start), 0), with: collect_zero_ends)
  |> fn(result) { { result.1 } }
  |> int.to_string
}

fn collect_zero_ends(acc: #(Dial, Int), rotation: Rotation) -> #(Dial, Int) {
  let new_dial = rotate_dial(acc.0, rotation)
  case new_dial.position == 0 {
    True -> #(new_dial, acc.1 + 1)
    False -> #(new_dial, acc.1)
  }
}

fn rotate_dial(dial: Dial, rotation: Rotation) -> Dial {
  case rotation.direction {
    Left -> {
      let subtraction = rotation.distance % dial_upper_bound
      let potentially_new_position = dial.position - subtraction
      let new_position = case potentially_new_position < 0 {
        True -> potentially_new_position + dial_upper_bound
        False -> potentially_new_position
      }
      Dial(new_position)
    }
    Right -> {
      let addition = rotation.distance % dial_upper_bound
      let potentially_new_position = dial.position + addition
      let new_position = case potentially_new_position >= dial_upper_bound {
        True -> potentially_new_position % dial_upper_bound
        False -> potentially_new_position
      }
      Dial(new_position)
    }
  }
}

fn make_rotation_from_line(line: String) -> Result(Rotation, Nil) {
  let trimmed_line = string.trim(line)
  let line_width = string.length(trimmed_line)
  case line_width == 0 {
    True -> Error(Nil)
    False -> {
      let direction =
        string.slice(trimmed_line, 0, 1) |> make_direction_from_character

      case string.slice(trimmed_line, 1, line_width) |> int.parse {
        Ok(dist) -> Ok(Rotation(direction: direction, distance: dist))
        Error(_) -> panic as "Should certainly be a number"
      }
    }
  }
}

fn make_direction_from_character(char: String) -> Direction {
  case char {
    "L" -> Left
    "R" -> Right
    _ -> panic as "There should only be either L or R"
  }
}
