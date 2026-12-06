(use-modules (aspell)
             (srfi srfi-64))

(define config (@@ (aspell) *spell-config*))
(define config-replace (@@ (aspell) aspell-config-replace))

(define (error-message thunk)
  (catch #t
    (lambda () (thunk) #f)
    (lambda (key subr fmt args . rest)
      (apply format #f fmt args))))

(test-begin "new-speller-error")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-assert "a failed aspell-new-speller still reports aspell's message"
  (begin
    (config-replace config "lang" "xx")
    (let ([msg (error-message aspell-new-speller)])
      (config-replace config "lang" "en_US")
      (and msg (string-contains msg "\"xx\"")))))

(test-assert "a failed aspell-set-lang still reports aspell's message"
  (let ([msg (error-message (lambda () (aspell-set-lang "xx")))])
    (and msg (string-contains msg "\"xx\""))))

(test-assert "repeated failures do not crash"
  (let loop ([i 0])
    (if (= i 200)
        #t
        (begin
          (error-message (lambda () (aspell-set-lang "xx")))
          (loop (1+ i))))))

(test-assert "the default speller still works"
  (aspell-correct? "tomorrow"))

(test-end "new-speller-error")
