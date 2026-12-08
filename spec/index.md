# The Meloc Specification

- **Specification version**: 0.0.0 (MVP, in development)
- **Last update**: 8 December 2026

Meloc is a specification for building software through declarations. It defines a minimal, human-readable schema for creating complete, self-contained, and portable software modules that humans and AI agents can understand, verify, and maintain.

This document is the normative reference for the Meloc language. The key words MUST, MUST NOT, SHOULD, SHOULD NOT, and MAY are to be interpreted as described in [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119).

## 1. Concepts

A **module** is a NestedText document that represents a complete, self-contained piece of software defined by this specification. The tool that reads and executes it is the **interpreter**. The person, entity, or technology that writes it is the **author**.

Meloc modules are:

- Executable
- Self-descriptive
- Minimal
- Able to receive and return data
- Able to declare and manage internal data
- Able to offer available actions

Meloc is guided by seven principles: human-first software, data over code, simplicity, transparency, security and reliability, universality and reusability, and controlled evolution. They prioritize clarity, verifiability, and maintainability over expressiveness or raw efficiency.

## 2. Document Format

A Meloc module MUST be a valid [NestedText 3.9b1](https://nestedtext.org/) document encoded in UTF-8. Its top-level value MUST be a dictionary: every key is a **field**, and every field defines a module property.

The following constraints apply:

- Empty values and duplicated fields MUST NOT appear.
- Comments start with `#`.
- `doctype` MUST be the first field (see §4.1).
- Field order is otherwise free.

When hosted in a file system, a module MUST use the `.meloc` file extension, and the corresponding MIME type is `application/vnd.meloc`.

Example:

```meloc
doctype: meloc@0.0.0/module
name: mood-tracker
display-name: Mood Tracker
```

## 3. Names

### 3.1 Safe names

A **safe name** identifies a module or an element within it. It MUST:

- Have at least one character and at most 64 characters.
- Contain only lowercase ASCII letters, digits, and hyphens.
- Not contain consecutive hyphens.
- Start with a letter.
- End with a letter or a digit.
- Not be a reserved word (§3.2).
- Be unique within its scope (§3.3).

Examples: `max-value`, `tic-tac-toe-engine`, `player-name-2`.

### 3.2 Reserved words

The following words are reserved and MUST NOT be used as safe names:

`and`, `else`, `if`, `it`, `no`, `none`, `not`, `or`, `some`, `then`, `yes`

### 3.3 Uniqueness

Every named element MUST be unique within its scope: property names inside a module, inputs inside the same function, options inside the same select, and so on.

## 4. Module Fields

The following table summarizes the fields a module may contain.

| Field | Value | Required |
| --- | --- | --- |
| `doctype` | Text | Yes |
| `name` | Safe name | Yes |
| `display-name` | Text | No |
| `version` | Semantic version | No |
| `inputs` | List of input properties | No |
| `output` | Output definition | No |
| `static` | List of static properties | No |
| `data` | List of data properties | No |
| `derived` | List of derived properties | No |
| `actions` | List of actions | No |
| `operations` | List of operations | No |
| `selects` | List of selects | No |

### 4.1 `doctype`

Declares that the document is a Meloc module and indicates which version of this specification it follows. It is mandatory and MUST be the first field.

Its value MUST be a text with the format `meloc@{semver}/module`, where `{semver}` is a complete semantic version with all three numbers (`major.minor.patch`). See §10.

The interpreter MUST declare which specification version it supports and MUST reject modules using an incompatible version with an explicit error.

Example:

```meloc
doctype: meloc@0.0.0/module
```

### 4.2 `name`

Declares the unique name that identifies the module. It is mandatory and its value MUST be a safe name (§3.1).

When the module is hosted in a file system, the file name without the extension MUST match the value of this field: for example, `mood-tracker.meloc` for `name: mood-tracker`.

Example:

```meloc
doctype: meloc@0.0.0/module
name: mood-tracker
```

### 4.3 `display-name`

Declares the natural name of the module, as opposed to its safe name. It is optional and its value MUST be a text.

### 4.4 `version`

Declares the version of the module itself, independent from the specification version declared in `doctype`. It is optional and MUST be a complete semantic version. See §10.

### 4.5 `inputs`

Declares the data the module receives when executed. It is optional and MUST be a list of input properties. Each input property is a dictionary with:

- `name` (MUST): a safe name, unique within the module and among the other inputs.
- `type` (MUST): a type expression (§5).
- `default-value` (conditional): a formula expression. It MUST NOT appear unless the type is optional, and it MUST appear when the type is optional.

Input properties are read-only and have no `access` field. The interpreter provides their values when the module is executed; when an optional input receives no value, `default-value` is used.

Example:

```meloc
inputs:
  -
    name: person
    type: text?
    default-value: "world"
```

### 4.6 `output`

Declares the value the module returns after execution. It is optional and MUST be a dictionary with:

- `type` (MUST): a type expression.
- `formula` (MUST): a formula expression that resolves the returned value.

Example:

```meloc
output:
  type: text
  formula: "Hello, Meloc!"
```

### 4.7 `static`

Declares immutable properties loaded at the beginning of the execution. It is optional and MUST be a list of static properties. Each static property is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties.
- `type` (MUST): a type expression.
- `access` (MAY): `open` (default) or `private`. See §7.
- `value` (MUST): a formula expression.

Example:

```meloc
static:
  -
    name: line-positions
    type: list(list(number))
    value: list(list(1, 2, 3), list(4, 5, 6))
```

### 4.8 `data`

Declares mutable properties. It is optional and MUST be a list of data properties. Each data property is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties.
- `type` (MUST): a type expression.
- `access` (MAY): `open` (default), `controlled`, or `private`. See §7.
- `initial-value` (MUST): a formula expression.

Data properties are always readable and modifiable from inside the module. From outside, `open` allows reading and modification, `controlled` allows reading only, and `private` hides the property.

Example:

```meloc
data:
  -
    name: board
    type: list(text?)
    initial-value: list()
```

### 4.9 `derived`

Declares properties calculated from other properties. It is optional and MUST be a list of derived properties. Each derived property is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties.
- `type` (MUST): a type expression.
- `access` (MAY): `open` (default) or `private`. See §7.
- `formula` (MUST): a formula expression.

Derived properties are read-only; `access` only controls whether they are visible from outside.

Example:

```meloc
derived:
  -
    name: turn
    type: number
    formula: board.filter(it = some).count.add(1)
```

### 4.10 `actions`

Declares functions that may modify the module's data. It is optional and MUST be a list of actions. Each action is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties.
- `access` (MAY): `open` (default) or `private`. See §7.
- `inputs` (MAY): a list of input properties with the same shape as §4.5.
- `modifies` (MAY): a list of safe names referring to data properties.
- `do` (MUST): a formula expression. Mutation (`//`) is only allowed on properties listed in `modifies`.

An action is invoked from outside the module, and its inputs are only visible inside it.

### 4.11 `operations`

Declares pure functions that return a value without modifying the module's data. It is optional and MUST be a list of operations. Each operation is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties.
- `access` (MAY): `open` (default) or `private`. See §7.
- `inputs` (MAY): a list of input properties with the same shape as §4.5.
- `output` (MUST): a dictionary with `type` and `formula`, like §4.6.

### 4.12 `selects`

Declares named enumerations. It is optional and MUST be a list of selects. Each select is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties.
- `options` (MUST): a non-empty list of unique safe names.

A select name MAY be used as a type expression (§5), and a value of that type MUST be one of its options.

Example:

```meloc
selects:
  -
    name: symbol
    options:
      - cross
      - circle
```

## 5. Types

Properties and outputs declare their type with a **type expression**. Types constrain the values a property may hold at any moment.

### 5.1 Type expressions

A type expression is one of:

- A base type: `assertion`, `number`, or `text`.
- A list type: `list(T)`, where `T` is a type expression.
- The name of a select (§4.12).
- Any of the above followed by `?`, which marks it as optional (§5.6).

When lists are nested, the deepest level MUST be a base type or a select. Examples: `number`, `list(list(text))`, `number?`, `list(list(assertion?)?)?`.

All values match `some`, the opposite of `none` (absence of value). A property MUST hold a `some` value unless its type is optional.

Rule fields constrain a property or an output beyond its type. They are declared as sibling fields of `type`, and the available rules depend on the type.

### 5.2 Assertions

The type is written `assertion`. It admits only two values: `yes` and `no`. Equality is allowed. It has no rules.

Native properties:

- `as-text`: converts the value into text (`no` → `"no"`).

### 5.3 Numbers

The type is written `number`. It admits any rational number: `5`, `-3`, `8.75`.

Numbers are exact rationals: arithmetic never rounds implicitly, and `1.divide(3)` keeps one third as its exact value. Fractions are not literals; non-terminating decimals are written in canonical repeating form, where `0.3...` means 0.333..., `0.9... = 1`, and `0.09... = 0.1`.

Equality is performed in the most natural sense: `5.00 = 5` resolves to `yes`.

Rule fields:

- `is-integer`: the number cannot have decimals. It is not compatible with `is-natural`.
- `is-natural`: the number cannot have decimals and MUST be greater than or equal to 1. It is not compatible with `is-integer`.
- `max-value`: the maximum allowed value.
- `min-value`: the minimum allowed value.

In 0.0.0, rule fields are specified but not enforced yet.

Native properties and functions:

- `absolute`: the absolute value.
- `add(number: number)`: arithmetic addition.
- `as-text`: the canonical Meloc number form as text.
- `clamp(min: number, max: number)`: limits the value to an inclusive range; `min` cannot be greater than `max`.
- `divide(by: number)`: exact division; division by zero is an error.
- `is-even`: whether the number is even (assertion).
- `is-odd`: whether the number is odd (assertion).
- `modulo(by: number)`: remainder of the division; a zero divisor is an error.
- `multiply(number: number)`: arithmetic multiplication.
- `power(of: number)`: integer exponentiation; the exponent must be whole.
- `root(degree: number)`: exact nth root; the degree must be a positive whole number, and a non-exact root is an error.
- `round`: rounds to the nearest integer.
- `round-down`: rounds down.
- `round-to(decimal-places: number)`: rounds to the given number of decimal places, which must be whole.
- `round-up`: rounds up.
- `subtract(number: number)`: arithmetic subtraction.

### 5.4 Texts

The type is written `text`. It admits any UTF-8 sequence: `Hello, Meloc! 🍑`.

Equality is literal: `"hello" = " hello "` resolves to `no`.

Rule fields:

- `count`: the fixed length in characters. It is not compatible with optional values (`text?`), `min-count`, or `max-count`.
- `max-count`: the maximum length in characters.
- `min-count`: the minimum length in characters.

Native properties and functions:

- `add(text: text)`: concatenates a text at the end.
- `as-assertion`: reads a `yes`/`no` text as an assertion; any other text is an error.
- `as-list`: the list of one-character texts.
- `as-number`: reads the text as a number; invalid text is an error.
- `as-presence`: reads a `none`/`some` text as a presence value; any other text is an error.
- `as-text`: the text itself.
- `capitalized`: uppercases the first letter and leaves the rest unchanged.
- `contains(text: text)`: whether the text contains the exact given text (assertion).
- `count`: the number of characters.
- `ends-with(text: text)`: whether the text ends with the exact given text (assertion).
- `lowercase`: the text in lowercase.
- `replace(occurrence: text, replacement: text, count?)`: replaces all occurrences, or at most `count`; `count=1` replaces only the first.
- `replace-all(occurrence: text, replacement: text)`: replaces every occurrence.
- `replace-first(occurrence: text, replacement: text)`: replaces only the first occurrence.
- `spaces-collapsed`: collapses every run of whitespace into a single space.
- `split(by: text)`: splits the text into a list of texts.
- `starts-with(text: text)`: whether the text starts with the exact given text (assertion).
- `trimmed`: removes leading and trailing whitespace.
- `uppercase`: the text in uppercase.

### 5.5 Lists

The type is written `list(T)`, where `T` is the item type. All items MUST have the same type. Literals are written `list(...)`: `list(yes, no)`, `list(5, -3, 8.75)`.

Equality compares each item: `list(1, 2) = list(1, 2)` resolves to `yes`.

Indices are whole numbers and 1-based: the first position is always `1`. `get` and `set` require an existing position.

Rule fields:

- `count`: the fixed length in items. It is not compatible with optional values (`list?`), `min-count`, or `max-count`.
- `max-count`: the maximum length in items.
- `min-count`: the minimum length in items.

Native properties and functions:

- `add(item: value)`: a copy with the item appended; the item must match the item type.
- `as-list`: a copy of the list itself.
- `as-text`: joins the items without a separator, converting non-text items.
- `count`: the number of items.
- `every(it expression)`: whether every item satisfies an assertion (assertion).
- `fill(value: value, count: number)`: a new list with the value repeated; the count must be a non-negative whole number.
- `filter(it expression)`: only the items that match the assertion.
- `get(index: number)`: the value at the given position.
- `has-items`: whether the list contains items (assertion).
- `join(list: list)`: concatenates two lists.
- `join-as-text(separator: text)`: joins the items using the separator, converting non-text items.
- `replace(occurrence: value, replacement: value, count?)`: a copy replacing all matches, or at most `count`; `count=1` replaces only the first match.
- `replace-all(occurrence: value, replacement: value)`: a copy with every match replaced.
- `reverse`: a copy with the items in reverse order.
- `set(index: number, value: value)`: a copy with the value at the given position replaced.
- `transform(it expression)`: a list produced by transforming each item.

### 5.6 None, some, and optional types

`none` represents the absence of a value and `some` its presence: `0 = none` resolves to `no`, and `no = some` resolves to `yes`.

`none` is only a valid value when the property type is optional (`?`). `some` is not a concrete value: it is mainly useful for comparisons such as `friends = some`; expressions such as `friends.set(1, some)` are not valid.

The optional modifier may be used at any level of a type expression: `number?`, `list(list(assertion?)?)?`.

`none` and `some` provide the native property `as-text`, which returns `"none"` and `"some"` respectively.

## 6. Formulas

A **formula** is an expression used in fields such as `formula`, `default-value`, `initial-value`, `value`, and `do`. It may:

- Use values of any type, including `none` and `some`.
- Reference other properties in scope.
- Call attributes and functions depending on the type.
- Perform equality and logic operations.
- Use logic statements.

A formula MUST NOT return a value that does not fulfill the property's type and rules.

### 6.1 Text literals

In NestedText, quotes are part of the scalar. Therefore `formula: "my-value.some-attribute"` is a text, while `formula: my-value.some-attribute` is a property read. The former `expr` keyword is not part of the language.

### 6.2 Property reads

A bare safe name references a property in scope. Property names are resolved before applying attributes or functions.

### 6.3 Attributes and functions

Attributes and functions are accessed with the dot separator (`.`): `some-list.count`.

Functions receive inputs between parentheses, separated by commas. Inputs may be passed positionally or by name:

- Positional: `fruits.set(1, "Peach")`
- Named: `some-list.set(-index 1, -value "Peach")`

Positional and named syntax MUST NOT be mixed in the same call. In named syntax, an assertion input may omit its value to mean `yes` (tag syntax): `create-user(-is-active)`.

Some attributes and functions modify the value itself. This is called **mutation** and is only allowed in actions that declare the affected properties in `modifies`. Mutation uses the double slash separator (`//`) instead of the dot: `my-number//round` mutates the number, while `my-number.round` returns the rounded value.

### 6.4 `it` expressions

Some list functions receive an **it expression** instead of an input. The function iterates over the items, and `it` represents the current item: `list("peach", "raspberry").filter(it.starts-with("p"))` returns `list("peach")`.

Nesting is possible, but each function call introduces its own `it`. Nested expressions shadow the outer one, so an inner `it` never references the `it` of an enclosing call.

### 6.5 Operations

- **Logic**: `and`, `or`, `not`. They only work with assertions.
- **Equality**: `=`, `!=`. They work with any value, including `none` and `some`.
- **Comparison**: `>`, `>=`, `<=`, `<`. They only work with numbers.

### 6.6 Logic statements

Logic statements use the keywords `if`, `then`, and `else`. All three are mandatory: `if some-list.count = 1 then "Hello" else none`. They are expressions, not block statements, and may be nested.

### 6.7 Scope

A formula can reference properties in its own scope and in enclosing scopes. It cannot see elements nested inside a sibling property: for example, a module formula cannot access an input of one of its actions, while a formula inside that action can. Each function call or action introduces a new scope, and nested `it` expressions shadow outer ones.

## 7. Access Control

Access control distinguishes two points of view:

- **Inside**: reading or modifying a property from the module's own properties or actions.
- **Outside**: reading or modifying a property from the interpreter or, in future versions, from another module that consumes it as a dependency.

The `access` field MAY be present in most properties (input properties are the exception) and accepts:

| Rule | Read from outside | Modify from outside |
| --- | --- | --- |
| `open` (default) | Yes | Yes, for data properties |
| `controlled` | Yes | No |
| `private` | No | No |

`controlled` is only valid for data properties. A `private` property is invisible from outside: it behaves as if it did not exist. From inside the module, all properties remain accessible according to their nature.

## 8. Module Usage and Life Cycle

Modules are directly executed by the interpreter. When executed, a module takes its inputs and produces its output. In future versions, modules will also be accessible from other modules that consume them as dependencies.

During execution, accessible fields are called **properties**. The following properties are exposed:

- `doctype`, `meloc-version` (extracted from `doctype`), `name`, `display-name`, and `version`: always available and not modifiable.
- Each input property: available and not modifiable.
- Each data property, unless private: modifiable from outside only when open.
- Each derived property, unless private: not modifiable.
- Each operation and action, unless private.

The interpreter executes a module in this order:

1. Loads static properties (`static`).
2. Loads operation functions (`operations`).
3. Loads action functions (`actions`).
4. Loads input properties (`inputs`).
5. Loads data properties (`data`).
6. Loads and calculates derived properties (`derived`).
7. Produces the output (`output`), if specified.

The interpreter is responsible for data persistence, which is held in memory by default whenever the environment allows it.

## 9. Validation

A module is valid if:

- It is a valid NestedText 3.9b1 document.
- Its top-level value is a dictionary.
- It has no empty values or duplicated fields.
- It has a valid `doctype` field, placed first.
- It has a valid `name` field.
- When hosted in a file system, its file name matches the `name` field.
- The rest of the fields, if present, are valid.

The interpreter MUST NOT execute an invalid module. Errors MUST be explicit and deterministic, and SHOULD identify the offending field and cause. Errors may come from the document format, a field, a type expression, a formula, or the execution itself.

## 10. Versioning

Meloc follows [Semantic Versioning 2.0.0](https://semver.org/). Versions appear in:

- `doctype`: the version of the specification used by the module. It MUST be a complete `major.minor.patch` version.
- `version`: the version of the module itself. It is optional and independent from the specification version.

While the specification is below 1.0, it is unstable and every version MUST be written in full. Implementations have their own release versions, independent from the specification version.

## 11. Implementations

The core library is written in Rust 1.100. Version 0.0.0 also provides a functional console implementation for macOS, Linux, and PowerShell. Web (JavaScript) and mobile (Android/iOS) implementations are planned for future releases.

The core interpreter and each implementation have their own release versions, independent from the specification version they follow.

## 12. MVP Scope (0.0.0)

Version 0.0.0 is the first MVP of Meloc. It aims to demonstrate that software can be built with declarations through the project's validation scenarios. Its roadmap includes:

- Doctype and safe names.
- Value types: assertion, number, text, list, and none/some (`?`).
- Value rules for counts, numeric ranges, and natural numbers.
- Formula expressions: logic, list constructors, property reads, method calls with named arguments, and mutable reads and calls.
- Native properties: numbers (`.round`, `.as-text`), texts (`.trimmed`, `.as-list`), and lists (`.count`).
- Native methods: numbers (`.divide(by: number)`), texts (`.split(by: text)`), and lists (`.add(item: value)`).
- Data flow: `output` and `inputs`.
- State management: `data` and `actions` with `set()`.
- Calculations: `derived` formulas.
- A console interpreter that validates modules and produces clear, predictable errors.

Not every capability described in this document is implemented yet. In particular, rule fields and part of the mutation semantics are still pending in the 0.0.0 interpreter. Anything the interpreter cannot execute MUST be rejected with an explicit error instead of failing silently.

## Appendix A. Minimal Module

`hello.meloc`:

```meloc
doctype: meloc@0.0.0/module
name: hello

output:
  type: text
  formula: "Hello, Meloc!"
```
