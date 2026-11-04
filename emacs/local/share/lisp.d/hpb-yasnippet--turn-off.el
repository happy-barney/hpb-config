;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-yasnippet--turn-off ()
	"Turn off `yas-minor-mode' in the current buffer."

	(interactive)
	(yas-minor-mode -1)
)

(provide 'hpb-yasnippet--turn-off)
