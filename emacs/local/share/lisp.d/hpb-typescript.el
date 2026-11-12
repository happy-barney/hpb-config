;;; -*- Mode: Emacs-Lisp -*-

(use-package typescript-mode
	:ensure t
	:pin melpa-stable

	:custom
		(typescript-indent-level 2)

	:hook (
		(typescript-mode . hpb-hook--configure-outline)
		(typescript-mode . hpb-hook--disable-indent-tabs-mode)
	)
)

(provide 'hpb-typescript)
