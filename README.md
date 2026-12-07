# Multithreaded Sudoku Validator

A C program that checks whether a completed 9×9 Sudoku grid is valid, using **27 POSIX threads** working in parallel:

| Threads | Each one checks |
|---|---|
| 9 | one row |
| 9 | one column |
| 9 | one 3×3 box |

Each thread records its result in a shared array, `validThread[27]`. Every thread writes to its own slot, so no locking is needed. The main thread joins all 27 workers and reports the grid as valid only if every check passed.

## Build and run

Requires `gcc` (or any C11 compiler) and pthreads (Linux or macOS).

```sh
make                        # builds ./sudoku
./sudoku                    # checks the built-in sample grid
./sudoku puzzles/valid.txt  # checks a grid from a file
make test                   # runs every sample puzzle
```

A puzzle file holds 81 numbers separated by whitespace, usually 9 lines of 9:

```
6 2 4 5 3 9 1 8 7
5 1 9 7 2 8 6 3 4
...
```

### Exit codes

| Code | Meaning |
|---|---|
| `0` | Grid is valid |
| `1` | Grid is invalid |
| `2` | Bad usage or unreadable file |

This makes the program easy to use in scripts, for example `./sudoku grid.txt && echo ok`.

## Sample puzzles

| File | Expected |
|---|---|
| `puzzles/valid.txt` | valid |
| `puzzles/invalid-column.txt` | invalid: two cells swapped, so rows stay valid but columns and boxes break |
| `puzzles/invalid-out-of-range.txt` | invalid: contains a `0` |
| `puzzles/invalid-too-big.txt` | invalid: contains a `10` |

## Concepts shown

- Creating and joining threads with `pthread_create` / `pthread_join`
- Passing per-thread arguments through a heap-allocated struct
- Avoiding data races by giving each thread its own output slot, instead of using a mutex
