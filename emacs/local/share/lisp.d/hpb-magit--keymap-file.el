;;; -*- Mode: Emacs-Lisp -*-

(hpb-keymap--define hpb-magit--keymap-file
	"Keymap with magit commands working on current file (bound to `.' in `hpb-magit--keymap')."

	:bind (
		("B"    . #'magit-blame-quit)
		("E"    . #'magit-ediff-stage)

		("a"    . #'hpb-magit-stage-current-buffer)
		("b"    . #'magit-blame)
		("e"    . #'magit-ediff-compare)
		("l"    . #'magit-log-buffer-file)
		("y"    . #'magit-show-refs)
		("z"    . #'magit-stash)
	)
)

(provide 'hpb-magit--keymap-file)
