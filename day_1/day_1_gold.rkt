#lang racket

(define (take3 xs) (take xs 3))
(define (multiply xs) (foldl * 1 xs))
(define (sort-by-fewest h)
  (sort (hash->list h) < #:key cdr))
(define (read-numbers in)
  (for/list ([line (in-lines in)])
    (string->number line)))


(define numbers
  (call-with-input-file "input.txt" read-numbers))
(define counts (make-hash))

(for ([n numbers])
  (hash-update! counts n add1 0))

(define top3
  (map car (take3 (sort-by-fewest counts))))

(display (multiply top3))
