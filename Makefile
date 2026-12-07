CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -O2
LDLIBS  = -pthread

sudoku: sudoku.c
	$(CC) $(CFLAGS) -o $@ $< $(LDLIBS)

# Runs the validator on every sample puzzle and checks the exit code.
test: sudoku
	@./sudoku > /dev/null && echo "PASS built-in grid"
	@./sudoku puzzles/valid.txt > /dev/null && echo "PASS puzzles/valid.txt"
	@for f in puzzles/invalid-*.txt; do \
		if ./sudoku $$f > /dev/null; then echo "FAIL $$f (reported valid)"; exit 1; \
		else echo "PASS $$f"; fi; \
	done

clean:
	rm -f sudoku

.PHONY: test clean
