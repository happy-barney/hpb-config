;;; -*- Mode: Emacs-Lisp -*-

(use-package move-text
	:ensure t
	:pin    melpa-stable

	:bind (
		("M-<up>"           . 'move-text-up)
		("M-<down>"         . 'move-text-down)
	)
)

(provide 'hpb-move-text)
