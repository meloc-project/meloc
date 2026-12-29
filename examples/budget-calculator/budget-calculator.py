income = 2000

expenses = {
    "housing": 800,
    "food": 300,
    "transport": 100,
}

total_expenses = sum(expenses.values())
balance = income - total_expenses
print(f"Income: {income}")
print(f"Total expenses: {total_expenses}")
print(f"Balance: {balance}")