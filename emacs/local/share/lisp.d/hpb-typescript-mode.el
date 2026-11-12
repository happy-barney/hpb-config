;;; -*- Mode: Emacs-Lisp -*-

(require 'typescript-mode)

;;; Custom variables
(custom-set-variables
 '(typescript-indent-level 2)
 )

(defconst hpb-typescript-outline-regexp
  (concat
   "^"                                  ; Start of line
   "\\([ 	]*\\)"                  ; Skip leading whitespace - capture group \1
   "\\("                                ; begin capture group \2
   "[a-zA-Z_]+\\|[\\[\\}\\);]"
   "\\)"                                ; end capture group \2
   ))

(defun hpb-hook-typescript-mode ()
  (interactive)

  (outline-minor-mode t)

  (setq-local outline-regexp        hpb-typescript-outline-regexp)
  (setq-local outline-level        'hpb-typescript-mode--outline-level)
  (setq-local indent-tabs-mode      nil)
)

;; *******************************************************************
(provide 'hpb-typescript-mode)
