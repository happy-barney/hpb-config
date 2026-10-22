;;; -*- Mode: Emacs-Lisp -*-

(require 'hpb-init--string-inflection)

(hpb-keymap--define hpb-text--keymap
	"Keymap with text commands (bound to prefix in `global-map')."

	:bind (
		("i"    . (hpb-keymap--require 'hpb-text--keymap-insert))
		("s"    . (hpb-keymap--require 'hpb-text--keymap-sort))

		("%"    . (hpb-keymap--require 'hpb-text--keymap-parens))
	)
)

(provide 'hpb-text--keymap)
