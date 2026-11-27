;;; -*- Mode: Emacs-Lisp -*-

(use-package org
	:ensure nil

	:bind (
		:map            org-mode-map
		("C-c <SPC>"    . #'org-table-blank-field)
	)

	:hook (
		(org-mode . hpb-hook--disable-indent-tabs-mode)
	)
)

(provide 'hpb-org)
