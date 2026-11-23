;;; -*- Mode: Emacs-Lisp -*-

(use-package font-lock
	:ensure nil

	:custom-face
;		(font-lock-constant-face            ((t (:foreground "dark cyan"))))
		(font-lock-constant-face            ((t (:foreground "indigo"))))
		(font-lock-function-face            ((t (:foreground "RoyalBlue4" :bold t))))
;		(font-lock-keyword-face             ((t (:foreground "dark cyan"))))
		(font-lock-keyword-face             ((t (:foreground "firebrick4"))))
		(font-lock-string-face              ((t (:foreground "#bc1b53")))) ; 50% medium violet red => firebrick
		(font-lock-variable-name-face       ((t (:foreground "MediumOrchid4" :bold t))))

		(font-lock-string-face              ((t (:foreground "dark green"))))
;		(font-lock-string-face              ((t (:foreground "indigo"))))
;		(font-lock-string-face              ((t (:foreground "dark magenta"))))
;		(font-lock-string-face              ((t (:foreground "medium violet red"))))
;		(font-lock-string-face              ((t (:foreground "violetred4"))))
;		(font-lock-string-face              ((t (:foreground "#c01964")))) ; 33% medium violet red => firebrick
;		(font-lock-string-face              ((t (:foreground "#b91d43")))) ; 66% medium violet red => firebrick
)

(provide 'hpb-font-lock)
