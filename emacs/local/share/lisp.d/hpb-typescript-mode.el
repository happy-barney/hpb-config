;;; -*- Mode: Emacs-Lisp -*-

(require 'typescript-mode)

;;; Custom variables
(custom-set-variables
 '(typescript-indent-level 2)
 )

(defun hpb-hook-typescript-mode ()
  (interactive)

  (outline-minor-mode t)

  (setq-local outline-regexp        (hpb-typescript--outline-regex))
  (setq-local outline-level        'hpb-typescript--outline-level)
  (setq-local indent-tabs-mode      nil)
)

;; *******************************************************************
(provide 'hpb-typescript-mode)
