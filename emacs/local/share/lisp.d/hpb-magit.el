;;; -*- Mode: Emacs-Lisp -*-

(require 'hpb-magit--keymap)

(use-package git-commit
	:ensure nil
	:demand t

	:config
;		(add-hook 'git-commit-setup-hook #'git-commit-turn-on-flyspell)
)

(use-package magit
	:ensure nil
	:demand t

	:bind-keymap (
		("C-x m"        . hpb-magit--keymap)
	)

	:config
		(add-hook 'git-commit-setup-hook            #'hpb-magit--highlight-markers-font-lock)
		(add-hook 'magit-log-wash-summary-hook      #'hpb-magit--highlight-markers t)
		(add-hook 'magit-revision-wash-message-hook #'hpb-magit--highlight-markers t)
)

(provide 'hpb-magit)
