#lang racket

(provide reduce-numeric-list)

;; Add the absolute value of every negative number, the reciprocal of every
;; positive number, and one for every zero.
(define (reduce-numeric-list values)
  (if (null? values)
      0
      (let ([value (car values)])
        (+ (cond
             [(negative? value) (abs value)]
             [(positive? value) (/ 1.0 value)]
             [else 1])
           (reduce-numeric-list (cdr values))))))

(module+ test
  (require rackunit)
  (check-equal? (reduce-numeric-list '()) 0)
  (check-= (reduce-numeric-list '(0 2 -4)) 5.5 0.000001)
  (check-= (reduce-numeric-list '(-2 4 0)) 3.25 0.000001))
