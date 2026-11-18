;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defmacro hpb-keymap--define (name docstring &rest args)
	"Define sparse keymap variable NAME with DOCSTRING.
NAME is a symbol, quote is optional.
ARGS is a plist, supported keys:

  :bind  list of (kbd-param . definition)

See also `hpb-keymap--sparse-map', `hpb-keymap--define-key'."

	(declare (indent 2) (doc-string 2))

	(let (
		(name    (if (memq (car-safe name) '(quote \`)) (cadr name) name))
		(key-map (make-symbol "key-map"))
		)
		`(defvar ,name
			(let ( (,key-map (make-sparse-keymap)) )
				,@(mapcar
					(lambda (def) `(define-key ,key-map (kbd ,(car def)) ,(cdr def)))
					(plist-get args :bind)
				)
				,key-map
			)
			,docstring
		)
	)
)

(provide 'hpb-keymap--define)
