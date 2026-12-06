(use-modules (aspell)
             (srfi srfi-64))

(define suggestion-enumeration (@@ (aspell) suggestion-enumeration))
(define enumeration-next (@@ (aspell) aspell-string-enumeration-next))

(test-begin "speller-lifetime")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

;; The guardian returns the speller once it is no longer reachable.
(define guardian (make-guardian))

(define (make-enumeration)
  (let ([speller (aspell-new-speller)])
    (guardian speller)
    (suggestion-enumeration speller "tommorow")))

(define elements (make-enumeration))
(gc) (gc) (gc)

(test-eq "a speller stays reachable while its suggestions are enumerated"
  #f
  (guardian))

(test-equal "the enumeration still reads valid suggestions"
  "tomorrow"
  (enumeration-next elements))

(test-assert "'aspell-word' with a temporary speller survives garbage collection"
  (let loop ([i 0])
    (if (= i 200)
        #t
        (and (member "tomorrow" (aspell-word "tommorow" (aspell-new-speller)))
             (begin
               (when (zero? (modulo i 20))
                 (gc))
               (loop (1+ i)))))))

(test-end "speller-lifetime")
