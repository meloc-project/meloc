use std::collections::HashMap;

fn main() {
    let income = 2000;

    let expenses = HashMap::from([
        ("housing", 800),
        ("food", 300),
        ("transport", 100),
    ]);

    let total_expenses: i32 = expenses.values().sum();
    let balance = income - total_expenses;

    println!("Income: {income}");
    println!("Total expenses: {total_expenses}");
    println!("Balance: {balance}");
}
