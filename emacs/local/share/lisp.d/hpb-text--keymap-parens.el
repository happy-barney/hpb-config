;;; -*- Mode: Emacs-Lisp -*-

(hpb-keymap--define hpb-text--keymap-parens
	"Keymap to toggle parentheses"

	:bind (
		("%" . #'hpb-text--parens-toggle)
	)
)

(provide 'hpb-text--keymap-parens)
