;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-yaml-mode--outline-regex ()
	"Return `outline-regexp' for `yaml-mode'."

	(rx
		bol
		(* "  ")
		(opt "- ")
		(or
			(seq ?\" (* (not ?\")) ?\")
			(* (any "a-zA-Z0-9_-"))
		)
		":"
		(* " ")
		(opt
			(or
				(any ">|")
				(seq "&" (* (any "a-zA-Z0-9_-")))
			)
		)
		eol
	)
)

(provide 'hpb-yaml-mode--outline-regex)
