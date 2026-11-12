;; -*- Mode: Emacs-Lisp -*-

(require 'cl-lib)
(require 'smerge-mode)

;;;###autoload
(defun hpb-smerge--extend (otherpos)
	"Extend the conflict at point up to OTHERPOS.
Text between the conflict and OTHERPOS is copied to the upper, the base and
the lower version of the conflict and removed from its original place.
OTHERPOS is a marker (region) or a number of lines, negative for lines
before the conflict.  A conflict found on the way is merged into the current
one (its versions are appended to the matching versions of the current
conflict) and removed, even when OTHERPOS lies inside of it."
	(interactive
		(list
			(if (use-region-p)
				(mark-marker)
				(prefix-numeric-value current-prefix-arg)
			)
		)
	)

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
	)
		(when (integerp otherpos)
			(goto-char (if (>= otherpos 0) end beg))
			(setq otherpos (copy-marker (line-beginning-position (+ otherpos 1))))
		)
		(unless (or (<= end otherpos) (<= otherpos beg))
			(user-error "The other end should be outside the conflict")
		)

		;; walk from the conflict towards OTHERPOS, collect text for each version
		(let (
			(down (<= end otherpos))
			(pos  (if (<= end otherpos) end beg))
			(texts (list "" "" ""))
		)
			(while (if down (< pos otherpos) (> pos otherpos))
				(let* (
					(other
						(save-excursion
							(goto-char pos)
							(unless down (forward-line -1))
							(when (if down (hpb-smerge--conflict-beginning-line-p) (hpb-smerge--conflict-end-line-p))
								(hpb-smerge--conflict)
							)
						)
					)
					(next
						(if other
							(hpb-smerge--point other (if down 'conflict-end 'conflict-beginning))
							(save-excursion
								(goto-char pos)
								(forward-line (if down 1 -1))
								(if down (min (point) otherpos) (max (point) otherpos))
							)
						)
					)
					(parts
						(cond
							((null other)
								(let (
									(chunk (buffer-substring (min pos next) (max pos next)))
								)
									(list chunk chunk chunk)
								)
							)
							(t
								(list
									(hpb-smerge--text other 'upper)
									(hpb-smerge--text other 'base)
									(hpb-smerge--text other 'lower)
								)
							)
						)
					)
				)
					(setq texts
						(cl-mapcar
							(lambda (text part)
								(if down (concat text part) (concat part text))
							)
							texts
							parts
						)
					)
					(setq pos next)
				)
			)

			;; markers keep their place when text is inserted before them
			(let (
				(insert-upper (nth 0 texts))
				(insert-base  (nth 1 texts))
				(insert-lower (nth 2 texts))
				(insert-upper-at (copy-marker (hpb-smerge--point conflict (if down 'conflict-upper-end 'conflict-upper-beginning))))
				(insert-base-at
					(let (
						(position (hpb-smerge--point conflict (if down 'conflict-base-end 'conflict-base-beginning)))
					)
						(when position (copy-marker position))
					)
				)
				(insert-lower-at (copy-marker (hpb-smerge--point conflict (if down 'conflict-lower-end 'conflict-lower-beginning))))
				(remove-from (copy-marker (if down end pos)))
				(remove-to   (copy-marker (if down pos beg)))
			)
				(goto-char insert-upper-at)
				(insert insert-upper)
				(when insert-base-at
					(goto-char insert-base-at)
					(insert insert-base)
				)
				(goto-char insert-lower-at)
				(insert insert-lower)
				(delete-region remove-from remove-to)
			)
		)
	)
)

(provide 'hpb-smerge--extend)
