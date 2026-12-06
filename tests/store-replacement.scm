(use-modules (aspell)
             (srfi srfi-64))

(define check-store-replacement-result
  (@@ (aspell) check-store-replacement-result))

(test-begin "store-replacement")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-error "a result of -1 (error) raises an error"
  #t
  (check-store-replacement-result -1 (aspell-new-speller)))

(test-assert "any other result is success"
  (begin
    (check-store-replacement-result 0 (aspell-new-speller))
    (check-store-replacement-result 1 (aspell-new-speller))
    #t))

(test-assert "storing a valid replacement succeeds"
  (begin
    (aspell-store-replacement "tommorow" "tomorrow")
    #t))

(test-end "store-replacement")
