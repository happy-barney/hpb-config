;; -*- Mode: Emacs-Lisp -*-

(require 'smerge-mode)

;;;###autoload
(defun hpb-smerge--conflict-beginning-line-p ()
	"Return non-nil when the current line is the conflict beginning (`<<<<<<<') marker."

	(save-excursion
		(forward-line 0)
		(looking-at-p smerge-begin-re)
	)
)

(provide 'hpb-smerge--conflict-beginning-line-p)
