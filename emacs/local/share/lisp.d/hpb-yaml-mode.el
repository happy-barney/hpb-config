;;; -*- Mode: Emacs-Lisp -*-

(require 'hpb-viper)

(use-package yaml-mode
	:ensure t
	:pin    melpa-stable
	:after  viper

	:mode
		("\\.ya?ml\\'"  . yaml-mode)

	:hook
		(yaml-mode      . hpb-hook--load-local-config)
		(yaml-mode      . hpb-hook--disable-indent-tabs-mode)
		(yaml-mode      . hpb-outline--configure-hook)
		(yaml-mode      . viper-change-state-to-vi)
)

(provide 'hpb-yaml-mode)
