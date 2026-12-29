from enum import Enum


class Cell(Enum):
    EMPTY = ""
    X = "X"
    O = "O"


LINES = (
    (0, 1, 2), (3, 4, 5), (6, 7, 8),
    (0, 3, 6), (1, 4, 7), (2, 5, 8),
    (0, 4, 8), (2, 4, 6),
)

board = [Cell.EMPTY] * 9
player = Cell.X


def get_winner():
    for a, b, c in LINES:
        if board[a] == board[b] == board[c] != Cell.EMPTY:
            return board[a]
    return None


def play(position):
    global player

    if not 0 <= position < 9:
        raise ValueError("Invalid position")
    if get_winner() is not None:
        raise ValueError("Game already finished")
    if board[position] != Cell.EMPTY:
        raise ValueError("Cell already occupied")

    board[position] = player
    player = Cell.O if player == Cell.X else Cell.X


for position in (0, 3, 1, 4, 2):
    play(position)

print(get_winner().value)
