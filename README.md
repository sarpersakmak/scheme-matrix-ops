# scheme-matrix-ops

A lightweight functional library for matrix operations implemented in **Racket/Scheme**, designed for image processing use cases where matrices represent 2D pixel data.

---

## Overview

Digital images are internally represented as 2D matrices. This project implements core matrix operations using a purely functional approach in Scheme — no loops, no mutation, just clean recursive thinking with `map` and `foldl`.

---

## Features

| Function | Description | Example Output |
|----------|-------------|----------------|
| `row-max` | Returns the maximum value of each row | `(3 4 3)` |
| `row-avg` | Returns the average value of each row | `(2.0 3.33 2.0)` |
| `norm-inf` | Returns the infinite norm (max absolute row sum) | `10` |

---

## Example

```scheme
(define M
  '( (1 2 3)
     (3 3 4)
     (3 2 1) ))

(row-max  M)  ; => (3 4 3)
(row-avg  M)  ; => (2.0 3.3333333333333335 2.0)
(norm-inf M)  ; => 10
```

---

## How It Works

### `row-max`
Applies a fold-based max finder across each row using `map`, returning the peak value per row.

### `row-avg`
Computes the arithmetic mean of each row. Uses Scheme's exact rational arithmetic internally, then converts to decimal via `exact->inexact`.

### `norm-inf`
Implements the infinite matrix norm:

$$\| M \|_\infty = \max_{1 \le i \le n} \sum_{j=1}^{n} |M_{ij}|$$

Computes the absolute row sum for each row, then returns the maximum.

---

## Getting Started

### Requirements
- [Racket](https://download.racket-lang.org/) (v8.0 or later)

### Run

1. Open `matrix_ops.rkt` in **DrRacket**
2. Press the **Run** button (or `Ctrl+R`)
3. Results will appear in the output console

---

## Project Structure

```
scheme-matrix-ops/
│
├── matrix_ops.rkt   # Core implementation
└── README.md        # This file
```

---

## Language & Paradigm

- **Language:** Racket (Scheme dialect)
- **Paradigm:** Functional — no side effects, no mutation
- **Key built-ins used:** `map`, `foldl`, `abs`, `exact->inexact`

---

## License

MIT — free to use and modify.
