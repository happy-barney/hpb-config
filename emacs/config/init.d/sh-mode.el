
(require 'sh-script)
(require 'hl-line)

(defun hpb-sh-mode-outline-hook ()
  (setq outline-level 'hpb-sh--outline-level)
  (setq outline-regexp (hpb-sh--outline-regex))
)

(add-hook 'sh-mode-hook 'hl-line-mode)
(add-hook 'sh-mode-hook 'hpb-sh-mode-outline-hook)
