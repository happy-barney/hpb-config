;;; -*- Mode: Emacs-Lisp -*-

(require 'hpb-string-inflection)

(hpb-keymap--define hpb-text--keymap-insert
	"Keymap with text insert / modify commands."

	:bind (
		("i"    . #'string-inflection-all-cycle)
		("k"    . #'string-inflection-kebab-case)
		("u"    . #'string-inflection-underscore)
		("y"    . #'copyright-update)

		("("    . #'hpb-text--self-insert)
		("["    . #'hpb-text--self-insert)
		("{"    . #'hpb-text--self-insert)
		("\""   . #'hpb-text--self-insert)
		("'"    . #'hpb-text--self-insert)
		(";"    . #'hpb-text--self-insert)
	)
)

(provide 'hpb-text--keymap-insert)
