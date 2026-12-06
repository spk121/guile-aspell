(use-modules (aspell)
             (srfi srfi-64))

(define check-result->boolean (@@ (aspell) check-result->boolean))

(test-begin "correct")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-eq "a check result of 1 means correct"
  #t
  (check-result->boolean 1 (aspell-new-speller)))

(test-eq "a check result of 0 means incorrect"
  #f
  (check-result->boolean 0 (aspell-new-speller)))

(test-error "a check result of -1 (error) raises an error"
  #t
  (check-result->boolean -1 (aspell-new-speller)))

(test-eq "'aspell-correct?' rejects 'tommorow'"
  #f
  (aspell-correct? "tommorow"))

(test-end "correct")
