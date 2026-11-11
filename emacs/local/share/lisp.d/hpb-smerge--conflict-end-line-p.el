;; -*- Mode: Emacs-Lisp -*-

(require 'smerge-mode)

;;;###autoload
(defun hpb-smerge--conflict-end-line-p ()
	"Return non-nil when the current line is the conflict end (`>>>>>>>') marker."

	(save-excursion
		(forward-line 0)
		(looking-at-p smerge-end-re)
	)
)

(provide 'hpb-smerge--conflict-end-line-p)
