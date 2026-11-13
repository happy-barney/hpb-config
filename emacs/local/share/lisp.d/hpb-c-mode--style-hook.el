;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-c-mode--style-hook ()
	"Use CC Mode style \"hpb-c--style\" in the current buffer."
	(c-set-style (hpb-c-mode--style))
)

(provide 'hpb-c-mode--style-hook)
