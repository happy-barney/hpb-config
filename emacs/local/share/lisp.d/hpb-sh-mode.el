;;; -*- Mode: Emacs-Lisp -*-

(use-package sh-script
	:ensure nil

	:config
		(hpb-sh--monkeypatch-index)

	:hook (
		(sh-mode . hpb-hook--load-local-config)
		(sh-mode . hpb-hook--enable-index)
		(sh-mode . hpb-outline--configure-hook)
	)
)

(provide 'hpb-sh-mode)
