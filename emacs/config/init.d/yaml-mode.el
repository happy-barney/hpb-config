
(require 'yaml-mode)

(add-hook 'yaml-mode-hook 'viper-change-state-to-vi)
(add-hook 'yaml-mode-hook 'yaml-mode-outline-hook)

(defun yaml-mode-outline-hook ()
  (outline-minor-mode)
  (setq outline-regexp "^\\([ ]\\{2\\}\\)*\\([-] \\)?\\([\"][^\"]*[\"]\\|[a-zA-Z0-9_-]*\\): *\\([>|]\\|&[a-zA-Z0-9_-]*\\)?$")
  (setq outline-level 'hpb-yaml-mode--outline-level))
