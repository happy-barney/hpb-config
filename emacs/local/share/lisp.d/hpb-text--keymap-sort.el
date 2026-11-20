;;; -*- Mode: Emacs-Lisp -*-

(hpb-keymap--define hpb-text--keymap-sort
	"Keymap with text sorting commands."

	:bind (
		("i"    . #'hpb-text--sort-paragraph-lines)
		("l"    . #'sort-lines)
		("p"    . #'sort-paragraphs)
	)
)

(provide 'hpb-text--keymap-sort)
