(use-modules (aspell)
             (srfi srfi-64))

(define speller-suggest (@@ (aspell) aspell-speller-suggest))
(define word-list-elements (@@ (aspell) aspell-word-list-elements))
(define enumeration-next (@@ (aspell) aspell-string-enumeration-next))

;; The suggestions in the order libaspell gives them.
(define (raw-suggestions speller word)
  (let ([elements (word-list-elements (speller-suggest speller word))])
    (let loop ([w (enumeration-next elements)] [acc '()])
      (if w
          (loop (enumeration-next elements) (append acc (list w)))
          acc))))

(test-begin "word-order")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-assert "'aspell-word' keeps libaspell's order"
  (let ([speller (aspell-new-speller)])
    (equal? (raw-suggestions speller "tommorow")
            (aspell-word "tommorow" speller))))

(test-equal "the best suggestion comes first"
  "tomorrow"
  (car (aspell-word "tommorow")))

(test-end "word-order")
