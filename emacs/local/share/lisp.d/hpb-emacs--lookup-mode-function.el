;; -*- Mode: Emacs-Lisp -*-

(require 'seq)
(require 'subr-x)

;;;###autoload
(defun hpb-emacs--lookup-mode-function (string &rest objects)
	"Return the first bound function named by STRING for the current `major-mode'.
STRING and OBJECTS are used as in `format'.  The mode name is inserted as
the first argument, so STRING is expected to contain `%s' for it.
Mode name is tried in these variants (for `yaml-mode'):
`yaml-mode', `yaml' (without `-mode' suffix), `yaml-mode-mode'
(with additional `-mode' suffix).
Return nil when no such function exists."

	(let* (
		(name (symbol-name major-mode))
		(base (string-remove-suffix "-mode" name))
	)
		(seq-some
			(lambda (variant)
				(let (
					(function (intern-soft (apply #'format string variant objects)))
				)
					(and function (fboundp function) function)
				)
			)
			(list name base (concat name "-mode"))
		)
	)
)

(provide 'hpb-emacs--lookup-mode-function)
