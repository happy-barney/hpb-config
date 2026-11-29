;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-hook--cperl-mode ()
	(interactive)

	(hpb-outline--configure-hook)

	(hpb-hook--load-local-config)
)

