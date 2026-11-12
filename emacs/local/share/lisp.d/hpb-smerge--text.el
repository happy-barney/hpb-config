;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-smerge--text (conflict side)
	"Return the text of SIDE of CONFLICT.
CONFLICT is a value returned by `hpb-smerge--conflict'.
SIDE is one of the symbols `upper', `base' or `lower'.
Return nil for the base of a conflict without a base."

	(let (
		(beginning (hpb-smerge--point conflict (intern (format "conflict-%s-beginning" side))))
		(end       (hpb-smerge--point conflict (intern (format "conflict-%s-end"       side))))
	)
		(when beginning
			(buffer-substring beginning end)
		)
	)
)

(provide 'hpb-smerge--text)
