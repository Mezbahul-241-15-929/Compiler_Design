# Problem 4: Command Interpreter

## Overview
This program uses Lex and Yacc to implement a simple command interpreter with operations: `print`, `add`, `subtract`, `set`, `if-then`, and `exit`

**Commands:**
- `print <number>` - Print a number
- `add <num1> <num2>` - Add two numbers and print result
- `subtract <num1> <num2>` - Subtract two numbers and print result
- `set <number>` - Set a global variable
- `if <num1> <num2> then print <num3>` - Conditional print (if num1 == num2, print num3)
- `exit` - Exit the program

---

## How to Run
flex lexer.l
bison -d parser.y
gcc -o command_interpreter.exe lex.yy.c parser.tab.c
.\command_interpreter.exe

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
gcc -o command_interpreter lex.yy.c parser.tab.c
```

#### Step 4: Run
```bash
./command_interpreter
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
gcc -o command_interpreter.exe lex.yy.c parser.tab.c
```

#### Step 4: Run the Program
```powershell
.\command_interpreter.exe
```

**Complete PowerShell Script:**
```powershell
# Run all steps together
flex lexer.l; bison -d parser.y; gcc -o command_interpreter.exe lex.yy.c parser.tab.c; .\command_interpreter.exe
```

---

## Input/Output Examples

### Example 1: Print Command
**Input:**
```
print 42
```

**Expected Output:**
```
42
```

### Example 2: Add Command
**Input:**
```
add 10 20
```

**Expected Output:**
```
30
```

### Example 3: Subtract Command
**Input:**
```
subtract 50 15
```

**Expected Output:**
```
35
```

### Example 4: Set Command
**Input:**
```
set 100
```

**Expected Output:**
```
(No output - sets global variable)
```

### Example 5: Conditional If-Then (Condition True)
**Input:**
```
if 5 5 then print 99
```

**Expected Output:**
```
99
```

### Example 6: Conditional If-Then (Condition False)
**Input:**
```
if 5 10 then print 99
```

**Expected Output:**
```
(No output - condition is false)
```

### Example 7: Multiple Commands
**Input:**
```
print 10
add 5 3
subtract 20 8
if 10 10 then print 123
```

**Expected Output:**
```
10
8
12
123
```

### Example 8: Using Set and Print
**Input:**
```
set 777
print 1
```

**Expected Output:**
```
1
```

### Example 9: Exit Command
**Input:**
```
print 42
exit
print 100
```

**Expected Output:**
```
42
(Program terminates - 100 not printed)
```

---

## Session Example

Here's a complete interactive session:

```bash
$ ./command_interpreter
print 5
5
add 10 20
30
subtract 100 40
60
if 5 5 then print 999
999
if 3 5 then print 111
print 88
88
exit
$
```

---

## Files
- `lexer.l` - Lexical analyzer specification
- `parser.y` - Parser specification with command processing

## Notes
- Commands are case-sensitive
- Numbers must be positive integers
- The `if-then` statement only prints when the condition is true (num1 == num2)
- The `set` command stores a value in a global variable (can be extended for more functionality)
- Use `Ctrl+D` (Unix/Linux/Mac) or `Ctrl+Z` then Enter (Windows) to exit (or use `exit` command)
- Each command is on a separate line
- Spaces are used to separate tokens
