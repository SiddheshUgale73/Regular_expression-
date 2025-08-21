✅ What is a Regular Expression (RegEx)?
A Regular Expression (RegEx) is a pattern used to match character combinations in strings. 
Its like a powerful search tool that can check if a string contains a specific pattern, 
extract parts of a string, or replace text.

-- Basic Symbols
| Pattern | Description                         | Example Match                            |       |                          |
| ------- | ----------------------------------- | ---------------------------------------- | ----- | ------------------------ |
| `.`     | Any single character except newline | `a.c` matches `abc`, `a7c`               |       |                          |
| `^`     | Start of line                       | `^abc` matches `abc`, not `xabc`         |       |                          |
| `$`     | End of line                         | `abc$` matches `abc`, not `abcd`         |       |                          |
| `*`     | 0 or more occurrences               | `ab*c` matches `ac`, `abc`, `abbbc`      |       |                          |
| `+`     | 1 or more occurrences               | `ab+c` matches `abc`, `abbbc` (not `ac`) |       |                          |
| `?`     | 0 or 1 occurrence                   | `ab?c` matches `ac`, `abc`               |       |                          |
| \`      | \`                                  | Alternation (OR)                         | \`cat | dog`matches`cat`, `dog\` |

-- Character Sets
| Pattern       | Description          | Example Match                       |
| ------------- | -------------------- | ----------------------------------- |
| `[abc]`       | a or b or c          | Matches `a`, `b`, or `c`            |
| `[^abc]`      | Not a, b, or c       | Matches `x`, `1`, not `a`, `b`, `c` |
| `[a-z]`       | Any lowercase letter | Matches `a` to `z`                  |
| `[A-Z]`       | Any uppercase letter | Matches `A` to `Z`                  |
| `[0-9]`       | Any digit            | Matches `0` to `9`                  |
| `[a-zA-Z0-9]` | Alphanumeric         | Matches `a`, `Z`, `7`               |

-- Meta Characters (Escaped Sequences)
| Pattern | Description                         | Example Match                  |
| ------- | ----------------------------------- | ------------------------------ |
| `\d`    | Any digit (0–9)                     | Matches `5`                    |
| `\D`    | Any non-digit                       | Matches `a`, `-`, not `5`      |
| `\w`    | Word character (letter, digit, `_`) | Matches `a`, `Z`, `7`, `_`     |
| `\W`    | Non-word character                  | Matches `#`, `@`, not `a`, `1` |
| `\s`    | Whitespace (space, tab, newline)    | Matches space, tab             |
| `\S`    | Non-whitespace                      | Matches `a`, `9`, not space    |

-- Quantifiers
| Pattern | Description           | Example Match                        |
| ------- | --------------------- | ------------------------------------ |
| `{n}`   | Exactly n times       | `a{3}` matches `aaa`                 |
| `{n,}`  | At least n times      | `a{2,}` matches `aa`, `aaaa`         |
| `{n,m}` | Between n and m times | `a{2,4}` matches `aa`, `aaa`, `aaaa` |

-- Assertions (Lookaround)
| Pattern    | Description         | Example                                   |
| ---------- | ------------------- | ----------------------------------------- |
| `(?=...)`  | Positive lookahead  | `\d(?=%)` matches digit before `%`        |
| `(?!...)`  | Negative lookahead  | `\d(?!%)` matches digit not before `%`    |
| `(?<=...)` | Positive lookbehind | `(?<=\$)\d+` matches digits after `$`     |
| `(?<!...)` | Negative lookbehind | `(?<!\$)\d+` matches digits not after `$` |

-- Grouping and Capturing
| Pattern          | Description                      | Example                          |
| ---------------- | -------------------------------- | -------------------------------- |
| `(abc)`          | Capturing group                  | Captures `abc` as a group        |
| `(?:abc)`        | Non-capturing group              | Groups `abc` but doesnt capture |
| `\1`, `\2`, etc. | Backreference to captured groups | Useful in replacement            |

-- Anchors
 | Pattern | Description                            |
| ------- | -------------------------------------- |
| `\b`    | Word boundary (start or end of a word) |
| `\B`    | Not a word boundary                    |

-- Common Real-World Patterns
| Use Case                                        | Pattern                                  |
| ----------------------------------------------- | ---------------------------------------- |
| Email                                           | `^[\w.-]+@[a-zA-Z\d.-]+\.[a-zA-Z]{2,6}$` |
| Phone (10-digit)                                | `^\d{10}$`                               |
| PAN (India)                                     | `^[A-Z]{5}\d{4}[A-Z]$`                   |
| Password (min 8, at least 1 letter and 1 digit) | `^(?=.*[A-Za-z])(?=.*\d).{8,}$`          |
| Decimal number                                  | `^\d+(\.\d+)?$`                          |
| IP Address                                      | `^(\d{1,3}\.){3}\d{1,3}$`                |


--  1. Email Validation
^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$
--Matches: test.user123@gmail.com
--Invalid: user@.com, @gmail.com

--  2. Mobile Number (India - 10 digits)
^[6-9]\d{9}$
--Matches: 9876543210
--Invalid: 1234567890 (starts with 1)

-- 3. PAN Card (India)
^[A-Z]{5}[0-9]{4}[A-Z]$
--Matches: ABCDE1234F
--Invalid: abcde1234f, A1234E567F

-- 4. Date in Format DD-MM-YYYY
^(0[1-9]|[12][0-9]|3[01])-(0[1-9]|1[0-2])-\d{4}$
--Matches: 31-12-2025
--Invalid: 32-01-2025, 15/08/2025

-- 5. Strong Password (Min 8, letter, digit, special char)
^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$
--Matches: Pass@1234
--Invalid: password, pass1234 (no special char)

-- 6. Extract All Numbers From a String
\d+
--From: "Order #1234 for 5 items"
--Extracts: 1234, 5

-- 7. HTML Tag Detection
<[^>]+>
-- Matches: <div>, <a href="#">, <img src="...">

-- 8. Extract Domain from Email
@([a-zA-Z0-9.-]+)
--From: user123@gmail.com
--Captures: gmail.com

-- 9. Whitespace Cleanup (Multiple to Single Space)
\s{2,}
--Replace with: ' '
-- "This is a test" → "This is a test"

-- 10. IP Address Format
^(\d{1,3}\.){3}\d{1,3}$
--Matches: 192.168.1.1
--Invalid: 999.999.999.999 (logically invalid, but pattern matches)

-- 11. GST Number (India)
^\d{2}[A-Z]{5}\d{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$
--Matches: 22ABCDE1234F1Z5
 
-- 12. URL Matching
https?:\/\/[^\s]+
--Matches: http://example.com, https://www.site.in

-- 13. Words Starting with Capital Letter
\b[A-Z][a-z]+
-- Matches: India, Shubham, Regex

-- 14. File Extensions (.jpg, .png, .pdf)
.*\.(jpg|jpeg|png|pdf)$
-- Matches: file.jpg, doc.pdf
--Invalid: file.docx

-- 15. Time Format (HH:MM 24-hour)
^([01]\d|2[0-3]):[0-5]\d$
--Matches: 14:30, 09:45
--Invalid: 25:00, 14:99
