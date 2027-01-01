# Meloc

<img src="logo.png" alt="Meloc Logo" width="100" />

**Business rules that anyone can read, and that refuse to run when they fail their own tests.**

Meloc is a small declarative language for rules such as prices, discounts, or eligibility. A module is a text file that says what each rule is for, how it is calculated, and which tests it must pass. An interpreter checks all of it before calculating anything.

> 🔬 **Experimental.** Version 0.1.0 is in development and may still change. Do not use it in production.

**[Try it in your browser](https://meloc-project.github.io)**, without installing anything.

## An example

[`order-total.meloc`](examples/order-total/order-total.meloc)

```nestedtext
doctype: meloc@0.1.0/module
name: order-total

inputs:
  -
    name: subtotal
    type: number
    rules:
      min-value: 0

output:
  intention: Orders over 100 € get a 10% discount.
  type: number
  formula: if subtotal > 100 then subtotal.multiply(0.9) else subtotal

tests:
  -
    intention: A big order gets the discount.
    inputs:
      subtotal: 200
    expected-output: 180
  -
    intention: An order of exactly 100 € gets no discount.
    inputs:
      subtotal: 100
    expected-output: 100
```

Now suppose that a person, or an AI, writes `>=` instead of `>`. The module does not run:

```text
error[test/not-passed]: tests, item 2: expected-output: 100 was expected, but the result is 90 (An order of exactly 100 € gets no discount.)
```

## Try it

The quickest way is the [web page](https://meloc-project.github.io): change the rule and see what happens. It can also [hide the module and show only a calculator](https://meloc-project.github.io/#app=customer-discount).

To run modules on your computer, you need [Rust](https://rust-lang.org/tools/install/) 1.100 or later to build the [interpreter](https://github.com/meloc-project/meloc-interpreter):

```bash
git clone https://github.com/meloc-project/meloc.git
git clone https://github.com/meloc-project/meloc-interpreter.git
cd meloc-interpreter
cargo run -- ../meloc/examples/order-total/order-total.meloc --input subtotal=200
```

It returns `180`. Then change the rule, or one of its tests, and run it again.

## What Meloc gives you

- **The intention stays next to the rule.** Whoever reviews a change can compare what the rule does with what it was meant to do.
- **Tests are part of the module.** Nobody has to remember to run them: a module that fails one of them does not run.
- **Errors appear early.** Types and possibly empty values are checked before the module runs, and every input must meet its rules.
- **Exact numbers.** `0.1.add(0.2)` is `0.3`, and nothing is rounded unless the module says so.
- **Every module ends, and only sees its own data.** It cannot access files, the network, or the clock, so the same inputs always return the same result.

## What it is not

Meloc is not a general-purpose language. A module takes data and returns data: it does not draw screens, call services, or store anything. The application that uses it does that.

It is deliberately less expressive than Python or Rust, and often longer. The bet is that rules are easier to review this way, by people and by AI agents. **That has not been proven yet.**

Meloc does not have some things that you may expect:

- **Dates:** there is no type for them. A module can receive a number of days that the application has already counted.
- **Percentages:** 10% is written `0.1`.
- **Units:** a number does not know whether it is euros or kilos, so Meloc does not notice if you add them together. Say it in the name: `weight-kg`.
- **Imports:** a module cannot use another one.

## Learn more

- [Specification](spec/index.md): the whole language.
- [Manifest](manifest.md): the principles behind every decision.
- [Examples](examples): some of them also in Python, Rust, and Gleam. `tic-tac-toe` needs version 0.2.0, which does not exist yet.

## Current status

- **0.1.0, spring 2027:** inputs, calculations, rules, and tests. The specification and the interpreter are being finished.
- **0.2.0, later:** state and actions, to build things such as a tic-tac-toe game.

## Contribute

The most useful thing you can do now is to **write one real rule of yours in Meloc** and [tell us](https://github.com/meloc-project/meloc/issues) where it was confusing, too long, or impossible.

## License

Code: MIT License. Logo and Brand: All Rights Reserved.

You may use the Meloc logo to indicate compatibility or attribution. Do not modify the logo or claim ownership.

Contact selector.yardas_0u@icloud.com for commercial use permissions.
