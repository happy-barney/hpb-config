;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-typescript--outline-level ()
	"Return the outline level of the current line for `typescript-mode'.
Level is twice the `current-indentation'.  Lines starting with
a closing token (one of `}', `)', `]', `;') are one level deeper than
the line they close.  Lines inside comments or strings, and lines not
matching `outline-regexp', get level 999."

	(let (
		(face (get-char-property (point) 'face))
	)
		(cond
			;; skip multiline comments and strings
			((memq face '(font-lock-comment-face font-lock-string-face)) 999)
			((not (looking-at outline-regexp)) 999)
			((member (match-string 2) '("}" ")" "]" ";")) (1+ (* 2 (current-indentation))))
			(t (* 2 (current-indentation)))
		)
	)
)

(provide 'hpb-typescript--outline-level)
