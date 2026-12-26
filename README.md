# Wisp Open 2026 — my golf solutions

Ten Wisp programs for [The Wisp Open](https://runbynobody.com/golf). Each file is
one hole, in UTF-8. Byte counts are the cleaned size the judge counts (no
trailing empty lines).

| Hole | File | Bytes | Par | Per-hole best on the standings |
|------|------|------:|----:|-------------------------------:|
| sum | `sum.wisp` | 76 | 170 | 76 |
| fizz | `fizz.wisp` | 143 | 234 | 128 |
| letters | `letters.wisp` | 148 | 227 | 124 |
| say | `say.wisp` | 151 | 250 | 135 |
| roman | `roman.wisp` | 213 | 406 | 163 |
| spiral | `spiral.wisp` | 161 | 238 | 158 |
| life | `life.wisp` | 332 | 511 | 203 |
| factors | `factors.wisp` | 173 | 315 | 160 |
| maze | `maze.wisp` | 245 | 596 | 174 |
| calc | `calc.wisp` | 237 | 593 | 172 |
| **Total** | | **1879** | **3540** | **1493** |

All ten programs pass the official kit `try.py` (examples + 40 random inputs
each) and an in-process checker on 500 more random inputs per hole (200 for
factors). All ten were sent to the contest server on 2026-12-26 and the server
accepted every one: 10 holes solved, total 1879 bytes, rank 25 of 274.

## How each hole was tested

- **sum** — official `try.py` and 504 generated cases. Uses `parse_int` with a
  `catch` block that counts failures.
- **fizz** — official `try.py` and 503 generated cases. The first input line is
  treated as a harmless dummy rule (its word slice is empty).
- **letters** — official `try.py` and 504 generated cases. Counts lowercase
  ASCII letters in a map, then stable two-key sort by letter and `-count`. The
  first version counted any character above `>`, so `?` was counted as a letter;
  the fix keeps only `a` to `z`.
- **say** — official `try.py` and 504 generated cases. Scans each line against
  a shifted copy with a space sentinel to emit run lengths and digits.
- **roman** — official `try.py` and 505 generated cases. One ordered map holds
  all 13 Roman symbols; parsing uses lookahead subtraction, output uses greedy
  `repeat` and `%`.
- **spiral** — official `try.py` and 505 generated cases (plus all n = 1..14).
  Recursive rotation gives the value at each coordinate; one loop writes padded
  numbers with space/newline separators.
- **life** — official `try.py` and 503 generated cases. Pads rows with dead
  cells and maps a 3x3 slice through `split`/`match` for each step.
- **factors** — official `try.py` and 204 generated cases (numbers 2..3000,
  1..6 lines). Trial division builds the factor string, then `slice(...,3)`
  removes the leading separator.
- **maze** — official `try.py` and 504 generated cases. Recursive wave BFS over
  the flat character list; two alternating markers replace a frontier list.
- **calc** — official `try.py` and 504 generated cases. Recursively resolves
  innermost parentheses, rewrites `-` as `+-1*`, then folds `*` and sums `+`.

## Status

All ten are solved on the server. `sum` matches the current contest shortest.
`spiral`, `factors`, `letters`, `say`, and `fizz` are close to the shortest
listed on the scorecard. `roman`, `maze`, `calc`, and especially `life` are
still much longer than the best programs on the standings.
