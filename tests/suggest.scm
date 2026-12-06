(use-modules (aspell)
             (system foreign)
             (srfi srfi-64))

(define suggest-result->word-list (@@ (aspell) suggest-result->word-list))

(test-begin "suggest")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-error "a NULL suggestion list raises an error instead of crashing"
  #t
  (suggest-result->word-list %null-pointer (aspell-new-speller)))

(test-assert "'aspell-word' still returns suggestions"
  (member "tomorrow" (aspell-word "tommorow")))

(test-end "suggest")
