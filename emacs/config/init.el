;;; -*- Mode: Emacs-Lisp -*-

(setq warning-minimum-level :emergency)

;;; Path to my lisp repository
(add-to-list 'load-path "~/.local/share/emacs/advice.d/")
(add-to-list 'load-path "~/.local/share/emacs/lisp.d/")
(add-to-list 'load-path "~/.local/share/emacs/functions.d/")
(add-to-list 'load-path "~/.local/share/emacs-local/advice.d/")
(add-to-list 'load-path "~/.local/share/emacs-local/lisp.d/")
(add-to-list 'load-path "~/.local/share/emacs-local/functions.d/")

(require 'eglot)
(load "~/.local/share/emacs/functions.d/functions-autoload.el" t)

;;; Set important variables
(set-variable 'custom-file          "~/.config/emacs/custom.el")
(set-variable 'user-emacs-directory "~/.cache/emacs/")
(set-variable 'package-user-dir     "~/.cache/emacs/elpa")

;;; Load custom file first (allow setup to force customizable variables)
(load custom-file)

;;; Initialize packages
(require 'package)
(add-to-list 'package-archives '("melpa"        . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(package-initialize)

;;; Package pre-loaded for usage by init files
(require 'use-package)

(require 'hpb-emacs--configure)
(require 'hpb-emacs--configure-auto-save)
(require 'hpb-emacs--configure-backup)

(require 'hpb-compile)
(require 'hpb-desktop)
(require 'hpb-dired)
(require 'hpb-editorconfig)
(require 'hpb-evil-numbers)
;(require 'hpb-font-lock)
(require 'hpb-helm)
(require 'hpb-helm-projectile)
(require 'hpb-hl-line)
(require 'hpb-ibuffer)
(require 'hpb-magit)
(require 'hpb-markdown)
(require 'hpb-modeline)
(require 'hpb-move-text)
(require 'hpb-org)
(require 'hpb-projectile)
(require 'hpb-recentf)
(require 'hpb-smerge)
(require 'hpb-string-inflection)
(require 'hpb-viper)
(require 'hpb-whitespace)
(require 'hpb-yasnippet)

(require 'hpb-c-mode)
(require 'hpb-c++-mode)
(require 'hpb-cperl-mode)
(require 'hpb-sh-mode)
(require 'hpb-yaml-mode)

(hpb-emacs--load-directory "~/.config/emacs/init.d/")
(hpb-emacs--load-directory "~/.config/emacs/keymap.d/")
(hpb-emacs--load-directory "~/.local/share/emacs/advice.d/")
(hpb-emacs--load-directory "~/.config/emacs-local/init.d/")
(hpb-emacs--load-directory "~/.config/emacs-local/keymap.d/")
(hpb-emacs--load-directory "~/.local/share/emacs-local/advice.d/")

(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)

(server-start)
;(desktop-read)
