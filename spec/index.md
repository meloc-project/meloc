# The Meloc Specification

- **Specification version**: 0.1.0 (MVP, in development)
- **Last update**: 2 January 2027

Meloc is a specification for building software through a data-oriented, declarative model. It defines a minimal, human-readable schema for creating complete, self-contained, and portable software modules that humans and AI agents can understand, verify, and maintain.

This document is the normative reference for the Meloc language. The key words MUST, MUST NOT, SHOULD, SHOULD NOT, and MAY are to be interpreted as described in [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119).

## 1. Concepts

A **module** is a NestedText document that represents a complete, self-contained piece of software defined by this specification. The tool that reads and executes it is the **interpreter**. The person, entity, or technology that writes it is the **author**.

Meloc modules are:

- Executable
- Self-descriptive
- Minimal
- Able to receive and return data
- Able to declare internal data

Meloc is guided by seven principles: human-first software, data over code, security and reliability, transparency, simplicity, universality and reusability, and controlled evolution. They prioritize clarity, verifiability, and maintainability over expressiveness or raw efficiency.

## 2. Document Format

A Meloc module MUST be a valid [NestedText 3.8](https://nestedtext.org/) document encoded in UTF-8. Its top-level value MUST be a dictionary: every key is a **field**, and every field defines a module property.

The following constraints apply:

- Empty values, including empty lists and dictionaries, and duplicated fields MUST NOT appear.
- Comments start with `#`.
- `doctype` MUST be the first field (see §4.1).
- Field order is otherwise free, although there is a recommended one (§4).

When hosted in a file system, a module MUST use the `.meloc` file extension, and the corresponding MIME type is `application/vnd.meloc`.

Example:

```meloc
doctype: meloc@0.1.0/module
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
- Not be a reserved word (§3.2), except in the options of a select (§4.9).
- Be unique within its scope (§3.3).

Examples: `max-value`, `tic-tac-toe-engine`, `player-name-2`.

### 3.2 Reserved words

The following words are reserved and MUST NOT be used as safe names, except in the options of a select (§4.9):

`accumulated`, `and`, `else`, `if`, `it`, `no`, `none`, `not`, `or`, `outer-it`, `some`, `then`, `yes`

### 3.3 Uniqueness

Every named element MUST be unique within its scope: property names inside a module, properties inside the same structure, options inside the same select, and so on.

## 4. Module Fields

The following table summarizes the fields a module may contain.

| Field          | Value                      | Required |
| -------------- | -------------------------- | -------- |
| `doctype`      | Text                       | Yes      |
| `name`         | Safe name                  | Yes      |
| `display-name` | Text                       | No       |
| `version`      | Semantic version           | No       |
| `inputs`       | List of input properties   | No       |
| `output`       | Output definition          | No       |
| `static`       | List of static properties  | No       |
| `derived`      | List of derived properties | No       |
| `selects`      | List of selects            | No       |
| `structures`   | List of structures         | No       |
| `intention`    | Text                       | No       |
| `tests`        | List of tests              | No       |

The order of the fields never affects the result, but a module SHOULD be written from what it does to how it does it, so that a person can read it from top to bottom:

- `output` SHOULD be the first field after those that describe the module, such as `name` or `intention`.
- Each of the other fields SHOULD go after those that use it. What is used last goes last: if `output` uses one static property, and a derived property uses another one, `static` goes after `derived`. Selects and structures are used by the properties that have their types.
- `tests` SHOULD be the last field.

The properties of a field SHOULD follow the same order: each one after those that use it, and the rest in the order in which they are mentioned. The interpreter MUST NOT reject a module because of its order, except for `doctype` (§4.1).

### 4.1 `doctype`

Declares that the document is a Meloc module and indicates which version of this specification it follows. It is mandatory and MUST be the first field.

Its value MUST be a text with the format `meloc@{semver}/module`, where `{semver}` is a complete semantic version with all three numbers (`major.minor.patch`). See §10.

The interpreter MUST declare which specification versions it supports, one or more, and MUST reject modules using a version that is not compatible with any of them (§10.1) with an explicit error.

Example:

```meloc
doctype: meloc@0.1.0/module
```

### 4.2 `name`

Declares the unique name that identifies the module. It is mandatory and its value MUST be a safe name (§3.1).

When the module is hosted in a file system, the file name without the extension MUST match the value of this field: for example, `mood-tracker.meloc` for `name: mood-tracker`.

Example:

```meloc
doctype: meloc@0.1.0/module
name: mood-tracker
```

### 4.3 `display-name`

Declares the natural name of an element, as opposed to its safe name, to show it to people: a safe name cannot have spaces, uppercase letters, or letters such as `ñ`. It is optional and its value MUST be a text. It MAY be present in the module and in every input, static property, derived property, and property of a structure. The options of a select have their own field, `display-names` (§4.9).

A display name never affects the result. Formulas MUST NOT read those of properties and options, so correcting one cannot change what the module calculates.

Example:

```meloc
inputs:
  -
    name: birth-year
    display-name: Año de nacimiento
    type: number
```

### 4.4 `version`

Declares the version of the module itself, independent from the specification version declared in `doctype`. It is optional and MUST be a complete semantic version. See §10.

### 4.5 `inputs`

Declares the data the module receives when executed. It is optional and MUST be a list of input properties. Each input property is a dictionary with:

- `name` (MUST): a safe name, unique within the module and among the other inputs.
- `display-name` (MAY): its natural name. See §4.3.
- `type` (MUST): a type expression (§5).
- `rules` (MAY): the rules its value must meet. See §5.1.

Input properties are read-only and have no `access` field. The interpreter provides their values when the module is executed. A non-optional input MUST receive a value, and no input can be provided more than once. An optional input may be omitted, in which case its value is `none`: omitting it and providing `none` are equivalent.

The values provided from outside are written as in a formula: `5`, `"Ada"` with its quotes, `yes`, `none`, `symbol.cross`, `list(1, 2)`, or `person(name: "Ada", age: 36)`. They MUST be values: names of properties, operations, functions, and interpolations are not valid, so that nobody can read a private property (§7) through an input. The constructors of lists and structures are valid when everything inside them is. An interface for people, such as a form, MAY ask for the values in another way and convert them.

Example:

```meloc
inputs:
  -
    name: person
    type: text?
```

There is no field for default values: a formula decides what to use when the value is `none`. When several formulas need the result, it should be declared once as a derived property (§4.8):

```meloc
derived:
  -
    name: greeted
    type: text
    formula: if person = some then person else "world"
```

### 4.6 `output`

Declares the value the module returns after execution. It is optional and MUST be a dictionary with:

- `type` (MUST): a type expression.
- `rules` (MAY): the rules its value must meet. See §5.1.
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
- `display-name` (MAY): its natural name. See §4.3.
- `type` (MUST): a type expression.
- `rules` (MAY): the rules its value must meet. See §5.1.
- `access` (MAY): `open`, to make it visible from outside. See §7.
- `value` (MUST): a formula expression.

Example:

```meloc
static:
  -
    name: fruits
    type: list(text)
    value: list("Peach 🍑", "Apple 🍏", "Banana 🍌")
```

### 4.8 `derived`

Declares properties calculated from other properties. It is optional and MUST be a list of derived properties. Each derived property is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties.
- `display-name` (MAY): its natural name. See §4.3.
- `type` (MUST): a type expression.
- `rules` (MAY): the rules its value must meet. See §5.1.
- `access` (MAY): `open`, to make it visible from outside. See §7.
- `formula`: a formula expression.
- `result-by-option`: a table with one result for each option of a select. See below.

A derived property MUST have either `formula` or `result-by-option`, but not both.

Derived properties are read-only; `access` only controls whether they are visible from outside.

Example:

```meloc
derived:
  -
    name: fruit-count
    type: number
    formula: fruits.count
```

#### One result for each option

`result-by-option` declares the value of the property for each option of a select (§4.9). It is a dictionary with:

- `property` (MUST): the name of an input, a static property, or another derived property whose type is a select, optional or not. It is a name, not a formula: `order.kind` is not valid, and it can be declared as a derived property first.
- `results` (MUST): a dictionary with a formula expression for each option, by its name.

`results` MUST have every option of the select exactly once, in any order, and no others. When that property is optional, `results` MUST also have a result for `none`; otherwise, it MUST NOT have it. Given `kind` of type `customer?`, where `customer` has the options `regular` and `member`:

```meloc
derived:
  -
    name: discount
    type: number
    result-by-option:
      property: kind
      results:
        none: 0
        regular: 0
        member: 0.05
```

The type of every result is checked against `type`, but only the result of the current option is calculated.

Adding an option to a select makes these tables invalid until its result is decided. An `if` with the same purpose would silently apply its `else` to the new option, so `result-by-option` SHOULD be used when the value depends on which option it is.

### 4.9 `selects`

Declares named enumerations. It is optional and MUST be a list of selects. Each select is a dictionary with:

- `name` (MUST): a safe name, unique among the module properties, structures, and selects. It MUST NOT be `assertion`, `number`, `text`, `list`, or `repeated-list`.
- `options` (MUST): a non-empty list of unique safe names. They can be reserved words, because an option is always written after the name of its select: `country.no` is an option, and `no` is still an assertion. The only exception is `none`, which MUST NOT be an option, because in `result-by-option` it is the result for an empty value (§4.8).
- `display-names` (MAY): a dictionary with the natural name of each option (§4.3), which MUST be a text. It MUST have every option of the select exactly once, in any order, and no others.

A select name MAY be used as a type expression (§5), and a value of that type MUST be one of its options. An option is read with the dot separator after the name of its select: `symbol.cross`. The name of the select alone is not a value.

Two options are equal when they are the same option. An option MUST NOT be compared with a text or with an option of another select (§6.5): `symbol.cross = "cross"` is not valid.

Options provide one native property:

- `as-text → text`: the name of the option: `symbol.cross.as-text` returns `"cross"`.

Example:

```meloc
selects:
  -
    name: symbol
    options:
      - cross
      - circle
    display-names:
      cross: Cross ❌
      circle: Circle ⭕
```

### 4.10 `structures`

Declares named groups of typed properties. It is optional and MUST be a list of structures. Each structure is a dictionary with:

- `name` (MUST): a safe name, unique among the module's structures and selects. It MUST NOT be `assertion`, `number`, `text`, `list`, or `repeated-list`.
- `properties` (MUST): a non-empty list of properties. Each one is a dictionary with:
  - `name` (MUST): a safe name, unique within the structure.
  - `display-name` (MAY): its natural name. See §4.3.
  - `type` (MUST): a type expression (§5).
  - `rules` (MAY): the rules its value must meet. See §5.1.

A structure name MAY be used as a type expression (§5). A value of that type is built by calling the structure name as a constructor, with the name of each property and in any order: `person(name: "Ada", age: 36)`. Positional syntax MUST NOT be used: `person("Ada", 36)` is not valid, because reordering the properties in the declaration would silently swap their values. An optional property may be omitted, in which case its value is `none`: if `phone` is a `text?`, `contact(name: "Ada")` and `contact(name: "Ada", phone: none)` are equivalent. Its properties are read with the dot separator: `author.name`.

A structure MUST NOT require another value of itself, either directly or through others, because no value of it could ever be built: a property of the structure `person` cannot have the type `person` or `list(person)`, but it can have `person?`, `list(person)?`, or `list(person?)`.

Equality compares structures by value, never by reference: two values of the same structure are equal when all their properties are equal, so `person(name: "Ada", age: 36) = person(age: 36, name: "Ada")` resolves to `yes`.

Structures have no native properties or functions, so a property can have the name of a native one of another type, such as `count`. To operate on several values of the same kind, they should be declared as a list: given `expenses` of type `list(expense)`, `expenses.transform(it.amount).sum` adds the `amount` of each `expense`.

Example:

```meloc
static:
  -
    name: author
    type: person
    value: person(name: "Ada", age: 36)

structures:
  -
    name: person
    properties:
      -
        name: name
        type: text
      -
        name: age
        type: number
```

### 4.11 `intention`

Declares what an element is for, in the words of its author, so that a person can compare it with what the element does. It is optional and its value MUST be a text. It MAY be present in the module, `output`, and every input, static property, derived property, select, structure, property of a structure, and test.

An intention never affects the result. The interpreter cannot check that a formula does what its intention says: tests do that (§4.12).

When an element follows something written elsewhere, such as a law, a contract, or a price list, its intention SHOULD say where, so that a person can compare both: `Orders over 100 € get a 10% discount (price list of 2027, page 3).`

Example:

```meloc
derived:
  -
    name: discount
    intention: Orders over 100 € get a 10% discount.
    type: number
    formula: if total > 100 then total.multiply(0.1) else 0
```

### 4.12 `tests`

Declares the behavior that the module MUST have, as cases with their expected results. It is optional and MUST be a list of tests. Each test is a dictionary with:

- `intention` (MAY): what the test checks. See §4.11.
- `inputs` (MAY): a dictionary with the name and the value of each input, which follow the same rules as in an execution (§4.5), except that they can be formulas (see below). It is only needed when an input has to be provided.
- `expected-derived` (MAY): a dictionary with the name and the expected value of some derived properties, including private ones.
- `expected-output` (MAY): the expected value of the output.

A test MUST have `expected-output`, `expected-derived`, or both. Its values are formulas of the type of their property, and can only use static properties. A test passes when every calculated value equals the expected one (§6.5).

The interpreter MUST run all the tests during validation, by executing the module with the inputs of each one. **A module that does not pass one of its tests is invalid**, so it cannot be executed.

Example:

```meloc
tests:
  -
    intention: An order of exactly 100 € gets no discount.
    inputs:
      total: 100
    expected-output: 100
  -
    intention: An order of 200 € gets a discount of 20 €.
    inputs:
      total: 200
    expected-derived:
      discount: 20
    expected-output: 180
```

Tests only protect the cases that they describe. Authors SHOULD include the limits of each rule, such as the exact amount from which a discount applies.

#### Untested cases

A module that passes its tests may still have cases that no test describes. The interpreter MUST be able to list them when it is asked to, so that anyone can know how far the tests of a module go. In the formulas of `derived` and `output`, these are the untested cases:

- **Conditions:** the condition of an `if` that is never `yes`, or never `no`.
- **Limits:** a comparison with `>`, `>=`, `<`, or `<=` that is never calculated with both sides equal.
- **Options:** an option of `result-by-option` that is never used, including `none` when it is possible.
- **Calculations:** a condition or a comparison that is never calculated, such as the right side of an `and` whose left side is always `no`.
- **Results:** a formula whose result is not checked by any test.
- **Answers:** a property or an output of type `assertion` whose result is never `yes`, or never `no`. With the type `assertion?`, also when it is never `none`.

A formula only counts as tested when a test checks its result, either directly or through other properties that use it. Inside an `it` expression, it is enough that one of the items meets the case.

The cases inside a branch or an option that is never used MUST NOT be listed, because they are only a consequence. Each case MUST include its place, as in errors (§9.1), and the condition, comparison, option, or answer that it refers to.

Untested cases are not errors: the module is valid, and its execution MUST NOT depend on them. Some of them may be impossible, such as a limit that the rules of an input do not allow. Having none does not prove that a module is correct, only that its tests describe all these cases.

In the example above, without its first test, the formula `if total > 100 then total.multiply(0.1) else 0` would have two untested cases: a `total` that is not greater than 100, and a `total` of exactly 100.

## 5. Types

Properties and outputs declare their type with a **type expression**. Types constrain the values a property may hold at any moment.

### 5.1 Type expressions

A type expression is one of:

- A base type: `assertion`, `number`, or `text`.
- A list type: `list(T)`, where `T` is a type expression.
- The name of a select (§4.9).
- The name of a structure (§4.10).
- Any of the above followed by `?`, which marks it as optional (§5.6).

When lists are nested, the deepest level MUST be a base type, a select, or a structure. Examples: `number`, `list(list(text))`, `number?`, `list(list(assertion?)?)?`.

All values match `some`, the opposite of `none` (absence of value). A property MUST hold a `some` value unless its type is optional.

**Rules** constrain the value of a property or an output beyond its type. They are declared in the field `rules`, a non-empty dictionary, and the available rules depend on the type:

```meloc
inputs:
  -
    name: position
    type: number
    rules:
      is-integer: yes
      min-value: 1
      max-value: 9
```

- The value of a rule MUST be a literal, such as `yes` or `9`, or the name of a static property, such as `max-value: max-discount`. Other formulas are not valid. A limit that appears in several rules SHOULD be a static property, so that it is changed in a single place.
- The static property MUST hold a value that would be valid as a literal: a `number` for `max-value`, for example, but not `none`. As static properties are calculated during validation, an incorrect rule makes the module invalid before the inputs are read.
- Rules do not apply to `none`: an optional value only has to meet them when it is `some`.
- The rules of a list apply to the list itself, not to its items.
- Rules that cannot be met together, such as a `min-value` greater than `max-value`, make the module invalid.
- A value that does not meet a rule is an error.

### 5.2 Assertions

The type is written `assertion`. It admits only two values: `yes` and `no`. Equality is allowed. It has no rules.

Native properties:

- `as-text → text`: converts the value into text (`no` → `"no"`).

**Names.** The name of an assertion SHOULD read as a question that is answered with yes or no, and start with a word such as `is`, `has`, or `can`: `is-member`, `has-fever`, `can-edit`. Otherwise, a formula does not show what the property holds: `fever` could also be a temperature.

### 5.3 Numbers

The type is written `number`. It admits any rational number: `5`, `-3`, `8.75`. Numbers MUST NOT be written with zeros at the beginning: `007` is not valid, but `0.5` is.

Numbers are exact rationals: arithmetic never rounds implicitly, and `1.divide(3)` keeps one third as its exact value. Fractions are not literals; decimals that repeat endlessly are written between parentheses, right after the point or after the decimals that do not repeat:

| Division | Written as | Meaning |
| --- | --- | --- |
| `1.divide(3)` | `0.(3)` | 0.3333... |
| `1.divide(6)` | `0.1(6)` | 0.1666... |
| `16.divide(99)` | `0.(16)` | 0.1616... |

The parentheses belong to the number, so they MUST contain only digits, at least one, and nothing else can go between them and the digits before. `0.16...` is not valid, because it does not say which decimals repeat.

The same value can be read in several forms: `0.(33)` equals `0.(3)`, `0.(9)` equals `1`, and `0.0(9)` equals `0.1`. An interpreter MUST always write the shortest one, so that each number is written in a single way.

Equality is performed in the most natural sense: `5.00 = 5` resolves to `yes`.

Rules:

- `is-integer`: `yes` if the number cannot have decimals. In that case, `max-value` and `min-value` MUST be whole numbers.
- `max-value`: the maximum allowed value.
- `min-value`: the minimum allowed value.

Native properties and functions:

- `absolute → number`: the absolute value.
- `add(number: number) → number`: arithmetic addition.
- `as-text → text`: the canonical Meloc number form as text.
- `clamp(min: number, max: number) → number`: limits the value to an inclusive range; `min` cannot be greater than `max`.
- `divide(by: number) → number`: exact division; division by zero is an error.
- `is-even → assertion`: whether the number is even. A number with decimals is neither even nor odd.
- `is-odd → assertion`: whether the number is odd.
- `modulo(by: number) → number`: remainder of the division, with the sign of the divisor: `(-7).modulo(3)` returns `2`. A zero divisor is an error.
- `multiply(number: number) → number`: arithmetic multiplication.
- `power(of: number) → number`: integer exponentiation; the exponent must be whole. A negative one divides: `2.power(-2)` returns `0.25`, and it is an error when the base is zero. `0.power(0)` returns `1`.
- `root(degree: number) → number`: nth root; the degree must be a positive whole number. A root that is not exact MUST be rounded right after it (see below). The even root of a negative number does not exist, so it is always an error.
- `round → number`: rounds to the nearest integer. Ties move away from zero: `2.5` returns `3` and `-2.5` returns `-3`.
- `round-as-text(decimal-places: number, decimal-separator: text?, thousands-separator: text?) → text`: rounds like `round-to` and writes the result with exactly that number of decimals (see below).
- `round-down → number`: rounds down.
- `round-to(decimal-places: number) → number`: rounds to the given number of decimal places, which must be whole. A negative number of places rounds to tens, hundreds, and so on: `1234.round-to(-2)` returns `1200`. Ties are resolved as in `round`.
- `round-up → number`: rounds up.
- `subtract(number: number) → number`: arithmetic subtraction.

**Roots that are not exact.** The square root of 2 has endless decimals, so it cannot be kept as an exact value: `2.root(2)` is an error. It is valid when `round`, `round-to`, `round-as-text`, `round-up`, or `round-down` is called right after it, because the interpreter MUST calculate both as a single operation and round only once:

- `2.root(2).round-to(4)` returns `1.4142`.
- `2.root(2).add(1).round-to(4)` is not valid, because the root is used before it is rounded. The same happens when the root is rounded in another property.

When the calculation continues, the root SHOULD be rounded first with more decimals than needed, and the result at the end: `2.root(2).round-to(4).multiply(100).round-to(2)` returns `141.42`, while `2.root(2).round-to(2).multiply(100)` returns `141`. The larger the numbers it is multiplied by, the more decimals the root needs.

**Numbers for people.** A number has no trailing zeros, because `3.50` and `3.5` are the same one, so `"{price} €"` may show `3.5 €`. `round-as-text` writes it with a fixed number of decimals:

| Formula | Result |
| --- | --- |
| `3.5.round-as-text(2)` | `3.50` |
| `1234.5.round-as-text(2, ",")` | `1234,50` |
| `1234.5.round-as-text(2, ",", ".")` | `1.234,50` |
| `1234.5.round-as-text(0)` | `1235` |

- `decimal-separator` is a point when it is omitted, as in every number that Meloc writes.
- `thousands-separator` divides the whole part in groups of three digits. When it is omitted, there are no groups.
- Each separator MUST be a single character other than a letter, a digit, or `-`, and both MUST be different, even when the result would not use them. Otherwise, the text could be read as another number.
- Separators never depend on the language or the country of the computer, so that a module always returns the same result.
- A negative number that is rounded to zero has no sign: `(-0.004).round-as-text(2)` returns `0.00`.

The result is a text, so it SHOULD be the last step: calculations use the number.

### 5.4 Texts

The type is written `text`. It admits any UTF-8 sequence: `Hello, Meloc! 🍑`.

Equality is literal: `"hello" = " hello "` resolves to `no`.

**Unified characters.** Unicode can encode some characters in several ways: `é` can be a single code point (U+00E9), or an `e` followed by an accent (U+0065 and U+0301). Both look the same, so an interpreter MUST write every text in a single form, [NFC](https://www.unicode.org/reports/tr15/), before using it. This includes the texts of the module, the inputs, and the results of formulas, since joining two texts can put a letter next to its accent. Therefore, `"José" = "José"` always resolves to `yes`, no matter how each text was written.

Different characters are not unified, even if they look alike: the Latin `A` and the Cyrillic `А`, or a normal space and a no-break one.

A **character** is what a person sees as one, even when it is encoded as several code points: `"👨‍👩‍👧".count` returns `1`. Formally, it is an extended grapheme cluster, as defined in [UAX #29](https://www.unicode.org/reports/tr29/).

Characters are never divided: `contains`, `starts-with`, `ends-with`, `replace`, and `split` only find whole ones, so `"👨‍👩‍👧".contains("👨")` returns `no`. The only exception is the line break of Windows, `\r\n`, where `\n` is also found, because `\r` cannot be written in a formula.

The empty text is another way to write `none`: `""`, and any expression that would produce an empty text, MUST resolve to `none`. Therefore, `"" = none` resolves to `yes`, and only `text?` admits an empty text.

Rules:

- `count`: the fixed length in characters. It is not compatible with `min-count` or `max-count`.
- `max-count`: the maximum length in characters.
- `min-count`: the minimum length in characters.

Their values MUST be whole numbers greater than or equal to 1.

Native properties and functions:

- `add(text: text) → text`: concatenates a text at the end.
- `as-assertion → assertion?`: reads a `yes`/`no` text as an assertion, or returns `none` for any other text (see below).
- `as-list → list(text)`: the list of one-character texts.
- `as-number → number?`: reads a text written like a number in a formula, with an optional `-` sign, such as `"-8.75"`. It returns `none` for any other text, including `"5."`, `"+5"`, and any text with whitespace (see below). Unlike in a formula, zeros at the beginning are valid, because they are common in dates and times: `"05"` returns `5`.
- `as-text → text`: the text itself.
- `capitalized → text`: uppercases the first letter and leaves the rest unchanged.
- `comes-before(text: text) → assertion`: whether the text goes before the given one in alphabetical order (see below). Two equal texts return `no`.
- `contains(text: text) → assertion`: whether the text contains the exact given text.
- `count → number`: the number of characters.
- `ends-with(text: text) → assertion`: whether the text ends with the exact given text.
- `first(count: number) → text`: the first characters, or the whole text when it has fewer: `"Meloc".first(3)` returns `Mel`. `count` MUST be a whole number greater than or equal to 1.
- `last(count: number) → text`: the last characters, in the same order, or the whole text when it has fewer: `"Meloc".last(3)` returns `loc`. `count` has the same restriction as in `first`.
- `lowercase → text`: the text in lowercase.
- `replace(occurrence: text, replacement: text?, count: number?) → text?`: replaces all occurrences, or at most `count`; `count: 1` replaces only the first. `count` MUST be a whole number greater than or equal to 1. An empty `replacement` removes the occurrences.
- `spaces-collapsed → text`: collapses every run of whitespace into a single space.
- `split(by: text) → list(text?)`: splits the text into a list of texts. A part may be empty.
- `starts-with(text: text) → assertion`: whether the text starts with the exact given text.
- `trimmed → text?`: removes leading and trailing whitespace. A text that only has whitespace returns `none`.
- `uppercase → text`: the text in uppercase.

**Texts that may not be valid.** `as-number` and `as-assertion` return `none` when the text cannot be converted, so the result MUST be checked before using it. Given `code` of type `text`, `code.as-number.multiply(2)` is not valid, even when `code` holds `"12"`: `as-number` returns a `number?`, and `none` has no `multiply`. The error MUST say that the `none` comes from the conversion. The result can be declared as a derived property and checked there:

```meloc
derived:
  -
    name: message
    type: text
    formula: if quantity = some then "Twice is {quantity.multiply(2)}" else "Write a number"
  -
    name: quantity
    type: number?
    formula: code.as-number
```

In a list, the texts that are not valid can be removed after converting them: `codes.transform(it.as-number).filter(it = some)`. When a value must always be a number, its input SHOULD be declared as a `number`, so that the interpreter rejects anything else.

**Alphabetical order.** `comes-before`, `sort-ascending`, and `sort-descending` (§5.5) follow a single order, the same for every language, so that a module always returns the same result. The first difference between two texts decides, and a text goes before the longer ones that start with it:

- **Groups:** whitespace goes first, then signs, numbers, and letters.
- **Vowels:** in the Latin alphabet, `a`, `e`, `i`, `o`, `u`, and `y` with any diacritic (U+0300 to U+036F) equal the vowel: `á`, `à`, `â`, `ä`, `å`, and `ą` equal `a`, so `"Ángel".comes-before("bea")` returns `yes`. Their diacritics only break ties, and the vowel without them goes first.
- **Consonants:** a Latin consonant with diacritics is another letter, right after the consonant without them: `n`, `ñ`, `o`. This includes `đ`, `ħ`, `ł`, and `ŧ`.
- **Uppercase:** it equals lowercase, and `ß` equals `ss`.
- **The rest:** the other characters follow the order of their code points, after converting them to lowercase. Therefore, `æ`, `ø`, and the letters of other alphabets go after `z`, and their diacritics only break ties.

Only when two texts are equal by these rules, the one without diacritics at the first difference goes first and, after that, the one in lowercase: `maria`, `Maria`, `María`. The different diacritics of a letter follow the order of their code points: `à`, `á`, `â`, `ä`, `å`, `ą`.

This order cannot be the one of every language: in French, `François` goes before `Franco`, but here `ç` goes after `c`. Digits are compared one by one, so `"10"` goes before `"9"`; numbers written as texts SHOULD be converted with `as-number` to sort them.

### 5.5 Lists

The type is written `list(T)`, where `T` is the item type. All items MUST have the same type. Lists are built with two constructors:

- `list(...)`: a list with the given items, such as `list(yes, no)` or `list(5, -3, 8.75)`.
- `repeated-list(value: T, count: number) → list(T)`: a list with the same value repeated, such as `repeated-list(none, 9)`. `count` MUST be a whole number greater than or equal to 1.

The empty list is another way to write `none`: `list()`, and any expression that would produce an empty list, MUST resolve to `none`. Therefore, `list() = none` resolves to `yes`, a `list(T)` always has at least one item, and only `list(T)?` admits an empty list. To check whether a list has items, compare it with `some`.

Equality compares lists by value, never by reference: two lists are equal when they have the same number of items and each item equals the one at the same position, so `list(1, 2) = list(1, 2)` resolves to `yes`.

Indices are whole numbers and 1-based: the first position is always `1`. `get` and `set` require an existing position.

Rules:

- `count`: the fixed length in items. It is not compatible with `min-count` or `max-count`.
- `max-count`: the maximum length in items.
- `min-count`: the minimum length in items.

Their values MUST be whole numbers greater than or equal to 1.

Native properties and functions:

- `accumulate(start: U, step: it expression) → U`: the result of updating a value once per item, in order (§6.4).
- `add(item: T) → list(T)`: a copy with the item appended; the item must match the item type.
- `as-text → text`: joins the items without a separator, converting non-text items. The items cannot be optional or contain structures, which have no `as-text`.
- `at-least-one(it expression) → assertion`: whether one or more items satisfy an assertion: `items.at-least-one(it.price > 100)`. To look for an exact item, `contains` is shorter.
- `contains(item: T) → assertion`: whether any item equals the given one.
- `count → number`: the number of items.
- `count-filtered(it expression) → number`: the number of items that match the assertion, or `0` when none does.
- `every(it expression) → assertion`: whether every item satisfies an assertion.
- `filter(it expression) → list(T)?`: only the items that match the assertion, or `none` when none does. `filter(it = some)` also makes the item type non-optional (§6.8).
- `first(count: number) → list(T)`: a copy with the first items, or with all of them when there are fewer: `list(9, 7, 8).first(2)` returns `list(9, 7)`. `count` MUST be a whole number greater than or equal to 1. To get a single item, use `get(1)`.
- `get(index: number) → T`: the value at the given position.
- `highest → number`: the highest item. It has the same restriction as `sum`.
- `join(list: list(T)) → list(T)`: concatenates two lists.
- `join-as-text(separator: text) → text`: joins the items using the separator, converting non-text items. It has the same restrictions as `as-text`.
- `last(count: number) → list(T)`: a copy with the last items, in the same order, or with all of them when there are fewer: `list(9, 7, 8).last(2)` returns `list(7, 8)`. `count` has the same restriction as in `first`.
- `lowest → number`: the lowest item. It has the same restriction as `sum`.
- `replace(occurrence: T, replacement: T, count: number?) → list(T)`: a copy replacing all matches, or at most `count`; `count: 1` replaces only the first match. `count` MUST be a whole number greater than or equal to 1.
- `reverse → list(T)`: a copy with the items in reverse order.
- `set(index: number, value: T) → list(T)`: a copy with the value at the given position replaced.
- `sort-ascending(it expression) → list(T)`: a copy sorted by the number or the text that the it expression gives to each item: numbers go from lowest to highest, as in `items.sort-ascending(it.price)`, and texts in alphabetical order (§5.4), as in `items.sort-ascending(it.name)`. Items with the same number or text keep their order.
- `sort-descending(it expression) → list(T)`: like `sort-ascending`, but in the opposite direction. Items with the same number or text also keep their order, so it does not equal `sort-ascending` followed by `reverse`.
- `sum → number`: the sum of all items. The item type MUST be `number`: a `list(number?)` is not valid.
- `transform(it expression) → list(U)`: a list produced by transforming each item; `U` is the type of the it expression.

**All the items but one.** `names.first(names.count.subtract(1))` returns every name but the last one. With a single name, `count` is 0 and the execution fails, so that case needs an `if` in the same formula:

```meloc
derived:
  -
    name: signature
    type: text
    formula:
      > if names.count = 1 then names.get(1)
      > else names.first(names.count.subtract(1)).join-as-text(", ")
      >   .add(" and ").add(names.get(names.count))
```

With `list("Ana", "Leo", "Eva")`, it returns `Ana, Leo and Eva`.

### 5.6 None, some, and optional types

`none` represents the absence of a value and `some` its presence: `0 = none` resolves to `no`, and `no = some` resolves to `yes`.

`none` is only a valid value when the property type is optional (`?`). `some` is not a concrete value: it is mainly useful for comparisons such as `friends = some`; expressions such as `friends.set(1, some)` are not valid.

The optional modifier may be used at any level of a type expression: `number?`, `list(list(assertion?)?)?`.

`none` and `some` have no attributes or functions: using any of them is an error.

#### Answers without a value

A property SHOULD NOT return a false value, such as a price of `0` or `-1`, to say that there is no answer. Depending on the question, it SHOULD return:

- `no`, when the answer is negative: whether a customer has a discount.
- `none`, when there is no value and the reason is evident: the winner of a game that has not ended.
- A structure with the value and the problem, both optional, when whoever asks needs to know the reason. The problem SHOULD be a select (§4.9), so that the possible reasons are known.

For example, a parcel that is too heavy has no price:

```meloc
output:
  type: quote
  formula:
    > if weight <= 0 then quote(problem: rejection.no-weight)
    > else if weight > 30 then quote(problem: rejection.too-heavy)
    > else if weight > 10 then quote(price: 12)
    > else quote(price: 5)

inputs:
  -
    name: weight
    type: number

structures:
  -
    name: quote
    properties:
      -
        name: price
        type: number?
      -
        name: problem
        type: rejection?

selects:
  -
    name: rejection
    options:
      - no-weight
      - too-heavy
```

With a `weight` of 31, it returns `quote(price: none, problem: rejection.too-heavy)`. Nothing prevents a formula from returning both a price and a problem, or neither of them, so each case SHOULD have a test (§4.12).

## 6. Formulas

A **formula** is an expression used in fields such as `formula` and `value`. It may:

- Use values of any type, including `none` and `some`.
- Reference other properties in scope.
- Call attributes and functions depending on the type.
- Perform equality and logic operations.
- Use logic statements.

A formula MUST NOT return a value that does not fulfill the property's type and rules.

### 6.1 Text literals

In NestedText, quotes are part of the scalar. Therefore `formula: "my-value.some-attribute"` is a text, while `formula: my-value.some-attribute` is a property read. The former `expr` keyword is not part of the language.

Text literals admit these escape sequences:

- `\n`: a new line.
- `\"`: a double quote.
- `\\`: a backslash.
- `\{` and `\}`: literal braces.

Any other sequence that starts with a backslash, such as `\t`, is not valid.

**Several lines.** A text literal MAY continue on the following lines of its formula. Given `name` of type `text`:

```meloc
formula:
  > "Dear {name},
  >
  > Your order is ready:
  >   - 1 lamp"
```

Each line break is part of the text, exactly as `\n`, no matter how the file encodes it. The spaces at the beginning and at the end of each line are also part of the text, except the one that NestedText requires after `>`. Therefore, when `name` is `"Ada"`, the example equals `"Dear Ada,\n\nYour order is ready:\n  - 1 lamp"`. Line breaks inside an interpolation belong to its formula, not to the text.

**Interpolation** inserts the result of a formula into a text literal by writing it between braces. `{x}` is equivalent to `x.as-text`, so it is only valid where `x.as-text` is. Lists are the only exception, because they cannot be inserted directly:

- `"You are {age} years old."`, where `age` is a `number`: valid.
- `"Numbers: {numbers}"`, where `numbers` is a `list(number)`: not valid, because its items would have no separator, and `list(4, 8)` would look like `48`. Both `"Numbers: {numbers.join-as-text(\", \")}"` and `"Numbers: {numbers.as-text}"` are valid, because the author decides how to join them.
- `"Hello, {name}!"`, where `name` is a `text?`: not valid, because `none` has no attributes. `if name = some then "Hello, {name}!" else "Hello!"` is valid (§6.8).
- `"Hello, {title.trimmed}!"`, where `title` is a `text`: not valid, because `trimmed` returns a `text?`. The result can be declared as a derived property and checked there (§6.8).
- `"By {author}"`, where `author` is a structure: not valid, because structures have no `as-text`. `"By {author.name}"` is valid.

Quotes inside an interpolation MUST be escaped: `"{name.add(\"!\")}"`. An interpolation MUST NOT be empty or contain another interpolation, and braces that do not belong to an interpolation MUST be escaped.

### 6.2 Property reads

A bare safe name references a property in scope. Property names are resolved before applying attributes or functions.

### 6.3 Attributes and functions

Attributes and functions are accessed with the dot separator (`.`): `some-list.count`.

Functions receive inputs between parentheses, separated by commas. There MUST NOT be a comma after the last one, and the same applies to constructors: `list(1, 2,)` is not valid. Attributes have no inputs and MUST NOT be followed by parentheses: `1.round()` is not valid. Inputs may be passed positionally or by name, except in the constructors of structures, which only accept names (§4.10):

- Positional: `fruits.set(1, "Peach")`
- Named: `fruits.set(index: 1, value: "Peach")`

Positional and named syntax MUST NOT be mixed in the same call. In named syntax, every input MUST be written as `name: value`, including assertions: `is-active: yes`. The former hyphen syntax (`-name value`) and tag syntax (`-name`) are not part of the language.

Native attributes and functions are declared with a **signature**: `name(input: type) → type`. The type after the arrow is the type of the result. In list signatures, `T` is the item type.

An input accepts `none` only when its type is optional: `"a".add("")` is not valid. A native function declares an optional input only when the absence of a value has a meaning of its own that cannot be expressed otherwise, such as `replacement` in `replace`. The only exception is `decimal-separator` in `round-as-text`, which is a point when it is omitted (§5.3). An optional input may be omitted.

Attributes and functions never modify the original value; they always return a new one: `my-number.round` returns the rounded value and leaves `my-number` unchanged.

### 6.4 `it` expressions

Some list functions receive an **it expression** instead of an input. The function iterates over the items, and `it` represents the current item: `list("peach", "raspberry").filter(it.starts-with("p"))` returns `list("peach")`.

Nesting is possible, but each function call introduces its own `it`. Nested expressions shadow the outer one, so an inner `it` never references the `it` of an enclosing call. The reserved word `outer-it` represents it instead. An input that is not an it expression does not introduce another `it`: in `items.filter(codes.contains(it.code))`, `it` is an item of `items`.

**Nested lists.** Inside an it expression that is itself inside another one, `outer-it` represents the current item of the outer list. Given `cart` and `prices`, two lists of structures with a `code`, this formula returns how many prices each item of `cart` has:

```meloc
formula: cart.transform(prices.count-filtered(it.code = outer-it.code))
```

- `outer-it` only reaches the it expression right outside the current one. `outer-it.outer-it` is not valid.
- `outer-it` is not available in an it expression that is not inside another one.
- An item without a match SHOULD NOT go unnoticed. A derived property that counts them with `cart.count-filtered(prices.count-filtered(it.code = outer-it.code) = 0)` and has the rule `max-value: 0` turns them into an error.

**Accumulation.** `accumulate` goes through the list in order and updates a value once per item. It receives two inputs:

- `start`: the initial value. Its type is also the type of the result.
- `step`: an it expression that returns the next value. Besides `it`, it can use `accumulated`, which holds `start` for the first item and the result of the previous step for the others.

`list(0.9, 0.8).accumulate(100, accumulated.multiply(it))` applies two discounts to `100` and returns `72`. As in other functions, inputs may be named:

```meloc
formula:
  > payments.accumulate(
  >   start: debt,
  >   step: list(accumulated.subtract(it), 0).highest
  > )
```

- Every step MUST return a value of the type of `start`.
- `start` MUST say which type it holds. `none` and `repeated-list(none, 9)` do not, so they are not valid: a property that declares the type, such as a static property of type `text?` with the value `none`, can be used instead.
- To update several values at once, `start` can be a structure.
- `accumulated` is not available outside `step`. It is visible in the it expressions nested inside it, except in the `step` of another `accumulate`, which introduces its own.

### 6.5 Operations

- **Logic**: `and`, `or`, `not`. They only work with assertions.
- **Equality**: `=`, `!=`. Both sides MUST have the same type, whether optional or not, and any value can be compared with `none` and `some`.
- **Comparison**: `>`, `>=`, `<=`, `<`. They only work with numbers. For texts, `comes-before` says which one goes first in alphabetical order (§5.4).

An equality between different types could never resolve to `yes`, so it is an error instead of a silent `no`: `1 = "1"` is not valid. A `T` can be compared with a `T?`, also inside lists: `list(1, none) = list(1, 2)` resolves to `no`.

Operations are resolved in this order, which parentheses can change:

1. `>`, `>=`, `<=`, `<`
2. `=`, `!=`
3. `not`
4. `and`, `or`, which cannot be mixed without parentheses

`not` denies the whole equality or comparison that follows it: `not 1 = 2` equals `not (1 = 2)` and resolves to `yes`. To deny only the first value, parentheses are needed: `(not a) = b`. They are also mandatory when `not` is on the right side: `a = not b` is not valid, and it MUST be written as `a = (not b)`.

A property MUST NOT be compared with itself, because the result would always be the same: `it.code = it.code` is not valid. This also applies to `it`, `outer-it`, and `accumulated`, and to every comparison operator.

Equalities MUST NOT be chained without parentheses, because it is not clear what is being compared: `a = b = c` is not valid. It can be written as `a = b and b = c` to check that all the values are equal, or as `(a = b) = c` when `c` is an assertion.

`and` and `or` MUST NOT be mixed in the same operation without parentheses, because people read them in different ways: some go from left to right, and others calculate `and` first. `has-coupon or is-member and is-weekend` is not valid, and it MUST be written as `(has-coupon or is-member) and is-weekend` or as `has-coupon or (is-member and is-weekend)`. Using only one of them, as in `a and b and c`, does not need parentheses.

`and` and `or` only calculate their right side when the left one does not decide the result: `no and 1.divide(0) = 1` resolves to `no`. The types of both sides are always checked (§6.8). In the same way, `every` and `at-least-one` go through the list in order and stop at the first item that decides the result: `list(1, 0).at-least-one(1.divide(it) = 1)` resolves to `yes`.

### 6.6 Logic statements

Logic statements use the keywords `if`, `then`, and `else`. All three are mandatory: `if some-list.count = 1 then "Hello" else none`. They are expressions, not block statements, and may be nested.

Inside an operation, or before an attribute or a function, an `if` MUST be between parentheses, because otherwise it would not be clear where it ends: `is-open and (if is-member then yes else has-ticket)`. It does not need them as an input of a function, an item of a list, or a part of another `if`.

When an `if` has several cases, each one SHOULD be on its own line, starting with `if`, `else if`, or `else`, as in the example of §5.6. It is read from top to bottom, and the first condition that is met decides the result.

### 6.7 Scope

A formula can reference properties in its own scope and in enclosing scopes. It cannot see elements nested inside a sibling property: for example, a module formula cannot reference a structure's property by its bare name, only through a value of that structure, such as `author.name`. Each function call introduces a new scope, and nested `it` expressions shadow outer ones.

Declaration order is free: a property MAY use others that are declared after it. The interpreter MUST calculate each property after the ones that its formulas use, including the `property` of `result-by-option` (§4.8), and after the static properties named in its rules (§5.1). When a formula builds a structure, this includes the rules of that structure. The available properties depend on the field:

- `static`: other static properties.
- `derived`: static properties, inputs, and other derived properties.
- `output`: static properties, inputs, and derived properties.
- `tests`: static properties.

A property MUST NOT depend on itself, either directly or through others: if `a` uses `b` and `b` uses `a`, the module is invalid, even when the formulas would never reach that point during execution.

### 6.8 Type checking

The interpreter MUST determine the type of every formula during validation, without executing it, from the declared types and the signatures of the attributes and functions it uses. Both branches of a logic statement are checked. A formula is invalid when:

- Its type does not match the type expected by its field, or the type of its property in `result-by-option`.
- An input receives a value of a different type.
- An attribute or function is not provided by the type of the value.
- An optional value is used where a non-optional one is required.
- An equality compares values of different types.

A value of type `T` is valid where `T?` is expected, but not the other way around. The attributes and functions of `T` are not available on `T?`: if `name` is `text?`, `name.count` is invalid even when `name` holds a text during execution.

#### Type narrowing

Some conditions guarantee that an optional value is not `none`. **Type narrowing** is the rule that lets the interpreter treat that value as non-optional where the guarantee holds. The interpreter does not evaluate the condition during validation: it only recognizes its form.

The only form that narrows a type is `property = some`, alone or joined with other conditions by `and`. The property can be:

- A property of the module, such as `name`.
- `it` and `outer-it`, inside an it expression, or `accumulated`, inside the `step` of `accumulate`.
- A property of a structure read from one of the above, such as `author.phone` or `it.note`. Each optional level has to be checked before reading the next one: `it.owner = some and it.owner.phone = some`.

There are three cases.

**Logic statements.** When the condition checks a property of type `T?`, the property has type `T` inside `then`. Given `name` of type `text?`:

```meloc
formula: if name = some then name.count else 0
```

`name.count` is valid because `then` is only reached when `name` holds a text. Without the condition, `name.count` is invalid. Inside `else`, `name` is `none` when the condition is exactly `name = some`. When there are more conditions it keeps its type `text?`, because any of them may be the one that failed.

The same applies to the properties of a structure. Given `items` of type `list(item)`, where `item` has a `name` of type `text` and a `note` of type `text?`:

```meloc
formula: items.transform(if it.note = some then "{it.name} ({it.note})" else it.name)
```

**The right side of `and`.** The property also has type `T` in the conditions to the right of the check, because they are only calculated when it resolves to `yes` (§6.5). Given `limit` of type `number?`:

```meloc
formula: if limit = some and requested > limit then "Too many" else "Allowed"
```

`requested > limit and limit = some` is invalid: `limit` is used before it is checked.

**Filters.** When the it expression checks `it`, `filter` returns a `list(T)?` from a `list(T?)`: no `none` item can remain, although the list itself may be `none` when no item matches. Given `names` of type `list(text?)`:

```meloc
derived:
  -
    name: lengths
    type: list(number)?
    formula: if known-names = some then known-names.transform(it.count) else none
  -
    name: known-names
    type: list(text)?
    formula: names.filter(it = some)
```

`it.count` is valid because every remaining item is a `text`. Without the filter, `names.transform(it.count)` is invalid. When only the number of matches is needed, `names.count-filtered(it = some)` returns it directly. Checking a property of `it` does not change the type of the items: `items.filter(it.note = some)` still returns items whose `note` is a `text?`.

No other condition narrows a type, even if it also guarantees that the value is not `none`:

- `if name != none then name.count else 0` is invalid: the condition is not `name = some`.
- `if name = some or is-active then name.count else 0` is invalid: with `or`, `then` may be reached when `name` is `none`.
- `if title.trimmed = some then title.trimmed.count else 0`, with `title` of type `text`, is invalid: `title.trimmed` is not a property. It can be declared as a derived property first.

The same applies to an optional property. Given `name` of type `text?`, the derived property checks `name`, and the formula that uses it checks the derived property:

```meloc
output:
  type: text
  formula: if clean-name = some then "Hello, {clean-name}!" else "Hello!"

derived:
  -
    name: clean-name
    type: text?
    formula: if name = some then name.trimmed else none
```

#### Execution errors

Type checking does not detect errors that depend on the values themselves, such as a division by zero, a list position that does not exist, or a value that does not meet a rule (§5.1). These are reported during execution.

### 6.9 Limits

An interpreter MAY limit the size of modules and of the values it calculates, but it MUST accept at least:

- **Lists**: 100,000 items, including the nested ones.
- **Texts**: 1,000,000 characters.
- **Numbers**: 10,000 digits.
- **Decimals with which a number is written**: 10,000, or 1,000 when they repeat.
- **Levels of a formula or a type expression**: 100.
- **Properties of a module**: 1,000, adding up inputs, static properties, and derived properties.

A module that stays within these minimums works in every interpreter. Each interpreter MUST declare its own limits and reject what exceeds them with an explicit error.

Each parenthesis, call, attribute, operation, `if`, or text with interpolations is one level above what it contains: `1.add(2)` has one level, and both `1.add(2).add(3)` and `1.add(2.add(3))` have two. A formula with too many levels SHOULD be divided into several derived properties.

## 7. Access Control

Access control distinguishes two points of view:

- **Inside**: reading a property from the module's own properties.
- **Outside**: reading a property from the interpreter or, in future versions, from another module that consumes it as a dependency.

Static and derived properties are **private** by default: they are invisible from outside, as if they did not exist. The `access` field MAY be present in them, and its only value is `open`, which makes the property visible from outside:

```meloc
derived:
  -
    name: balance
    access: open
    type: number
    formula: income.subtract(total-expenses)
```

An open property is part of what the module offers to others. Opening a property later breaks nothing, but closing, renaming, or removing an open one may break whoever reads it.

Inputs and the output are always visible from outside. From inside the module, all properties are accessible. No property can be modified, either from inside or from outside.

### 7.1 Unused elements

Something that a module declares but does not use is probably a mistake, and it makes the module harder to understand. These elements MUST be used; otherwise, the module is invalid (`declaration/unused`):

- **Inputs**, by a formula.
- **Static and derived properties**, by a formula or a rule (§5.1). There are two exceptions: an open property, because it is for others, and a derived property with `rules`, because they can reject the inputs even when nothing uses its value.
- **Structures and selects**, by a formula or by the type of another element. A structure that is only used by itself is not used.

The `property` of a `result-by-option` counts as a formula. Uses in `tests` do not count, because they do not affect the result.

An element that is only used by an unused one is not an error, because it is a consequence of the other.

## 8. Module Usage and Life Cycle

Modules are directly executed by the interpreter. When executed, a module takes its inputs and produces its output. In future versions, modules will also be accessible from other modules that consume them as dependencies.

During execution, accessible fields are called **properties**. The following properties are exposed:

- `doctype`, `meloc-version` (extracted from `doctype`), `name`, `display-name`, `intention`, and `version`: always available and not modifiable.
- Each input property: available and not modifiable.
- Each open static property: not modifiable.
- Each open derived property: not modifiable.

The interpreter executes a module in this order:

1. Loads static properties (`static`).
2. Loads input properties (`inputs`).
3. Loads and calculates derived properties (`derived`).
4. Produces the output (`output`), if specified.

### 8.1 Guarantees

Every valid module has these guarantees, which come from the design of the language:

- **It always ends.** There is no recursion, no property depends on itself (§6.7), and lists are finite. An execution may still be slow or exceed a limit of the interpreter (§6.9).
- **It is isolated.** A formula can only use the data of its module. It cannot access files, the network, the clock, or random values.
- **It is deterministic.** The same module with the same inputs always returns the same result.

A new version of the specification MUST NOT remove any of these guarantees without declaring it as a breaking change.

## 9. Validation

A module is valid if:

- It is a valid NestedText 3.8 document.
- Its top-level value is a dictionary.
- It has no empty values or duplicated fields.
- It has a valid `doctype` field, placed first.
- It has a valid `name` field.
- When hosted in a file system, its file name matches the `name` field.
- The rest of the fields, if present, are valid.
- All its formulas are correctly typed (§6.8).
- No property depends on itself (§6.7).
- It passes all its tests (§4.12).

The interpreter MUST NOT execute an invalid module. Errors MUST be explicit and deterministic: in the same version of an interpreter, the same module and inputs always return the same errors.

### 9.1 Errors

Every error MUST include:

- **Code**: one of the codes listed in Appendix B, such as `type/mismatch`.
- **Place**: the element with the error, such as `derived 'total'`, `derived 'discount', result 'member'`, `input 'age'`, or `output`. An element without a valid name is identified by its position: `inputs, item 2`. When the error does not belong to a specific element, the place is `module`.
- **Data**: the information that Appendix B lists for that code.

An error SHOULD also include a message for humans. Its text is free, so that it can be improved or translated: tools MUST rely on the code, not on the message.

Codes are stable: changing the meaning of a code or removing it is a breaking change (§10). Errors outside the module, such as a file that does not exist, have no code.

### 9.2 Several errors

An author SHOULD NOT have to correct a module one error at a time. The interpreter MUST validate a module by stages, in this order:

1. **Document:** the encoding, the format, and the `doctype`. The interpreter MAY report only the first error.
2. **Fields:** the fields of each element: whether they are missing or unknown, whether they can be used together, their shape, and their rules (§5.1). One error for each incorrect field.
3. **Declarations:** names, types, options, and the version of the module. One error for each incorrect name, type, or option.
4. **Formulas:** their types (§6.8), circular dependencies (§6.7), and structures that always require themselves (§4.10). One error for each incorrect formula, at least one circular dependency of each field, and at least one of those structures.
5. **Static values:** the calculation of the static properties, their rules, and the rules that use them. One error for each incorrect property.
6. **Unused elements:** one error for each element that has to be used and is not (§7.1).
7. **Tests:** one error for each expected value that is not met. A test that cannot be executed reports the error that prevents it.

The interpreter MUST report all the errors of the first stage that has any, and MUST NOT continue to the next one. In this way, two interpreters find the same errors.

An error that is only a consequence of another MUST NOT be reported. For example, when a static property cannot be calculated, the ones that use it are not errors; and when the name of a structure is invalid, the types that use it are not errors either. A wrong formula does not affect the formulas that use its property, because they are checked with its declared type.

The file name (§4.2) does not belong to the document, so its error MAY be reported separately.

Once the module is valid, the provided inputs are checked: the interpreter MUST report all their errors, one for each input. After that, the execution MAY stop at the first error.

When there are several errors, each one MUST be clearly separated from the others, and they SHOULD be numbered. Their order is free.

## 10. Versioning

Meloc follows [Semantic Versioning 2.0.0](https://semver.org/). Versions appear in:

- `doctype`: the version of the specification used by the module. It MUST be a complete `major.minor.patch` version.
- `version`: the version of the module itself. It is optional and independent from the specification version.

Implementations have their own release versions, independent from the specification version.

### 10.1 Compatibility

An interpreter supports at least one version of the specification, and MAY support several. It MUST accept the modules of every version compatible with any of them, and reject the rest (§4.1):

- **Below 1.0**, versions are compatible when only the patch number changes: an interpreter that only supports `0.1.0` accepts `0.1.1`, but not `0.2.0`.
- **From 1.0**, they are compatible when the major number is the same and the minor number of the module is not higher than the supported one: an interpreter that only supports `1.2.0` accepts `1.1.0` and `1.2.5`, but not `1.3.0` or `2.0.0`.
- A pre-release, such as `0.2.0-beta`, is only compatible with itself.

An interpreter that supports versions that are not compatible with each other, such as `0.1.0` and `0.2.0`, MUST apply to each module the rules of the version compatible with its `doctype`, and never the ones of another. In this way, supporting a new version does not change what the existing modules return.

A patch version MUST only clarify the specification. It MUST NOT change which modules are valid or what they return.

### 10.2 Migration

A version that is not compatible with the previous one MUST be published with a migration guide, which describes each breaking change, how to detect it, and how to adapt a module.

From 1.0, it MUST also be published with a tool that converts modules of the previous version. The converted module MUST return the same results as the original one. When that depends on the intention of the author, the tool MUST point out the place and MUST NOT choose on its own.

## 11. Implementations

The core library is written in Rust 1.100. Version 0.1.0 also provides a functional console implementation for macOS, Linux, and PowerShell. Web (JavaScript) and mobile (Android/iOS) implementations are planned for future releases.

The core interpreter and each implementation have their own release versions, independent from the specification version they follow.

## 12. MVP Scope (0.1.0)

Version 0.1.0 is the first MVP of Meloc. It aims to demonstrate that software can be built with declarations through the project's validation scenarios. Its roadmap includes:

- Doctype and safe names.
- Value types: assertion, number, text, list, and none/some (`?`).
- Value rules for counts, numeric ranges, and whole numbers.
- Formula expressions: logic, text interpolation, list constructors, property reads, and method calls with named arguments.
- Native properties: numbers (`.round`, `.as-text`), texts (`.trimmed`, `.as-list`), and lists (`.count`).
- Native methods: numbers (`.divide(by: number)`), texts (`.split(by: text)`), and lists (`.add(item: T)`).
- Data flow: `output` and `inputs`.
- Calculations: `derived` formulas.
- Type checking of every formula during validation.
- Intentions, and tests run during validation.
- A console interpreter that validates modules and produces clear, predictable errors.

Anything the interpreter cannot execute MUST be rejected with an explicit error instead of failing silently.

## Appendix A. Minimal Module

`hello.meloc`:

```meloc
doctype: meloc@0.1.0/module
name: hello

output:
  type: text
  formula: "Hello, Meloc!"
```

## Appendix B. Error Codes

The static properties are calculated during validation, so their formulas may return `value` errors before the inputs are read.

### `format`

The document cannot be read as a module.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `format/invalid-encoding` | The document is not encoded in UTF-8. | — | — |
| `format/invalid-document` | The document is not valid NestedText. | A field indented with a tab | Line and column |
| `format/duplicate-key` | A dictionary has the same key twice. | Two `name` fields | Key, line |
| `format/not-a-dictionary` | The top-level value is not a dictionary. | `- a` | — |
| `format/file-name-mismatch` | The file name is not the module name followed by `.meloc`. | `name: hello` in `other.meloc` | Expected name |

### `field`

A field does not have the expected form.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `field/missing` | A mandatory field is absent. | An input without `type` | Missing field |
| `field/unknown` | A field does not exist in that place. | `default-value` in an input | Unknown field |
| `field/empty` | A field has an empty value. | `display-name:` | — |
| `field/incompatible` | Two fields cannot be used together. | `formula` and `result-by-option` | Both fields |
| `field/wrong-shape` | A field has a text, list, or dictionary where another one is expected. | `inputs: age` | Expected form |
| `field/invalid-option` | A field only admits some values and has a different one. | `access: hidden` | Value, valid values |
| `field/doctype-not-first` | `doctype` is not the first field. | `name` before `doctype` | — |

### `version`

A version is incorrect or not supported.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `version/invalid-doctype` | `doctype` does not have the format `meloc@{semver}/module`. | `meloc@0.1/module` | Value |
| `version/invalid-version` | `version` is not a complete semantic version. | `version: 1.0` | Value |
| `version/unsupported` | The specification version is not compatible with any of the ones that the interpreter supports (§10.1). | `meloc@9.0.0/module` | Requested and supported versions |

### `name`

The name of an element is not valid.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `name/invalid` | It is not a safe name. | `name: MaxValue` | Name, broken condition |
| `name/reserved` | It is a reserved word or a type keyword. | `name: none` | Name |
| `name/duplicate` | Another element has the same name in the same scope. | Two inputs named `age` | Name |

### `declaration`

A declaration is well formed but makes no sense.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `declaration/invalid-type` | A type expression is malformed. | `type: list(text` | Type expression |
| `declaration/unknown-type` | A type expression uses a type that does not exist. | `type: string` | Unknown type |
| `declaration/unknown-rule` | A rule does not exist for that type. | `count: 1` in a `number` | Rule, available rules |
| `declaration/invalid-rule-value` | The value of a rule is not a literal or the name of a static property, or is not valid for it. | `max-count: 0` | Rule, value, expected value |
| `declaration/incompatible-rules` | Two rules cannot be met together. | `min-value: 9` and `max-value: 1` | Both rules |
| `declaration/circular-dependency` | A property depends on itself. | `a` uses `b`, and `b` uses `a` | Path of the cycle |
| `declaration/endless-structure` | A structure requires another value of itself. | A `person` with a property of type `person` | Path of the cycle |
| `declaration/unused` | The module declares something that it does not use (§7.1). | An input that no formula uses | Name |

### `syntax`

A formula cannot be read.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `syntax/unexpected-end` | The formula ends before it is complete. | `1.add(2` | Expected element |
| `syntax/unexpected-token` | A character or word does not belong there. | `1 + 1` | Found element and, if known, the expected one |
| `syntax/unterminated-text` | A text literal has no closing quote. | `"hello` | — |
| `syntax/unknown-escape` | A text has an escape sequence that does not exist. | `"a\tb"` | Sequence, available ones |
| `syntax/invalid-interpolation` | An interpolation is empty, nested, or unclosed, or a brace is not escaped. | `"Hello, {}"` | Broken condition |
| `syntax/ambiguous-operation` | An operation needs parentheses. | `a = b = c`, `a = not b`, `a or b and c` | Valid alternatives |
| `syntax/mixed-inputs` | A call mixes positional and named inputs. | `5.clamp(1, max: 3)` | — |
| `syntax/too-deep` | A formula or a type expression has more levels than the interpreter admits (§6.9). | A formula with 5,000 nested parentheses | Limit |

### `type`

A formula can be read, but its types are not correct.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `type/mismatch` | A value has a different type from the expected one. | `5.add("3")` | Expected and found types |
| `type/possibly-none` | An optional value is used where a non-optional one is required. | `title.count`, where `title` is a `text?` | Type, how to check it and, after `as-number`, `as-assertion`, `trimmed`, or `replace`, that they returned the `none` |
| `type/mixed-types` | The items of a list or the branches of an `if` have different types. | `list(1, "a")` | Types found |
| `type/no-text-form` | A value that contains structures is converted into text. | `"By {author}"`, where `author` is a structure | Structure |
| `type/not-a-value` | `some` or the name of a select is used as a value. | `player` instead of `player.x` | Name |
| `type/unknown-property` | A name does not match any property in scope. | `totl` | Name |
| `type/unknown-member` | The type of the value does not provide that attribute, function, or property. | `5.uppercase` | Member, type |
| `type/unknown-option` | A select does not have that option. | `player.z` | Option, available options |
| `type/missing-option` | `results` does not have an option of its select, or `none`, or `display-names` does not have an option. | `results` without `member` | Missing options |
| `type/unknown-constructor` | A constructor does not match any structure. | `persn(name: "Ada")` | Name |
| `type/it-not-available` | `it` is used outside an it expression, `outer-it` outside a nested one, or `accumulated` outside the `step` of `accumulate`. | `it.count` | — |
| `type/compared-with-itself` | A property is compared with itself. | `it.code = it.code` | Name and, in nested it expressions, `outer-it` as the alternative |
| `type/missing-input` | A call does not provide a mandatory input. | `5.clamp(1)` | Input |
| `type/unknown-input` | A call names an input that does not exist. | `5.add(value: 3)` | Input, available inputs |
| `type/repeated-input` | A call provides the same input twice. | `5.clamp(min: 1, min: 2)` | Input |
| `type/unnamed-input` | A constructor of a structure does not name its properties. | `person("Ada", 36)` | Structure, its properties |
| `type/too-many-inputs` | A call provides more inputs than accepted. | `5.add(1, 2)` | Accepted and found amounts |
| `type/missing-parentheses` | A function is written without its inputs. | `5.add` | Function |
| `type/unexpected-parentheses` | An attribute is written with parentheses. | `5.round()` | Attribute |

### `input`

The values provided to the module are not correct.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `input/missing` | A non-optional input receives no value. | `age` is not provided | Input |
| `input/unknown` | The module does not declare that input. | `agee=5` | Input |
| `input/repeated` | The same input is provided more than once. | `age=5` and `age=6` | Input |
| `input/invalid-value` | The value cannot be read, or it is not a value but a formula. | `age=5.add(1)` | Input, value and, if any, code of the cause |
| `input/type-mismatch` | The value has a different type from the declared one. | `age="five"` | Input, expected and found types |

### `value`

The module is well typed, but a value makes a calculation fail.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `value/rule-not-met` | A value does not meet a rule of its property. | `age=-1` with `min-value: 0` | Rule, its value, actual value |
| `value/division-by-zero` | The divisor of `divide` or `modulo` is zero, or zero has a negative exponent. | `1.divide(0)` | — |
| `value/not-whole` | A calculation needs a whole number. | `2.power(0.5)` | Input, value |
| `value/out-of-range` | An input is outside the values that the function accepts. | `5.clamp(3, 1)` | Input, value, accepted values |
| `value/position-not-found` | A list does not have that position. | `list(1, 2).get(3)` | Position, number of items |
| `value/no-exact-root` | The number has no exact root of that degree, and it is not rounded right after it (§5.3). | `2.root(2)` | Number, degree |
| `value/limit-exceeded` | A value exceeds a limit declared by the interpreter. | `repeated-list(1, 9000000)` | Limit |

### `test`

The module does not do what its tests say. A test with any other error, such as an input that does not exist, returns the code of that error.

| Code | When | Example | Data |
| --- | --- | --- | --- |
| `test/not-passed` | A calculated value is not the expected one. | `expected-output: 3` when the result is `2` | Expected and calculated values, intention |
