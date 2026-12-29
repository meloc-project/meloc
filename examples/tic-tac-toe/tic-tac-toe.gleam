import gleam/list

pub type Player {
  X
  O
}

pub type Cell {
  Empty
  Occupied(Player)
}

pub type Game {
  Game(board: List(Cell), turn: Player)
}

pub type MoveError {
  InvalidPosition
  CellOccupied
  GameFinished
}

const lines = [
  #(0, 1, 2), #(3, 4, 5), #(6, 7, 8),
  #(0, 3, 6), #(1, 4, 7), #(2, 5, 8),
  #(0, 4, 8), #(2, 4, 6),
]

fn cell(board: List(Cell), position: Int) -> Cell {
  let assert Ok(value) = board |> list.drop(position) |> list.first
  value
}

pub fn winner(board: List(Cell)) -> Result(Player, Nil) {
  case lines
    |> list.find(fn(line) {
      let #(a, b, c) = line
      let first = cell(board, a)
      first != Empty && first == cell(board, b) && first == cell(board, c)
    })
  {
    Ok(#(a, _, _)) -> {
      let assert Occupied(player) = cell(board, a)
      Ok(player)
    }
    Error(_) -> Error(Nil)
  }
}

pub fn play(game: Game, position: Int) -> Result(Game, MoveError) {
  case position, winner(game.board) {
    _, Ok(_) -> Error(GameFinished)
    p, _ if p < 0 || p >= 9 -> Error(InvalidPosition)
    p, _ -> {
      case cell(game.board, p) {
        Occupied(_) -> Error(CellOccupied)
        Empty -> {
          let board = list.index_map(game.board, fn(value, index) {
            case index == p {
              True -> Occupied(game.turn)
              False -> value
            }
          })
          let turn = case game.turn {
            X -> O
            O -> X
          }
          Ok(Game(board, turn))
        }
      }
    }
  }
}

pub fn main() {
  let initial = Game(list.repeat(Empty, 9), X)
  let assert Ok(game) =
    list.try_fold([0, 3, 1, 4, 2], initial, play)

  let assert Ok(X) = winner(game.board)
}
