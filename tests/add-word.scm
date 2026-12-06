(use-modules (aspell)
             (srfi srfi-64))

(test-begin "add-word")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

(test-eq "'zorbleflux' is not in the dictionary"
  #f
  (aspell-correct? "zorbleflux"))

(test-assert "adding 'zorbleflux' to the session succeeds"
  (aspell-add-word "zorbleflux"))

(test-assert "'zorbleflux' is then correct"
  (aspell-correct? "zorbleflux"))

(test-eq "a word added to one speller is not added to another"
  #f
  (aspell-correct? "zorbleflux" (aspell-new-speller)))

(test-error "adding an invalid word raises an error"
  #t
  (aspell-add-word "foo bar"))

(test-end "add-word")
