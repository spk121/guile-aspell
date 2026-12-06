(use-modules (srfi srfi-64))

;; Make aspell's default language one with no dictionary.
(setenv "LC_ALL" "zz_ZZ")
(setenv "LC_MESSAGES" "zz_ZZ")
(setenv "LANG" "zz_ZZ")

(test-begin "load-without-dictionary")

(test-assert "the module loads when the default language has no dictionary"
  (begin
    (resolve-module '(aspell))
    #t))

(test-error "selecting the unavailable default language raises an error"
  #t
  ((module-ref (resolve-interface '(aspell)) 'aspell-set-lang) "zz_ZZ"))

(test-error "selecting it again still raises an error"
  #t
  ((module-ref (resolve-interface '(aspell)) 'aspell-set-lang) "zz_ZZ"))

(test-assert "a language with a dictionary can then be selected"
  ((module-ref (resolve-interface '(aspell)) 'aspell-set-lang) "en_US"))

(test-assert "the default speller then works"
  ((module-ref (resolve-interface '(aspell)) 'aspell-correct?) "tomorrow"))

(test-end "load-without-dictionary")
