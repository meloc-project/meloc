import gleam/dict
import gleam/io
import gleam/int

pub fn main() {
  let income = 2000

  let expenses = dict.from_list([
    #("housing", 800),
    #("food", 300),
    #("transport", 100),
  ])

  let total_expenses =
    expenses
    |> dict.values
    |> list.fold(0, int.add)

  let balance = income - total_expenses

  io.println("Income: " <> int.to_string(income))
  io.println("Total expenses: " <> int.to_string(total_expenses))
  io.println("Balance: " <> int.to_string(balance))
}
