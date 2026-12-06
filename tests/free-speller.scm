(use-modules (aspell)
             (ice-9 rdelim)
             (srfi srfi-64))

;; Resident set size in kB, or #f if /proc is not available.
(define (rss-kb)
  (false-if-exception
   (call-with-input-file "/proc/self/status"
     (lambda (port)
       (let loop ([line (read-line port)])
         (cond
          ((eof-object? line) #f)
          ((string-prefix? "VmRSS:" line)
           (string->number (cadr (string-tokenize line))))
          (else (loop (read-line port)))))))))

(define (make-and-drop-spellers n)
  (let loop ([i 0])
    (when (< i n)
      (aspell-correct? "tomorrow" (aspell-new-speller))
      (when (zero? (modulo i 50))
        (gc))
      (loop (1+ i))))
  (gc))

(test-begin "free-speller")

(test-assert "set language to en_US"
  (aspell-set-lang "en_US"))

;; Each speller holds roughly 28 kB, so 1000 leaked spellers would
;; grow the process by about 28 MB.
(unless (rss-kb)
  (test-skip 1))
(test-assert "unreferenced spellers are freed"
  (begin
    (make-and-drop-spellers 100)
    (let ([before (rss-kb)])
      (make-and-drop-spellers 1000)
      (< (- (rss-kb) before) 10000))))

(test-assert "changing language repeatedly keeps the default speller usable"
  (let loop ([i 0])
    (if (= i 20)
        (aspell-correct? "tomorrow")
        (begin
          (aspell-set-lang (if (even? i) "en_GB" "en_US"))
          (gc)
          (aspell-word "tommorow")
          (loop (1+ i))))))

(test-end "free-speller")
