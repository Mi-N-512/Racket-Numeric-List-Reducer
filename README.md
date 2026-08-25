# Racket Numeric List Reducer

A recursive Racket function that reduces a list of numbers to one total. Negative values contribute their absolute value, positive values contribute their reciprocal, and zeros contribute `1`.

## Requirements

Racket.

## Run

```sh
racket -e '(require "numeric_list_reducer.rkt") (displayln (reduce-numeric-list (quote (0 2 -4))))'
```

The example prints `5.5` (`1 + 1/2 + 4`).

Run the embedded tests with:

```sh
raco test numeric_list_reducer.rkt
```
