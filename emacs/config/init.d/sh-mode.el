
(require 'sh-script)
(require 'hl-line)

(defun hpb-sh-mode-outline-hook ()
  (setq outline-level 'hpb-sh--outline-level)
  (setq outline-regexp
	(rx
	 (group
	  (or
	   ;; Outline headings
	   (and (* space)
		(one-or-more (syntax comment-start))
		(* space)
		(group (one-or-more "\*"))
		(* space))

	   ;; Keywords and functions
	   (and (group (* space))
		(or
		 ;; e.g. "function foo"
		 (and (or "function" "if" "elif" "else" "for" "while")
		      (one-or-more space))

		 ;; e.g. "foo()"
		 (and (one-or-more (or alnum "_-"))
		      (* space)
		      (syntax open-parenthesis)
		      (syntax close-parenthesis)))))))))

(add-hook 'sh-mode-hook 'hl-line-mode)
(add-hook 'sh-mode-hook 'hpb-sh-mode-outline-hook)
