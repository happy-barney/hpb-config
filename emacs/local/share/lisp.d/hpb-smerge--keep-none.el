;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-smerge--keep-none ()
	"Drop the whole conflict: the upper, the base and the lower version."
	(interactive)

	(let (
		(conflict (hpb-smerge--conflict))
	)
		(smerge-remove-props
			(hpb-smerge--point conflict 'conflict-beginning)
			(hpb-smerge--point conflict 'conflict-end)
		)
		(delete-region
			(hpb-smerge--point conflict 'conflict-beginning)
			(hpb-smerge--point conflict 'conflict-end)
		)
		(smerge-auto-leave)
	)
)

(provide 'hpb-smerge--keep-none)
