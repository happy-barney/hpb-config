;;; -*- Mode: Emacs-Lisp -*-

(hpb-keymap--define hpb-text--keymap-sort
	"Keymap with text sorting commands."

	:bind (
		("l" . #'sort-lines)
		("p" . #'sort-paragraphs)
		("i" . #'hpb-sort-lines-in-paragraph)
	)
)

(provide 'hpb-text--keymap-sort)
