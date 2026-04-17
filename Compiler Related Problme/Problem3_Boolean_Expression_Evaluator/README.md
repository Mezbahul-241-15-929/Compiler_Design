# Problem 3: Boolean Expression Evaluator

## Overview
This program uses Lex and Yacc to parse and evaluate boolean expressions with operators: `&&` (AND), `||` (OR), `!` (NOT)

**Operators:**
- `&&` - Logical AND
- `||` - Logical OR
- `!` - Logical NOT (unary)

**Boolean Values:**
- `0` - False
- `1` - True

---

## How to Run
flex lexer.l
bison -d parser.y
gcc -o boolean_evaluator.exe lex.yy.c parser.tab.c
.\boolean_evaluator.exe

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
gcc -o boolean_evaluator lex.yy.c parser.tab.c
```

#### Step 4: Run
```bash
./boolean_evaluator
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
gcc -o boolean_evaluator.exe lex.yy.c parser.tab.c
```

#### Step 4: Run the Program
```powershell
.\boolean_evaluator.exe
```

**Complete PowerShell Script:**
```powershell
# Run all steps together
flex lexer.l; bison -d parser.y; gcc -o boolean_evaluator.exe lex.yy.c parser.tab.c; .\boolean_evaluator.exe
```

---

## Input/Output Examples

### Example 1: Simple AND Operation
**Input:**
```
1 && 1
```

**Expected Output:**
```
Result = 1
```

### Example 2: AND with False
**Input:**
```
1 && 0
```

**Expected Output:**
```
Result = 0
```

### Example 3: OR Operation
**Input:**
```
0 || 1
```

**Expected Output:**
```
Result = 1
```

### Example 4: NOT Operation
**Input:**
```
! 1
```

**Expected Output:**
```
Result = 0
```

### Example 5: NOT with Zero
**Input:**
```
! 0
```

**Expected Output:**
```
Result = 1
```

### Example 6: Complex Expression with Parentheses
**Input:**
```
( 1 && 1 ) || 0
```

**Expected Output:**
```
Result = 1
```

### Example 7: Nested Operations
**Input:**
```
1 && ( 0 || 1 )
```

**Expected Output:**
```
Result = 1
```

### Example 8: Multiple NOT Operations
**Input:**
```
! ! 1
```

**Expected Output:**
```
Result = 1
```

### Example 9: Complex Mixed Expression
**Input:**
```
( 1 && 0 ) || ( ! 0 && 1 )
```

**Expected Output:**
```
Result = 1
```

---

## Files
- `lexer.l` - Lexical analyzer specification (handles boolean values and operators)
- `parser.y` - Parser specification with boolean evaluation rules

## Notes
- Each expression must end with a newline
- Boolean values must be 0 or 1
- Use spaces to separate tokens
- Parentheses are required for complex expressions
- Use `Ctrl+D` (Unix/Linux/Mac) or `Ctrl+Z` then Enter (Windows) to exit
- Operator precedence (highest to lowest): `!`, `&&`, `||`
