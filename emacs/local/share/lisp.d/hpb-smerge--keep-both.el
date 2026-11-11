;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-smerge--keep-both ()
	"Keep the upper and the lower version of the conflict, drop the base.
Unlike `smerge-keep-all' it does not keep the base version of a diff3 conflict."
	(interactive)

	(let (
		(conflict (hpb-smerge--conflict))
	)
		(smerge-remove-props
			(hpb-smerge--point conflict 'conflict-beginning)
			(hpb-smerge--point conflict 'conflict-end)
		)
		;; delete from the end, so earlier positions stay valid
		(delete-region
			(hpb-smerge--point conflict 'conflict-lower-end)
			(hpb-smerge--point conflict 'conflict-end)
		)
		(delete-region
			(hpb-smerge--point conflict 'conflict-upper-end)
			(hpb-smerge--point conflict 'conflict-lower-beginning)
		)
		(delete-region
			(hpb-smerge--point conflict 'conflict-beginning)
			(hpb-smerge--point conflict 'conflict-upper-beginning)
		)
		(smerge-auto-leave)
	)
)

(provide 'hpb-smerge--keep-both)
