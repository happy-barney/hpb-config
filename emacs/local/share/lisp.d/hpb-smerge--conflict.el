;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-smerge--conflict ()
	"Return positions of the conflict at point as an alist.
Calls `smerge-match-conflict', so it signals an error when point is not
inside a conflict.  Keys are `conflict-beginning', `conflict-end' and
`conflict-upper-beginning', `conflict-upper-end', `conflict-base-beginning',
`conflict-base-end', `conflict-lower-beginning', `conflict-lower-end'.
Base positions are nil when the conflict has no base (not a diff3 conflict).
Use `hpb-smerge--point' to read a position."

	(smerge-match-conflict)
	(list
		(cons 'conflict-beginning       (match-beginning 0))
		(cons 'conflict-end             (match-end       0))
		(cons 'conflict-upper-beginning (match-beginning 1))
		(cons 'conflict-upper-end       (match-end       1))
		(cons 'conflict-base-beginning  (match-beginning 2))
		(cons 'conflict-base-end        (match-end       2))
		(cons 'conflict-lower-beginning (match-beginning 3))
		(cons 'conflict-lower-end       (match-end       3))
	)
)

(provide 'hpb-smerge--conflict)
