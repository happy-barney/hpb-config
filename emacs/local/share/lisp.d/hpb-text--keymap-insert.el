;;; -*- Mode: Emacs-Lisp -*-

(hpb-keymap--define hpb-text--keymap-insert
	"Keymap with text insert / modify commands."

	:bind (
		("i"    . #'string-inflection-all-cycle)
		("k"    . #'string-inflection-kebab-case)
		("u"    . #'string-inflection-underscore)
		("y"    . #'copyright-update)

		("["    . #'insert-pair)
		("\""   . #'insert-pair)
		("{"    . #'insert-pair)
		("\""   . #'insert-pair)
	)
)

(provide 'hpb-text--keymap-insert)
