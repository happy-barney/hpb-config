;;; -*- Mode: Emacs-Lisp -*-

(hpb-keymap--define hpb-text--keymap-parens
	"Keymap to toggle parentheses"

	:bind (
		("0" . #'hpb-text--parens-set)
		("9" . #'hpb-text--parens-set)

		("%" . #'hpb-text--parens-toggle)
		("(" . #'hpb-text--parens-set)
		(")" . #'hpb-text--parens-set)
		("[" . #'hpb-text--parens-set)
		("]" . #'hpb-text--parens-set)
		("{" . #'hpb-text--parens-set)
		("}" . #'hpb-text--parens-set)
		("<" . #'hpb-text--parens-set)
		(">" . #'hpb-text--parens-set)
	)
)

(provide 'hpb-text--keymap-parens)
