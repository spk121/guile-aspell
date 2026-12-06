(use-modules (aspell)
             (srfi srfi-64))

(test-begin "docstrings")

(test-assert "'aspell-speller?' documents its parameter by name"
  (string-contains (procedure-documentation aspell-speller?) "`sci'"))

(test-assert "'aspell-correct?' does not claim to make a suggestion"
  (not (string-contains (procedure-documentation aspell-correct?)
                        "suggestion")))

(test-end "docstrings")
