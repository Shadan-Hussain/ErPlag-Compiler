# ErPlag Compiler (SASTA)

A full compiler for **ErPlag**, a Turing-complete programming language, built in **C**.

The compiler is organized as a multi-phase pipeline:

1. **Lexer** — tokenizes source code using a DFA
2. **Parser** — builds a parse tree from an automated grammar (`grammar.txt`), with panic-mode error recovery
3. **AST** — constructs and optionally compresses an abstract syntax tree
4. **Symbol table & semantic analysis** — type checking, scope resolution, static array bound checks, and validation of control-flow constructs (`while`, `for`, `switch`)
5. **Code generation** — emits x86 assembly (NASM-compatible)

## Project Structure

```
ErPlag Compiler/
├── src/                  # Compiler source (.c / .h)
├── tests/
│   ├── semantic/         # Symbol table & semantic analysis tests (t1–t22)
│   └── codegen/          # Code generation tests (c1–c11)
├── docs/                 # Reference PDFs (DFA, FIRST/FOLLOW, semantic rules)
├── grammar.txt           # Language grammar (required at runtime; run from project root)
└── makefile
```

## Prerequisites

- **GCC** (MinGW on Windows, or gcc on Linux/macOS)
- **Make** (optional; manual compile steps are listed below)

## Build

From the project root:

```bash
make
```

On Windows without `make`:

```bash
gcc -Isrc -c src/driver.c src/hashmap.c src/lexer.c src/linkedList.c src/parser.c src/parseTree.c src/removeComment.c src/ast.c src/symbolTable.c src/codegen.c
gcc *.o -o compiler.exe
```

To clean build artifacts:

```bash
make clean
```

## Run

Run commands from the **project root** so the compiler can find `grammar.txt`.

The compiler takes two arguments: an **input source file** and an **output assembly file**.

```bash
./compiler tests/semantic/t1.txt output.asm
```

On Windows:

```bash
compiler.exe tests\semantic\t1.txt output.asm
```

After starting, an interactive menu is shown. Enter a number and press Enter:

| Option | Action |
|--------|--------|
| `0` | Exit |
| `1` | Print token list (lexer) |
| `2` | Produce parse tree |
| `3` | Print AST |
| `4` | AST memory compression stats |
| `5` | Print symbol table |
| `6` | Print activation record sizes |
| `7` | Print array info |
| `8` | Show errors and compilation time |
| `9` | Generate assembly code |

### Example

```bash
# Semantic analysis on a test case
compiler.exe tests\semantic\t4.txt out.asm
# Enter: 8  (errors & compilation time)
# Enter: 0  (exit)

# Code generation on a test case
compiler.exe tests\codegen\c1.txt out.asm
# Enter: 9  (code generation)
# Enter: 0  (exit)
```

Generated output files (written to the project root):

- `parseTreeOutput.txt` — parse tree
- `astOutput.txt` — AST
- `symbolTable.txt` — symbol table
- `CommentFreeTestcase.txt` — source with comments stripped
- `out.asm` (or your chosen output path) — generated assembly

## Test Cases

| Folder | Count | Purpose |
|--------|-------|---------|
| `tests/semantic/` | 22 | Variable scope, arrays, modules, `for`/`while`/`switch`, type checking |
| `tests/codegen/` | 11 | End-to-end programs that compile to assembly |

## Team

| BITS ID | Name |
|---------|------|
| 2020A7PS0073P | Shashank Agrawal |
| 2020A7PS0096P | Akshat Gupta |
| 2020A7PS0129P | Anish Ghule |
| 2020A7PS0134P | Shadan Hussain |
| 2020A7PS1513P | Tarak P V S |
