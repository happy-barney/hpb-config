;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-sh--outline-regex ()
	(rx
		bol
		(group (* (any " \t")))        ; indentation
		(group (not (any " \t\n#")))   ; next significant character
	)
)

(provide 'hpb-sh--outline-regex)
