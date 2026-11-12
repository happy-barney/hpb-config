;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-typescript--outline-regex ()
	"Return the `outline-regexp' for `typescript-mode'.
Group 1 captures leading whitespace, group 2 captures first token
of the line (identifier or one of `[', `}', `)', `;')."

	(rx
		bol
		(group (* (any " \t")))
		(group (or
			(+ (any "a-zA-Z_"))
			(any "[});")
		))
	)
)

(provide 'hpb-typescript--outline-regex)
