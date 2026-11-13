;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-c-mode--turn-off-electric-state ()
	"Turn off CC Mode electric state in the current buffer."
	(c-toggle-electric-state -1)
)

(provide 'hpb-c-mode--turn-off-electric-state)
