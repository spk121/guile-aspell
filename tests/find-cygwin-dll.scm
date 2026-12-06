(use-modules (aspell)
             (srfi srfi-64))

(define find-cygwin-dll (@@ (aspell) find-cygwin-dll))

;; Number of open file descriptors, or #f if /proc is not available.
(define (open-fd-count)
  (false-if-exception
   (let ([dir (opendir "/proc/self/fd")])
     (let loop ([entry (readdir dir)] [n 0])
       (if (eof-object? entry)
           (begin (closedir dir) n)
           (loop (readdir dir) (1+ n)))))))

;; find-cygwin-dll searches /usr/bin, which native Windows does not
;; have.
(define have-usr-bin? (file-is-directory? "/usr/bin"))

(test-begin "find-cygwin-dll")

(unless have-usr-bin?
  (test-skip 1))
(test-equal "an unknown prefix falls back to the unversioned dll name"
  "no-such-library-prefix.dll"
  (find-cygwin-dll "no-such-library-prefix"))

(unless (and (open-fd-count) have-usr-bin?)
  (test-skip 1))
(test-equal "the directory stream is closed"
  (open-fd-count)
  (begin
    (find-cygwin-dll "no-such-library-prefix")
    (find-cygwin-dll "no-such-library-prefix")
    (find-cygwin-dll "no-such-library-prefix")
    (open-fd-count)))

(test-end "find-cygwin-dll")
