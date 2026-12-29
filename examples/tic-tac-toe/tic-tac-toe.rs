#[derive(Clone, Copy, PartialEq)]
enum Cell {
    Empty,
    X,
    O,
}

const LINES: [[usize; 3]; 8] = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6],
];

fn get_winner(board: &[Cell; 9]) -> Option<Cell> {
    for [a, b, c] in LINES {
        if board[a] != Cell::Empty
            && board[a] == board[b]
            && board[b] == board[c]
        {
            return Some(board[a]);
        }
    }
    None
}

fn play(board: &mut [Cell; 9], player: &mut Cell, position: usize) {
    assert!(position < 9, "Invalid position");
    assert!(get_winner(board).is_none(), "Game already finished");
    assert!(board[position] == Cell::Empty, "Cell already occupied");

    board[position] = *player;
    *player = if *player == Cell::X { Cell::O } else { Cell::X };
}

fn main() {
    let mut board = [Cell::Empty; 9];
    let mut player = Cell::X;

    for position in [0, 3, 1, 4, 2] {
        play(&mut board, &mut player, position);
    }

    assert!(get_winner(&board) == Some(Cell::X));
}
