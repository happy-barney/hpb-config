;; -*- Mode: Emacs-Lisp -*-

(require 'smerge-mode)

;;;###autoload
(defun hpb-smerge--extend (otherpos)
	(interactive
		(list
			(if (use-region-p)
				(mark-marker)
				(prefix-numeric-value current-prefix-arg)
			)
		)
	)

	;; FIXME: If OTHERPOS is inside (or next to) another conflict
	;; or if there are conflicts between the current conflict and OTHERPOS,
	;; we end up messing up the conflict markers.  We should merge the
	;; conflicts instead!
	(let* (
		(conflict
			(condition-case err
				(hpb-smerge--conflict)
				(error
					(if (not (markerp otherpos))
						(signal (car err) (cdr err))
						(goto-char (prog1 otherpos (setq otherpos (point-marker))))
						(hpb-smerge--conflict)
					)
				)
			)
		)
		(beg (hpb-smerge--point conflict 'conflict-beginning))
		(end (copy-marker (hpb-smerge--point conflict 'conflict-end)))
		text
	)
		(when (integerp otherpos)
			(goto-char (if (>= otherpos 0) end beg))
			(setq otherpos (copy-marker (line-beginning-position (+ otherpos 1))))
		)
		(setq text
			(cond
				((<= end otherpos)
					(buffer-substring end otherpos)
				)
				((<= otherpos beg)
					(buffer-substring otherpos beg)
				)
				(t
					(user-error "The other end should be outside the conflict")
				)
			)
		)
		;; insert from the end, so earlier positions stay valid
		(dolist (
			key
			(if (<= end otherpos)
				'(conflict-lower-end conflict-base-end conflict-upper-end)
				'(conflict-lower-beginning conflict-base-beginning conflict-upper-beginning)
			)
		)
			(let (
				(position (hpb-smerge--point conflict key))
			)
				(when position
					(goto-char position)
					(insert text)
				)
			)
		)
		(delete-region (if (<= end otherpos) end beg) otherpos)
	)
)

(provide 'hpb-smerge--extend)
