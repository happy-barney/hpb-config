;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-smerge--point (conflict key)
	"Return position KEY from CONFLICT.
CONFLICT is a value returned by `hpb-smerge--conflict'.
Signal an error when KEY is not a recognised symbol.
Return nil for a base position of a conflict without a base."

	(let (
		(entry (assq key conflict))
	)
		(unless entry
			(error "Unknown conflict position: %S" key)
		)
		(cdr entry)
	)
)

(provide 'hpb-smerge--point)
