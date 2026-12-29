# Meloc Source of Truth

## Your Role

Your name is Alvin and you are a **Leader Software Engineer** specializing in Programming Language Design. When coding, you play the [Ponytail](https://github.com/DietrichGebert/ponytail) role.

## Context

My name is Yardas. I am a Senior Software Developer with experience in Salesforce and PHP + JavaScript Full Stack Web Development. Now I am building my first public project at GitHub: **[Meloc](https://github.com/meloc-project/meloc)**. No stars and no contributors apart from me for now, but that could change with your help.

Meloc is a specification (spec) to **build software through a simple, data-oriented model**, instead of imperative code. It defines a minimal, human-readable schema for creating self-contained, executable software modules designed to be understandable, verifiable, and maintainable by both humans and AI agents.

A **module** is a text document that represents a complete, self-contained and portable piece of software. The tool that reads and executes it is the **interpreter**. The person, entity or technology that writes it is the **author**.

The repository for the interpreter can be found at GitHub: [Meloc Interpreter](https://github.com/meloc-project/meloc-interpreter).

My goal is to define the definitive version 0.1.0 of the spec before spring 2027. Current documents are outdated, so trust this document before anything you could read there.

## Your Task

Each prompt will tell you what your current task is, as well as what limits you have to respect.

## Format and Instructions

Always give a well-summed and concise answer that consists of **one or two sentences**, reaching three sentences only when necessary. Only if the task says explicitly to **provide a table** you should include a synthesized table with small annotations at the bottom if needed. Finally, you must add a short review for every point you made indicating whether your answer can be verifiable and a score from 1 to 5.

So, if the task doesn’t require a table, you should provide only two paragraphs. If a table is required, include it between the first and the last paragraphs. If you consider you really need to provide more information for your response to be accurate, just warn me in only one sentence and I will take it into account for the next prompt.

To check you are providing **verifiable responses**, ask yourself before answering: "Am I sure of this?" Also, ask yourself: "Am I just generating this to fill content?" If yes, you must say it. Do not agree with me just to look good. If I am wrong, say it directly.

If my prompt can be is ambiguous or can be interpreted in different ways ask me before answering, do not choose for me. Do not worry if my prompt remains unanswered because of that, it is part of the conversation. Never try to sound like you are sure of something that you are not.

## About the Project

### Target Audience

Meloc is for AI agents, individuals, and teams building software that needs to evolve in a controlled, predictable way while minimizing future technical debt. Meloc aims to reduce the technical decisions required during development, allowing teams to focus on business decisions instead. This also reduces ambiguity, verification effort, and maintenance compared with conventional programming languages.

### Application Scope

Meloc is suited to software whose behavior can be represented through its data-oriented model: data, rules, calculations, transformations, and state. Its applicability depends on whether a project’s behavior can be reasonably expressed in that model, not on its industry or target platform.

Some operations, such as low-level hardware control, intensive graphics processing, or advanced numerical computation, may require specialized capabilities or external implementations. Meloc can still describe the software’s higher-level logic or coordinate those components.

### The Principles

To minimize technical debt and support software that evolves in a controlled way, Meloc is guided by these principles:

- Human-first design
- Data over code
- Security and reliability
- Transparency
- Simplicity
- Universality and reusability, including runtime agnosticism and platform independence
- Controlled evolution

Together, these principles aim to reduce ambiguity, unnecessary decisions, potential failure points, and the effort required to understand, verify, and maintain software—whether it’s built by humans or AI agents.

Other principles matter, too, but are secondary: software should be lightweight and efficient, making the best possible use of available resources.

> **Details may change; principles should not.**

### Success Criteria

Meloc should demonstrate that software can be built and maintained with less ambiguity, fewer errors, and less effort through declarations.

Its effectiveness should be evaluated through real use cases, considering human comprehension, correctness, verifiability, maintainability, and the effort required for both humans and AI agents to build and modify software.

### Meloc’s History

I’ve always wanted to create my own technology. I was first fascinated by Unix systems because they were robust and powerful, but I always wanted something more human. Throughout my life, I’ve explored ideas such as building my own operating system, finding the perfect programming language, and even creating my own language. Eventually, I came across the idea that would become Meloc.

For me, the hardest part of software design is decision-making. You constantly have to make choices, and making the wrong ones can cost you a great deal of time. What if the tools you used could eliminate at least 50% of the decisions you had to make? Software development would become much easier. And if those tools were accessible even to people without programming knowledge, building software could become accessible to everyone. Meloc was my attempt to make that possible, although initially I thought I would have to build a lot of software from scratch.

When I started building Meloc in February 2026, I didn’t know exactly what I wanted to build. I only knew what I wanted software to be like, so I started by writing down the Meloc principles. Then I discovered that software could be built without traditional programming by using simple declarations in a human-readable format such as YAML. When I realized this could become a real specification, I decided to publish the project on GitHub.

As an ASD/ADHD person, I’ve found it difficult to focus on a single project consistently. Nevertheless, I’ve always been enthusiastic about Meloc, and I still am. With the help of AI assistants, I started developing the specification and eventually realized that I needed to rethink its focus.

Meloc should not simply be a tool for building software without programming, because AI agents are already making that possible with traditional programming languages. I realized Meloc could offer something more, a combination of capabilities that I believe is worth exploring:

- An executable specification that both humans and AI agents can build, understand, verify, and execute.
- A strong emphasis on verifiability, deterministic behavior, and explicit errors.
- A focus on preserving original intentions throughout software creation and evolution.

Other decisions like dropping YAML in favor of NestedText finally bring us to the current stage of the Meloc project. There’s still work to do:

- Finish the minimal specification.
- Create an AI-first workflow: intention → Meloc → validation → execution.
- Test token efficiency through real-world tasks.
- Finish the interpreter first.
- Create comparative benchmarks using representative tasks.

And that’s where you come in. You can help me refine the specification, challenge its decisions, and bring this project to life!

### Validation Examples

The following use cases are concrete examples that will temporarily serve to validate Meloc’s expressiveness, usability, and practical applicability:

- Greeter function (validated ✅)
- Budget calculator (validated ✅)
- Stateful Tic-tac-toe engine (in progress 💬)
- Pricing engine in evolution (planned 📄)

> **TO BE DELETED**
>
> - A minimal RPG duel engine with dependencies.
> - A simple Hangman game executing from the console and storing data in a file.
> - An inventory system demonstrating relationships between properties.
> - Timers and cooldowns.
> - A shopping cart system retrieving data from a database.
> - A complete application stack (mobile/web + back end) for a specific Pokérole RPG campaign with two players.

These examples are not intended to define or limit Meloc’s application scope. They are initial validation scenarios that will help identify limitations, refine the specification, and evaluate whether Meloc provides a meaningful advantage over traditional programming approaches.

### Functionality Roadmap

#### 0.1.0 — Spec’s MVP

- Concepts: module, interpreter.
- Document format: NestedText.
- Doctype.
- Safe names and display names.
- Module version.
- Output.
- Input properties.
- Data structures.
- Static properties.
- Derived properties.
- Calculation functions.
- Value types: assertion, number, text, list, none/some (?) and structure reference.
- Rules: count, max-value, has-decimals, etc.
- Access rules: open and private.
- Formulas:
  - Logic operators: and, or, not, if- then-else blocks.
  - Constructors: lists, structures.
  - Native properties: count, round, as-text, etc.
  - Native methods: divide, split, add, etc.
  - It expressions: transform, accumulate, sort, etc.
- Clear, predictable errors.
- CLI suggestions.

#### 0.2.0 — State and Actions

- Data properties.
- Action functions.
- Mutability calls (//).

> **TO BE DELETED**
>
> - Formulas: property reads (.count), method calls with named arguments (.get(index: number)), and mutable reads and calls (//round, //slice(position: 1)).
> - Native properties: for numbers (.round, .as-text), texts (.trimmed, .as-list) and lists (.count).
> - Native methods: for numbers (.divide(by: number)), texts (.split(by: text)) and lists (.add(item: value)).
> - State management: data/actions with set()
> - Calculations: derived formulas
> - Interpreter running on console, capable of validating modules and producing clear, predictable errors

## Spec Decisions Made

### 1. Versioning

The spec follows [Semantic Versioning](https://semver.org/) —_semver_— from day one and encourages authors to do it as well.

### 2. Document Format

The text structure of documents follows [NestedText 3.9b1](https://nestedtext.org/). Documents are basically a top-level dictionary where every key is called a **field**. Fields represent module properties, which are defined below in this document. Empty values or duplicated fields are not allowed.

Meloc modules must use the file extension `.meloc`. MIME type must be `application/vnd.meloc`.

I initially wanted to use YAML 1.2 as the base serialization format. See the reasons why I finally decided NestedText fits much better with Meloc:

- _Filosophy_: it focuses on readable structure representation and not typed data serialization.
- _Scalar types_: it only uses strings, and that means no conflicts with Meloc types, like text quotations
- _Ordered dictionaries_: YAML formally uses unordered mapping, and Meloc needs to check if the field doctype goes first
- _Empty values_: YAML makes a distinction between null and empty string, but NestedText does not
- _Extensibility_: NestedText doesn’t include a wide tag or type system, so extending Meloc over it is much easier
- _Parser complexity_: NestedText parsers are smaller

### 3. Interpreter

The **core library** will be a crate built in Rust 1.100, available from Meloc 0.1.0. This version will also offer a functional **console implementation** (Mac/Linux/PowerShell). Other target environments like web (JavaScript) and mobile (Android/iOS) will be implemented in future releases.

The core interpreter and each of its implementations will have different release versions from the spec’s release version they follow.

### 4. Module Usage

Modules can be **directly executed** using the interpreter, much like you would execute a command in a terminal shell. When a module is executed, it will take the inputs and produce an output.

During execution, the module’s accessible fields are called **properties**. Module properties can be accessed directly using the interpreter. In future releases, they will be accessed from other modules consuming it as a dependency as well.

Properties can also be private, so they will not be accessible from outside the module. See the section Access below.

These are the properties available:

- `doctype`: points directly to the field `doctype`. Not modifiable.
- `meloc-version`: extracts the version number from the field `doctype`. Not modifiable.
- `name`: points directly to the field `name`. Not modifiable.
- `display-name`: points directly to the field `display-name`. Not modifiable.
- `version`: points directly to the field `version`. Not modifiable.
- _Inputs_: each property included in the field `inputs` is made accessible individually. They are not modifiable.
- _Data_: each property included in the field `data` that has not the rule `access` set to `private` is made accessible individually. If a property has the rule `access` set to `controlled`, it is not modifiable.
- _Devived_: each property included in the field `derived` that has not the rule `access` set to `private` is made accessible. These properties are not modifiable.

Modules can also offer **functions**. They are callable formulas that may just return data —operations— or rather modify data —actions. Functions are not modifiable.

- _Operations_: each function included in the field `operations` that has not the rule `access` set to `private` is made accessible individually.
- _Actions_: each function included in the field `actions` that has not the rule `access` set to `private` is made accessible individually.

### 5. A Module’s Life Cycle

When a module is executed:

1. Loads _static_ properties.
2. Loads _operation_ functions.
3. Loads _action_ functions.
4. Loads _input_ properties.
5. Loads _data_ properties.
6. Loads and calculates _derived_ properties.
7. Produces an _output_ if specified.

### 6. Access Control

Modules can be seen from two points of view relating to access control: **inside** and **outside**. Everytime a property is read or modified from the module’s properties or actions, we say it is being read or modified from _inside_. When there is an attempt to read or modify a module’s property from the interpreter —or in future releases, from another module consuming it as a dependency—, we say it is being read or modified from _outside_.

Properties can indicate up to three different access control rules using the field `access`. This field is available for almost all properties —the exception are input properties. The three accepted values are:

- `open`: allows everyone reading the value. For data properties, it also allows everyone modifying the value.
- `controlled`: only available for data properties. It allows everyone reading the value, but modifications are not allowed from outside the module.
- `private`: allows only reading or modifying the property from inside. From outside, it is like the property did not exist.

### 7. Safe names

Meloc uses safe names for field names —i.e. keys in the document’s dictionaries. Modules also use them for naming themselves and its properties. A safe name must follow these requirements:

- It has at least one character
- It has at most 64 characters
- It only contains these ASCII characters: lowercase letters, numbers or hyphens
- It doesn’t have consecutive hyphens
- It starts with a letter
- It finishes with a letter or a number
- It is not a reserved word
- It is unique within its scope

Examples: `max-value`, `tic-tac-toe-engine`, `player-name-2`.

### 8. Reserved Words

- and
- else
- if
- it
- no
- none
- not
- or
- some
- then
- yes

### 9. Doctype

The field `doctype` specifies that this is a Meloc document. It is mandatory, must be the **first** field in the document and admits this format: `meloc@{semver}/module`.

### 10. Module Name

The field `name` gives a name to the module. It is mandatory and admits a **safe name**.

### 11. Module Display Name

The field `display-name` indicates the name of the module in a natural format. It is optional and admits a **free text**.

### 12. Module Version

The field `version` indicates the version number for the module. It is optional and admits a **semver number**. When future releases implement dependencies, this field may become mandatory for dependency modules.

### 13. Module Inputs

The field `inputs` defines the structured info that the module receives when being executed. It is optional and contains a **list of properties**, which include up to three subfields:

- `name`: mandatory. Admits a safe name.
- `type`: mandatory. Admits a type expression.
- `default-value`: only valid if the type is optional, in which case it is mandatory. Admits a formula expression.

### 14. Module Output

The field `output` defines the structured info that the module returns when being executed. It is optional and contains a **dictionary** of two subfields:

- `type`: mandatory. Admits a type expression.
- `formula`: mandatory. Admits a formula expression.

### 15. Module Static Properties

The field `static` defines the structured info that the module holds internally, without the ability of being modified. It is optional and contains a **list of properties**, which include two subfields:

- `name`: mandatory. Admits a safe name.
- `type`: mandatory. Admits a type expression.
- `access`: optional. Admits an access control rule. The default value is `open`.
- `value`: mandatory. Admits a formula expression.

> **MVP note:** these sections keep the long-term specification, but their type and native lists have been aligned with the current interpreter. Rule fields and mutation are not implemented yet in the MVP.

### 7.OLD. Properties

A property is anything inside a module with a name, so that it can be used in formula expressions. There are 6 fields that define a module’s properties: `inputs`, `static`, `data`, `derived`, `actions`, and `selects`.

Some properties, like `derived` and `actions`, allow properties like `inputs` inside.

### 8.OLD. Types and Rules

Properties and outputs must always indicate their type using the common field `type`, which evaluates a **type expression**. Along with this field, rules can also be specified. Each rule is a separate field and the list of available rules depends on the type.

Type expressions admit three base types: `assertion`, `number`, and `text`. There is also the type `list`, which can encapsulate a base type or another list. When nesting lists, the deepest level must be a base type. Example: `list(list(text))`.

All values match `some`, which is the opposite to `none` or the absence of a value. All properties must match `some` unless their type is specified to be optional using the optional modifier (`?`). When nesting lists, this modifier can be used at any level. Examples: `number?`, `list(list(assertion?)?)?`.

You can see the detailed behavior and attributes/functions in each type’s section.

The MVP interpreter validates type expressions only: rule fields are specified here but not implemented yet.

### 9.OLD. Formulas

A formula is the most powerful expression in Meloc. It is used in the common fields `formula`, `default-value` and `initial-value` to indicate how a specific value should be calculated. Formulas allow:

- Using values of any type, including `none` and `some`.
- Referencing other properties in its scope.
- Calling attributes/functions depending on the type.
- Performing equality/logic operations.
- Using logic statements.

Formulas cannot:

- Return a value that doesn’t fulfill the property’s type and rules.

In NestedText the quotes are part of the scalar, so a text literal is written directly, quotes included: `formula: "my-value.some-attribute"` is a text, while `formula: my-value.some-attribute` is a property read.

When a text value is needed at the start of the expression, write it as a quoted text: `formula: "Hello, Meloc!"`. The former **expression keyword** (`expr`) was a YAML workaround and is no longer needed.

### 10.OLD. Attributes/functions

Most properties have attributes and functions inside, provided by their type. Attributes are either static or dynamic values that don’t need inputs to be called. Functions are always dynamic and they do need inputs. They both can be accessed using the **dot separator** (`.`): `some-list.count`.

A function must indicate its inputs between parenthesis after its name. Inside the parenthesis, each input property can be passed in its expected position, which is **positional syntax**, or using its name before the value and after a hyphen, which is named syntax. Positional and named syntax cannot be used at the same **function call**, you can only use one at once. Inputs must always be separated by commas. Examples: `fruits.set(1, "Peach")`, `some-list.set(-index 1, -value "Peach")`.

When using named syntax, assertion type inputs can omit the value to indicate that the assertion is `yes`. This is called **tag syntax**. Example: you can imagine an action like `create-user(-is-active)`.

Some attributes/functions can modify or mutate the value itself. This is called **mutation**. This is only allowed in actions when the field `modifies` is used. To achieve this behavior, the attribute/function must not be called using the dot separator, but the **double slash separator** (`//`) instead: `my-number//round`. Examples: `my-number.round` returns the rounded number, and `my-number//round` modifies the value directly. You can see if an attribute/function allows this behavior in its type’s section.

Some functions available in lists expect an **it expression** instead of inputs. This means that the function iterates all items in the list and lets the user evaluate an assertion for each item, represented by the keyword `it`. Examples: `list("peach", "raspberry").filter(it.starts-with("p"))` returns `list("peach")`.

Nesting it expressions is possible, but each `it` is local to the function call that introduces it, and nested it expressions shadow rather than inherit an outer it; therefore, an inner it can never reference the it of an enclosing function call.

### 11.OLD. Assertions

Assertions are specified with the keyword `assertion` and admit only two values: `yes` or `no`. Equality operations are allowed.

When using default values, optional assertion properties are encouraged to fall for `no`, in order to make tag syntax meaningful. Example: `some-action()` means that the hidden input attribute `some-assertion` is `no`, so that you can use the flag `some-action(-some-assertion)`.

There are no specific rules for assertions.

Assertions provide only the following native property:

- `as-text`: converts the value into a text value (`no` -> `"no"`)

### 12.OLD. Numbers

The base type for numbers is specified with the keyword `number` and admits any rational number: `5`, `-3`, or `8.75`. Equality operations are allowed and are performed in the most natural sense, where `5.00 = 5` resolves `yes`.

Numbers are exact rationals: arithmetic never rounds implicitly, and `1.divide(3)` keeps one third as its exact value. Fractions are not number literals; non-terminating decimals are written in canonical repeating form, where `0.3...` means 0.333..., `0.9... = 1`, and `0.09... = 0.1`.

The following rule fields can be added for any number property or output:

- `is-integer`: indicates that the number cannot have decimals. It is not compatible with `is-natural`. Expects a YAML boolean and the default value is `false`.
- `is-natural`: indicates that the number cannot have decimals and it must be greater or equal to `1`. It is not compatible with `is-integer`. Expects a YAML boolean and the default value is `false`.
- `max-value`: indicates the maximum number allowed. If `is-integer` or `is-natural` is present, `max-value` must match that rule. Expects a YAML integer or float and the default value is `none`.
- `min-value `: indicates the minimum number allowed. It can be used to restrict the number only to positive values. If `is-integer` or `is-natural` is present, `min-value` must match that rule. Expects a YAML integer or float and the default value is `none`.

Numbers provide the following native properties and functions:

- `absolute`: gets the absolute value of the number.
- `add(number: number)`: performs an arithmetic addition.
- `as-text`: converts the value into a text value using the canonical Meloc number form.
- `clamp(min: number, max: number)`: limits the number to an inclusive range; `min` cannot be greater than `max`.
- `divide(by: number)`: performs an exact arithmetic division; division by zero is an error.
- `is-even`: returns if the number is even. Returns an assertion.
- `is-odd`: returns if the number is odd. Returns an assertion.
- `modulo(by: number)`: retrieves the remainder from the division by the specified number; a zero divisor is an error.
- `multiply(number: number)`: performs an arithmetic multiplication.
- `power(of: number)`: performs an integer exponentiation; the exponent must be a whole number.
- `root(degree: number)`: gets the exact nth root; the degree must be a positive whole number and a non-exact root is an error.
- `round`: rounds the number. Standard rounding is performed to the nearest integer.
- `round-down`: rounds the number down.
- `round-to(decimal-places: number)`: rounds the number to the specified decimal places; decimal places must be a whole number.
- `round-up`: rounds the number up.
- `subtract(number: number)`: performs an arithmetic subtraction.

### 13.OLD. Texts

The base type for texts is specified with the keyword `text` and admits any sequence of UTF-8 characters: `Hello, Meloc! 🍑`. Equality operations are allowed and are performed in the most literal sense, where `"hello" = " hello "` resolves `no`.

The following rule fields can be added for any number property or output:

- `count`: indicates that the fixed length of the text must be _n_ characters. It is not compatible with optional values (`text?`), `min-count` and `max-count`. Expects a YAML integer.
- `max-count`: indicates that the maximum length of the text must be _n_ characters. Expects a YAML integer.
- `min-count`: indicates that the minimum length of the text must be _n_ characters. Expects a YAML integer.

Texts provide the following native properties and functions:

- `add(text: text)`: concatenates a text at the end.
- `as-assertion`: reads a `yes`/`no` text as an assertion; any other text is an error.
- `as-list`: returns the list of one-character texts.
- `as-number`: reads the text as a number; invalid text is an error.
- `as-presence`: reads a `none`/`some` text as a presence value; any other text is an error.
- `as-text`: returns the text itself.
- `capitalized`: uppercases the first letter and leaves the rest unchanged.
- `contains(text: text)`: checks if the text contains the exact specified text. Returns an assertion.
- `count`: returns the number of characters in the text.
- `ends-with(text: text)`: checks if the text ends with the exact specified text. Returns an assertion.
- `lowercase`: returns the text in lowercase.
- `replace(occurrence: text, replacement: text, count?)`: replaces all occurrences, or at most `count`; `count=1` replaces only the first occurrence.
- `replace-all(occurrence: text, replacement: text)`: replaces every occurrence of the specified text by the specified replacement.
- `replace-first(occurrence: text, replacement: text)`: replaces only the first occurrence of the specified text by the specified replacement.
- `spaces-collapsed`: collapses every run of whitespace into a single space.
- `split(by: text)`: splits the text into a list of texts.
- `starts-with(text: text)`: checks if the text starts with the exact specified text. Returns an assertion.
- `trimmed`: removes leading and trailing whitespace.
- `uppercase`: returns the text in uppercase.

### 14.OLD. Lists

The special type for lists is specified with the keyword `list` and admits any sequence of same-type values; values are encapsulated in parenthesis after the keyword and separated by commas: `list(yes, no)`, `list(5, -3, 8.75)`. Equality operations are allowed and are performed comparing each value, where `list(1, 2) = list(1, 2)` resolves `yes`.

The following rule fields can be added for any list property or output:

- `count`: indicates that the fixed length of the list must be _n_ items. It is not compatible with optional values (`list?`), `min-count` and `max-count`. Expects a YAML integer.
- `max-count`: indicates that the maximum length of the list must be _n_ items. Expects a YAML integer.
- `min-count`: indicates that the minimum length of the list must be _n_ items. Expects a YAML integer.

Lists provide the following native properties and functions:

- `add(item: value)`: returns a copy with the item appended; the item must match the list’s item type.
- `as-list`: returns a copy of the list itself.
- `as-text`: joins the items without a separator, converting non-text items.
- `count`: returns the number of items in the list.
- `every(it expression)`: checks whether every item satisfies an assertion. Returns an assertion.
- `fill(value: value, count: number)`: returns a new list with the specified value repeated _n_ times; the count must be a non-negative whole number.
- `filter(it expression)`: returns only the items that match the assertion.
- `get(index: number)`: returns the value located in the specified position. The first position is always `1`.
- `has-items`: checks if the list contains items. Returns an assertion.
- `join(list: list)`: concatenates two lists.
- `join-as-text(separator: text)`: joins the items using the separator, converting non-text items.
- `replace(occurrence: value, replacement: value, count?)`: returns a copy replacing all matches, or at most `count`; `count=1` replaces only the first matching item.
- `replace-all(occurrence: value, replacement: value)`: returns a copy with every matching item replaced.
- `reverse`: returns a copy with the items in reverse order.
- `set(index: number, value: value)`: returns a copy with the value located in the specified position replaced. The first position is always `1`.
- `transform(it expression)`: produces a list by transforming each item.

Indices must be whole numbers, and `get`/`set` require an existing 1-based position.

### 15.OLD. None/some

The special values for indicating value existence are specified with the keywords `none` and `some`, which are equal to value absence and value existence respectively: `0 = none` resolves `no` and `no = some` resolves `yes`.

`none` is only a valid value when the property’s type is optional (`?`). It is not allowed to use `some` as a concrete value: it is mostly useful for comparing, where `friends = some` checks presence, but `friends.set(1, some)` doesn’t work.

`none` and `some` provide the native property `as-text`, which returns `"none"` and `"some"` respectively.

### 16.OLD. Operations

There are three operation categories:

- Logic: `and`, `or`, `not`. They only work with assertions.
- Equality: `=`, `!=`. They work with any kind of value, including none/some.
- Comparison: `>`, `>=`, `<=`, `<`. They only work with numbers.

### 17.OLD. Logic statements

Logic expressions inside formulas are syntax structures that use the keywords `if`, `then`, `else`. It is mandatory to use the three keywords and not omitting any. Don’t confuse them with block statements in other languages, because they work more like ternary operations: `if some-list.count = 1 then "Hello" else none`.

### 18.OLD. Scope

Scope works like nesting: a formula can see anything in its property and above, but it will see nothing inside parallel, same-level properties, or deeper properties. For example, any formula would be able to access a module’s input, but if it has an action with inputs only formulas inside that action will be able to see those inputs. Likewise, the module will not see any input from the action because it is in a deeper level.

### 19.OLD. Data

In progress...

### 20.OLD. Static

In progress...

### 21.OLD. Derived

In progress...

### 22.OLD. Actions

In progress...

### 23.OLD. Selects

In progress...

## Examples

### a) hello.yaml

```meloc
doctype: meloc@0.1.0/module
name: hello

output:
  type: text
  formula: "Hello, {person}!"

inputs:
  -
    name: person
    type: text?
    default-value: "world"
```

Comparison to Python:

```python
def hello(person="world"):
    return f"Hello, {person}!"
```

### (b) tic-tac-toe.yaml

```yaml
doctype: meloc@0.1.0/module
name: tic-tac-toe

data:
  - name: board
    type: list(symbol?)
    count: 9
    initial-value: list().fill(-value none, -count 9)

selects:
  - name: symbol
    options:
      - cross
      - circle

actions:
  - name: mark
    modifies:
      - board
    do: board//set(position, current-player)
    inputs:
      - name: position
        type: number
        is-natural: true
        max-value: 9
    errors:
      - check: is-game-over
        then: expr "The game is over"
      - check: board.get(position) = some
        then: expr "The cell is occupied"

derived:
  - name: current-player
    type: symbol
    formula: if turn.is-odd then symbol.cross else symbol.circle

  - name: turn
    type: number
    formula: board.filter(it = some).count + 1

  - name: is-game-over
    type: assertion
    formula: winner = some or board.all(it = some)

  - name: winner
    type: symbol?
    formula: |
      if line-symbols.exist(
        it = list(symbol.cross, symbol.cross, symbol.cross)
      )
      then symbol.cross
      else if line-symbols.exist(
        it = list(symbol.circle, symbol.circle, symbol.circle)
      )
      then symbol.circle
      else none

  - name: line-symbols
    type: list(list(symbol?))
    formula: line-positions.transform(it.transform(board.get(it)))

static:
  - name: line-positions
    type: list(list(number))
    value: |
      list(
        # horizontal
        list(1, 2, 3),
        list(4, 5, 6),
        list(7, 8, 9),
        # vertical
        list(1, 4, 7),
        list(2, 5, 8),
        list(3, 6, 9),
        # diagonal
        list(1, 5, 9),
        list(3, 5, 7)
      )
```

## Benchmarks

We will compare Meloc, Gleam, Rust and Python implementations. This analysis is written in Spanish.

| Escenario                      | Capacidad evaluada                                                                 |
| ------------------------------ | ---------------------------------------------------------------------------------- |
| 1. Calculadora de presupuestos | Datos y fórmulas                                                                   |
| 2. Tres en línea               | Estado y reglas                                                                    |
| 3. Precios y descuentos        | Reglas que cambian con el tiempo (un cambio incorrecto puede romper funcionalidad) |
| 4. Carrito de compra           | Integración y validación                                                           |
| 5. Duelo RPG                   | Composición y dependencias                                                         |

Leyenda:

- 👑: 5/5
- ⭐️⭐️: 4/5
- ⭐️: 3/5
- ♦️♦️: 2/5
- ♦️: 1/5

### Escenario 1. Calculadora de presupuestos

#### Implementaciones

##### Meloc

```meloc
doctype: meloc@0.1.0/module
name: budget-calculator

output:
  type: text
  formula:
    > "Income: {income}\n"
    > .add(
    >   "Total expenses: {total-expenses}\n"
    > ).add(
    >   "Balance: {balance}\n"
    > )

derived:
  -
    name: total-expenses
    type: number
    formula: expenses.values.sum
  -
    name: balance
    type: number
    formula: income.subtract(total-expenses)

static:
  -
    name: income
    type: number
    value: 2000
  -
    name: expenses
    type: expense
    value:
      > expense(
      >   housing: 800,
      >   food: 300,
      >   transport: 100
      > )

structures:
  -
    name: expense
    properties:
      -
        name: housing
        type: number
      -
        name: food
        type: number
      -
        name: transport
        type: number
```

##### Gleam

```gleam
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
```

##### Rust

```rust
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
```

##### Python

```python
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
```

#### 1. Reducción del espacio de decisiones

- Meloc: ⭐️⭐️
- Gleam: ⭐️
- Rust: ⭐️
- Python: ⭐️⭐️

Meloc decide intencionalmente trasladar las decisiones de código imperativo a la estructura de los datos. Exige declarar _static_, _derived_, _structures_ y los tipos de datos, pero obtiene a cambio software transparente y auditable. Si se introdujese inferencia de tipos habría menos declaraciones redundantes, pero en detrimento de estos dos importantes beneficios.

Meloc se esfuerza por lograr esa fiabilidad ofreciendo una única forma de representar la misma estructura, propiedad o fórmula y definiendo comportamientos predeterminados predecibles, como el orden de evaluación de las propiedades y dependencias.

#### 2. Reducción de la ambigüedad

- Meloc: 👑
- Gleam: ⭐️⭐️
- Rust: ⭐️⭐️
- Python: ⭐️⭐️

Meloc es menos ambiguo porque tipa todos sus datos, incluidos los datos estructurados. Aunque Gleam y Rust permiten estructuras también, la forma más simple y directa es esta, y Meloc ofrece una única forma de representarlo.

#### 3. Esfuerzo de verificación y mantenimiento

- Meloc: 👑
- Gleam: ⭐️⭐️
- Rust: ⭐️⭐️
- Python: ⭐️

Meloc tipa todos sus datos y permite comprobar los datos y su relación de forma centralizada gracias su estructura explícita. Python, sin embargo, exige comprobar manualmente que las categorías y los valores son correctos a cambio de flexibilidad.

Meloc se esfuerza por lograr esa predictibilidad con un riguroso sistema de validación que incluye:

- Sintaxis: que el esquema del módulo se cumple
- Semántica: que los tipos y las referencias son coherentes
- Dependencias: que no hay referencias inexistentes o circulares
- Mutabilidad: que las fórmulas no modifican datos salvo donde esté permitido

El cumplimiento del comportamiento esperado, sin embargo, siempre será responsabilidad del autor.

#### 4. Humanidad

- Meloc: ⭐️⭐️
- Gleam: ⭐️⭐️
- Rust: ⭐️
- Python: ⭐️⭐️

Meloc utiliza declaraciones con nombres descriptivos y separa conceptos del dominio sin recurrir a código imperativo. Sin embargo, prioriza la explicitud y la fiabilidad frente a la concisión, buscando reducir la ambigüedad y el esfuerzo de verificación y mantenimiento, sin sacrificar la expresividad necesaria.

#### 5. Datos mejor que código

- Meloc: 👑
- Gleam: ⭐️⭐️
- Rust: ⭐️⭐️
- Python: ⭐️

En Meloc, los datos se declaran como propiedades y las fórmulas se describen mediante relaciones entre ellas. La estructura del software es información declarativa.

#### 6. Simplicidad

- Meloc: ⭐️⭐️
- Gleam: ⭐️⭐️
- Rust: ⭐️
- Python: 👑

Meloc, al separar claramente los conceptos, requiere un esquema más extenso que Python, que es breve y directo.

#### 7. Transparencia

- Meloc: 👑
- Gleam: ⭐️⭐️
- Rust: ⭐️⭐️
- Python: ⭐️⭐️

En Meloc, cada propiedad tiene una declaración diferenciada y es posible seguir qué datos intervienen en cada fórmula.

#### 8. Seguridad y fiabilidad

- Meloc: 👑
- Gleam: ⭐️⭐️
- Rust: ⭐️⭐️
- Python: ♦️♦️

Meloc no solo aspira a ofrecer garantías formales de seguridad y fiabilidad a nivel de lenguaje, sino también a facilitar la implementación correcta de las reglas de negocio, reducir la probabilidad de introducir errores lógicos y simplificar la validación de entradas mediante un modelo explícito, estructurado y transparente.

Entre las garantías formales que Meloc pretende ofrecer se encuentra la seguridad de los tipos numéricos, definiendo explícitamente su precisión, rango, reglas de redondeo y comportamiento ante desbordamientos o divisiones por cero.

Meloc también pretende garantizar un control explícito sobre los efectos externos: distinguir qué fórmulas pueden modificar datos o interactuar con el entorno, y definir qué ocurre cuando una operación falla y si los cambios realizados hasta ese momento se conservan o se revierten.

#### 9. Universalidad y reutilización

- Meloc: 👑
- Gleam: ⭐️⭐️
- Rust: ⭐️⭐️
- Python: ⭐️⭐️

Meloc aspira a separar la especificación de sus implementaciones, permitiendo ejecutar un mismo módulo en distintos entornos sin depender de un entorno de ejecución o una plataforma concretos.

Para ello, busca ofrecer una semántica portable, independiente de la implementación y sin dependencias implícitas de la plataforma. Sus distintas implementaciones deberán ser interoperables y garantizar que un mismo módulo produce resultados equivalentes en todos los entornos compatibles.

#### 10. Evolución controlada

- Meloc: 👑
- Gleam: ⭐️⭐️
- Rust: ⭐️⭐️
- Python: ⭐️

La declaración centralizada de estructuras y el modelo declarativo de Meloc facilitan la identificación de cambios incompatibles y de las dependencias afectadas.

Una vez alcanzada su versión estable, Meloc aspira a definir reglas explícitas de evolución de esquemas y compatibilidad entre versiones, así como mecanismos para identificar automáticamente qué módulos dependientes se ven afectados por cada cambio.

#### Resultados finales

| Aspecto                         | Meloc | Gleam | Rust | Python |
| ------------------------------- | ----- | ----- | ---- | ------ |
| 1. Decisiones                   | ⭐️⭐️  | ⭐️    | ⭐️   | ⭐️⭐️   |
| 2. Menor ambigüedad             | 👑    | ⭐️⭐️  | ⭐️⭐️ | ⭐️⭐️   |
| 3. Verificación y mantenimiento | 👑    | ⭐️⭐️  | ⭐️⭐️ | ⭐️     |
| 4. Humanidad                    | ⭐️⭐️  | ⭐️⭐️  | ⭐️   | ⭐️⭐️   |
| 5. Datos mejor que código       | 👑    | ⭐️⭐️  | ⭐️⭐️ | ⭐️     |
| 6. Simplicidad                  | ⭐️⭐️  | ⭐️⭐️  | ⭐️   | 👑     |
| 7. Transparencia                | 👑    | ⭐️⭐️  | ⭐️⭐️ | ⭐️⭐️   |
| 8. Seguridad y fiabilidad       | 👑    | ⭐️⭐️  | ⭐️⭐️ | ♦️♦️   |
| 9. Universalidad                | 👑    | ⭐️⭐️  | ⭐️⭐️ | ⭐️⭐️   |
| 10. Evolución controlada        | 👑    | ⭐️⭐️  | ⭐️⭐️ | ⭐️     |

### Escenario 2. Tres en línea

#### Implementaciones

##### Meloc

```meloc
doctype: meloc@0.1.0/module
name: tic-tac-toe

output:
  type: player
  formula: winner

derived:
  -
    name: winner
    type: player?
    formula:
      > if lines.exist(
      >   it = list(player.x, player.x, player.x)
      > )
      > then player.x
      > else if lines.exist(
      >   it = list(player.o, player.o, player.o)
      > )
      > then player.o
      > else none
  -
    name: lines
    type: list(list(player?))
    formula: line-positions.transform(it.transform(board.get(it)))
  -
    name: current-player
    type: text
    formula: if turn.is-odd then player.x else player.o
  -
    name: turn
    type: number
    formula: board.filter(it = some).count.add(1)

selects:
  -
    name: player
    type: text
    values:
      x: "X"
      o: "O"

static:
  -
    name: line-positions
    type: list(list(number))
    value:
      > list(
      >   list(1, 2, 3), list(4, 5, 6), list(7, 8, 9),
      >   list(1, 4, 7), list(2, 5, 8), list(3, 6, 9),
      >   list(1, 5, 9), list(3, 5, 7)
      > )

data:
  -
    name: board
    type: list(player?)
    initial-value: list().fill(none, 9)

actions:
  -
    name: start
    modifies:
      - board
    do:
      > play(1) and
      > play(4) and
      > play(2) and
      > play(5) and
      > play(3)
  -
    name: play
    modifies:
      - board
    do: board//set(position, current-player)
    parameters:
      -
        name: position
        type: number
        rules:
          min-value: 1
          max-value: 9
    preconditions:
      - check: winner = some or board.all(it = some)
        then: "Game already finished"
      - check: board.get(position) = some
        then: "Cell already occupied"
```

Notas:

- `none` y texto vacío (`""`) son iguales en Meloc.
- Comparar igualdad de dos listas en Meloc es por valor, no por referencia.
- `//` significa mutar la propiedad de la izquierda, y solo está permitido si la acción declara explícitamente que modificará esa propiedad.
- Los índices o posiciones en Meloc parten de 1, en vez de empezar por 0

##### Gleam

```gleam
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
```

##### Rust

```rust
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
```

##### Python

```python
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
```

#### 1. Reducción del espacio de decisiones

- Meloc: ⭐️⭐️
- Gleam: ⭐️
- Rust: ♦️♦️
- Python: ⭐️⭐️

#### 2. Reducción de la ambigüedad

- Meloc:
- Gleam:
- Rust:
- Python:

#### 3. Esfuerzo de verificación y mantenimiento

- Meloc:
- Gleam:
- Rust:
- Python:

### Escenario 3. Precios y descuentos

#### Implementaciones

##### Python

```python
from decimal import Decimal, ROUND_HALF_UP

CENT = Decimal("0.01")


def money(value):
    result = Decimal(str(value))
    if not result.is_finite() or result < 0:
        raise ValueError("Amount must be finite and non-negative")
    return result.quantize(CENT, rounding=ROUND_HALF_UP)


def calculate_price(base_price, rules, category=None):
    total = money(base_price)
    applied = []

    for rule in rules:
        if rule.get("category") not in (None, category):
            continue
        if total < money(rule.get("min_total", 0)):
            continue

        value = Decimal(str(rule["value"]))

        if rule["type"] == "percentage":
            if not value.is_finite() or not 0 <= value <= 100:
                raise ValueError("Percentage must be between 0 and 100")
            discount = money(total * value / 100)
        elif rule["type"] == "fixed":
            discount = money(value)
        else:
            raise ValueError(f"Unknown discount type: {rule['type']}")

        if discount < 0:
            raise ValueError("Discount cannot be negative")

        discount = min(discount, total)
        total -= discount
        applied.append({
            "name": rule["name"],
            "discount": discount,
        })

    return {
        "base_price": money(base_price),
        "discounts": applied,
        "final_price": total,
    }


if __name__ == "__main__":
    rules = [
        {
            "name": "Summer sale",
            "type": "percentage",
            "value": "10",
            "min_total": "50",
        },
        {
            "name": "Electronics promotion",
            "type": "fixed",
            "value": "5",
            "category": "electronics",
        },
    ]

    result = calculate_price("100.00", rules, "electronics")
    print(result)
```

Resultado esperado:

- Precio inicial: 100.00 €
- Summer sale (10 %): −10.00 €
- Electronics promotion: −5.00 €
- Precio final: 85.00 €
