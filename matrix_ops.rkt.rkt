#lang scheme

; Title      : CMPE326-HW3_14008175400SarperSakmak.rkt
; Author     : Sarper Sakmak
; ID         : 14008175400
; Course     : CMPE326 Concepts of Programming Languages
; Homework   : Homework 3 - Image Processing
; Description:
;   - This assignment implements matrix operations in Scheme.
;   - A matrix is represented as a list of lists.
;   - Three main functions are implemented:
;       (1) row-max  : returns the maximum element of each row as a list
;       (2) row-avg  : returns the average of each row as a list (decimal)
;       (3) norm-inf : returns the infinite norm of a square n×n matrix
;
;   - Example matrix M used in the homework:
;       (define M '( (1 2 3) (3 3 4) (3 2 1) ))
;       (row-max  M) => (3 4 3)
;       (row-avg  M) => (2.0 3.3333333333333335 2.0)
;       (norm-inf M) => 10
 

; STEP 1: Define the example matrix M for testing purposes.
;   - M is a 3x3 matrix represented as a list of lists.
;   - Each inner list represents one row of the matrix.


(define M
  '( (1 2 3)
     (3 3 4)
     (3 2 1) ))


; STEP 2: Helper function "list-max"
;   - Purpose  : Finds the maximum value in a flat list of numbers.
;   - Parameter: lst - a non-empty list of numbers
;   - Returns  : the single maximum number in the list
;   - Strategy : Use foldl to accumulate the running maximum, starting from the first element of the list.


(define (list-max lst)
  ; Start with the first element as the initial max candidate.
  ; For each subsequent element, keep whichever is larger.
  (foldl (lambda (x current-max)
           (if (> x current-max) x current-max))  ; if x is larger, replace max
         (car lst)   ; initial value: first element of the list
         (cdr lst))) ; iterate over the rest of the list


; STEP 3: Helper function "list-sum"
;   - Purpose  : Computes the sum of all elements in a flat list.
;   - Parameter: lst - a list of numbers (can be empty)
;   - Returns  : the total sum as a number
;   - Strategy : Use foldl to accumulate the running total, starting from 0.

(define (list-sum lst)
  ; Start from 0 and add each element one by one.
  (foldl (lambda (x acc)
           (+ acc x))  ; add current element to accumulator
         0    ; initial sum is 0
         lst)) ; iterate over all elements


; STEP 4: Helper function "list-avg"
;   - Purpose  : Computes the arithmetic average of a flat list.
;   - Parameter: lst - a non-empty list of numbers
;   - Returns  : the average as a decimal (inexact) number.
;                exact->inexact converts the result so that
;                e.g. 10/3 becomes 3.333... as expected by the homework.
;   - Strategy : Divide the total sum by the number of elements,
;                then convert to decimal using exact->inexact.


(define (list-avg lst)
  ; Divide sum by count, then convert to decimal for display.
  (exact->inexact
   (/ (list-sum lst)   ; numerator: total sum of the list
      (length lst))))  ; denominator: number of elements in the list


; STEP 5: Helper function "list-abs-sum"
;   - Purpose  : Computes the sum of absolute values of all elements
;                in a flat list. This is needed for norm-inf.
;   - Parameter: lst - a list of numbers
;   - Returns  : the sum of |x| for each x in lst
;   - Strategy : Use foldl with abs applied to each element before adding.

(define (list-abs-sum lst)
  ; Start from 0, and for each element add its absolute value.
  (foldl (lambda (x acc)
           (+ acc (abs x)))  ; add |x| to the running total
         0    ; initial sum is 0
         lst)) ; iterate over all elements


; STEP 6: Main function "row-max"
;   - Purpose  : Computes the maximum element of each row in a matrix.
;   - Parameter: matrix - a list of lists of numbers
;   - Returns  : a list where each element is the max of the corresponding row in the input matrix.
;   - Example  : (row-max '((1 2 3)(3 3 4)(3 2 1))) => (3 4 3)
;   - Strategy : Use map to apply list-max to every row.


(define (row-max matrix)
  ; Apply list-max to each row of the matrix.
  ; map processes every inner list (row) and returns a list of maximums.
  (map list-max matrix))


; STEP 7: Main function "row-avg"
;   - Purpose  : Computes the average of each row in a matrix.
;   - Parameter: matrix - a list of lists of numbers
;   - Returns  : a list where each element is the decimal average
;                of the corresponding row in the input matrix.
;   - Example  : (row-avg '((1 2 3)(3 3 4)(3 2 1))) => (2.0 3.333... 2.0)
;   - Strategy : Use map to apply list-avg to every row.

(define (row-avg matrix)
  ; Apply list-avg to each row of the matrix.
  ; map processes every inner list (row) and returns a list of averages.
  (map list-avg matrix))


; STEP 8: Main function "norm-inf"
;   - Purpose  : Computes the infinite norm of a square n×n matrix.
;   - Parameter: matrix - a square list of lists of numbers
;   - Returns  : a single number, the maximum absolute row sum.
;   - Formula  : ||M||_inf = max over all rows i of (sum of |M_ij| for all j)
;   - Example  : (norm-inf '((1 2 3)(3 3 4)(3 2 1))) => 10
;                Row sums: |1|+|2|+|3|=6, |3|+|3|+|4|=10, |3|+|2|+|1|=6
;                Maximum = 10
;   - Strategy :
;       STEP 8a: Compute the absolute row sum for every row using map.
;       STEP 8b: Find the maximum among all row sums using list-max.


(define (norm-inf matrix)
  ; STEP 8a: Compute the absolute sum of each row.
  ;   - map applies list-abs-sum to every row, producing a list of row sums.
  (let ((row-sums (map list-abs-sum matrix)))
    ; STEP 8b: Find and return the maximum value among all row sums.
    ;   - list-max picks the largest value from the row-sums list.
    (list-max row-sums)))


; STEP 9: Test all three functions with the example matrix M.
;   - Expected results:
;       row-max  => (3 4 3)
;       row-avg  => (2.0 3.3333333333333335 2.0)
;       norm-inf => 10


(display "row-max result  : ") (display (row-max  M)) (newline)
(display "row-avg result  : ") (display (row-avg  M)) (newline)
(display "norm-inf result : ") (display (norm-inf M)) (newline)