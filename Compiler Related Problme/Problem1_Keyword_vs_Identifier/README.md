# Problem 1: Keyword vs Identifier Detector

## Overview
This program uses Lex and Yacc to detect and classify whether a token is a keyword or an identifier.

**Keywords**: `if`, `else`, `while`, `int`, `return`
**Identifiers**: Any valid C-style identifier like `myVar`, `count`, `_x`, etc.

---

## How to Run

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
gcc -o keyword_identifier lex.yy.c parser.tab.c
```

#### Step 4: Run
```bash
./keyword_identifier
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
gcc -o keyword_identifier.exe lex.yy.c parser.tab.c
```

#### Step 4: Run the Program
```powershell
.\keyword_identifier.exe
```

**Complete PowerShell Script:**
```powershell
# Run all steps together
flex lexer.l; bison -d parser.y; gcc -o keyword_identifier.exe lex.yy.c parser.tab.c; .\keyword_identifier.exe
```

---



## Input/Output Examples

### Example 1: Keywords and Identifiers
**Input:**
```
if count else myVar while x int return identifier
```

**Expected Output:**
```
Keyword: if
Identifier
Keyword: else
Identifier
Keyword: while
Identifier
Keyword: int
Keyword: return
Identifier
```

### Example 2: Mixed Input
**Input:**
```
int x;
if myCondition
while _loop
return result
```

**Expected Output:**
```
Keyword: int
Identifier
Keyword: if
Identifier
Keyword: while
Identifier
Keyword: return
Identifier
```

### Example 3: Complex Identifiers
**Input:**
```
_privateVar variable123 x_y_z __init__
```

**Expected Output:**
```
Identifier
Identifier
Identifier
Identifier
```

---

## Files
- `lexer.l` - Lexical analyzer specification
- `parser.y` - Parser specification with output rules

## Notes
- The lexer automatically skips whitespace and newlines
- All other characters are ignored
- Use `Ctrl+D` (Unix/Linux/Mac) or `Ctrl+Z` then Enter (Windows) to signal EOF
