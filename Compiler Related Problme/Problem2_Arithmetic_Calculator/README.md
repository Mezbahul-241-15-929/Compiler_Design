# Problem 2: Arithmetic Calculator

## Overview
This program uses Lex and Yacc to parse and evaluate arithmetic expressions with operators: `+`, `-`, `*`, `/`

**Features:**
- Basic arithmetic operations: addition, subtraction, multiplication, division
- Support for parentheses
- Newline-terminated input

---

## How to Run
flex lexer.l
bison -d parser.y
gcc -o calculator.exe lex.yy.c parser.tab.c
.\calculator.exe

### Method 1: Using Lex/Yacc (Unix/Linux/Mac)

#### Step 1: Generate Lexer
```bash
flex lexer.l
```
This creates `lex.yy.c` from the Lex specification.

#### Step 2: Generate Parser
```bash
bison -d parser.y
```
This creates `parser.tab.c` and `parser.tab.h` from the Yacc specification.

#### Step 3: Compile
```bash
gcc -o calculator lex.yy.c parser.tab.c
```

#### Step 4: Run
```bash
./calculator
```

---

### Method 2: Using PowerShell (Windows) / Manual

If you have `flex` and `yacc`/`bison` installed on Windows:

#### Step 1: Generate Lexer
```powershell
flex lexer.l
```
This creates `lex.yy.c` from the Lex specification.

#### Step 2: Generate Parser
```powershell
bison -d parser.y
```
This creates `parser.tab.c` and `parser.tab.h` from the Yacc specification.

#### Step 3: Compile with GCC
```powershell
gcc -o calculator.exe lex.yy.c parser.tab.c
```

#### Step 4: Run the Program
```powershell
.\calculator.exe
```

**Complete PowerShell Script:**
```powershell
# Run all steps together
flex lexer.l; bison -d parser.y; gcc -o calculator.exe lex.yy.c parser.tab.c; .\calculator.exe
```

---

## Input/Output Examples

### Example 1: Simple Addition
**Input:**
```
5 + 3
```

**Expected Output:**
```
Result = 8
```

### Example 2: Multiple Operations
**Input:**
```
10 - 4 + 2
```

**Expected Output:**
```
Result = 8
```

### Example 3: Multiplication and Division
**Input:**
```
6 * 2
```

**Expected Output:**
```
Result = 12
```

### Example 4: With Parentheses
**Input:**
```
(5 + 3) * 2
```

**Expected Output:**
```
Result = 16
```

### Example 5: Complex Expression
**Input:**
```
10 + 5 * 2
```

**Expected Output:**
```
Result = 20
```
(Note: This shows operator precedence issues in standard Yacc - multiplication should have higher precedence)

### Example 6: Division
**Input:**
```
20 / 4
```

**Expected Output:**
```
Result = 5
```

---

## Files
- `lexer.l` - Lexical analyzer specification (handles numbers, operators, parentheses)
- `parser.y` - Parser specification with expression evaluation rules

## Notes
- Each expression must end with a newline
- Numbers are integers only
- Spaces are ignored
- Use `Ctrl+D` (Unix/Linux/Mac) or `Ctrl+Z` then Enter (Windows) to exit
- Watch out for operator precedence issues in the grammar!
