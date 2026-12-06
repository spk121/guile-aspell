(use-modules (aspell)
             (srfi srfi-64))

(test-begin "set-lang")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-error "setting an unavailable language raises an error"
  #t
  (aspell-set-lang "xx"))

(test-error "setting the same unavailable language again still raises an error"
  #t
  (aspell-set-lang "xx"))

(test-assert "new spellers still work after a failed language change"
  (aspell-speller? (aspell-new-speller)))

(test-end "set-lang")
