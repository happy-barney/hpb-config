
(require 'yaml-mode)

(add-hook 'yaml-mode-hook 'viper-change-state-to-vi)
(add-hook 'yaml-mode-hook 'hpb-outline--configure-hook)
