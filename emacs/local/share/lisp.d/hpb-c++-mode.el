;;; -*- Mode: Emacs-Lisp -*-

(use-package cc-mode
	:ensure nil

	:mode (
		("\\.C\\'"  . c++-mode)
		("\\.cc\\'" . c++-mode)
		("\\.hh\\'" . c++-mode)
	)

	:init
		(hpb-comment--add-column-alist 'c++-mode 41)

	:bind (
		:map            c++-mode-map
		("<return>"     . newline-and-indent)
	)

	;; add-hook prepends: the last one runs first, the style must precede local config
	:hook (
		(c++-mode       . hpb-comment--set-comment-column-hook)
		(c++-mode       . hpb-c-mode--turn-off-electric-state)
		(c++-mode       . hpb-c-mode--style-hook)
	)
)

(provide 'hpb-c++-mode)
