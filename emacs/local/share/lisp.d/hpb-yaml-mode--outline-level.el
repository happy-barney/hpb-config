;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-yaml-mode--outline-level ()
	"Return the outline level of the current line for `yaml-mode'."

	(1+ (current-indentation))
)

(provide 'hpb-yaml-mode--outline-level)
