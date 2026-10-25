;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-outline--configure-hook ()
	"Configure `outline-minor-mode' for the current major mode.
Looks for function `hpb-MODE--outline-regex' (see
`hpb-emacs--lookup-mode-function', for `yaml-mode' it tries
`hpb-yaml-mode--outline-regex', `hpb-yaml--outline-regex' and
`hpb-yaml-mode-mode--outline-regex'), which returns `outline-regexp'.
When it exists, set `outline-regexp' (buffer local) and enable
`outline-minor-mode'.  Function `hpb-MODE--outline-level' is optional,
when it exists it is used as `outline-level'.
Does nothing when the major mode has no such function."
	(let (
		(regex-function (hpb-emacs--lookup-mode-function "hpb-%s--outline-regex"))
		(level-function (hpb-emacs--lookup-mode-function "hpb-%s--outline-level"))
	)
		(when regex-function
			(setq-local outline-regexp (funcall regex-function))
			(when level-function
				(setq-local outline-level level-function)
			)
			(outline-minor-mode 1)
		)
	)
)

(provide 'hpb-outline--configure-hook)
