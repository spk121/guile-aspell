(use-modules (aspell)
             (srfi srfi-64))

(define speller-suggest (@@ (aspell) aspell-speller-suggest))
(define word-list-elements (@@ (aspell) aspell-word-list-elements))
(define enumeration-next (@@ (aspell) aspell-string-enumeration-next))

(test-begin "enumeration")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-eq "the end of an enumeration is #f, not an empty string"
  #f
  (let* ([speller (aspell-new-speller)]
         [elements (word-list-elements (speller-suggest speller "tommorow"))])
    ;; Bounded, so that an enumeration that never ends fails instead
    ;; of hanging.
    (let loop ([word (enumeration-next elements)] [n 0])
      (if (and (string? word) (< n 1000))
          (loop (enumeration-next elements) (1+ n))
          word))))

(test-end "enumeration")
