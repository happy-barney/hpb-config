;;; -*- Mode: Emacs-Lisp -*-

;; Module: per major mode `comment-column'.

(defvar hpb-comment--column-alist nil
	"Alist of (MAJOR-MODE . COLUMN) used by `hpb-comment--get-comment-column'."
)

;;;###autoload
(defun hpb-comment--add-column-alist (mode column)
	"Set comment COLUMN for major MODE in `hpb-comment--column-alist'.
Replaces an existing entry of MODE."

	(setf (alist-get mode hpb-comment--column-alist) column)
)

;;;###autoload
(defun hpb-comment--get-comment-column (&optional mode)
	"Return comment column for MODE (defaults to `major-mode').
Use the value from `hpb-comment--column-alist' when MODE is listed there,
otherwise try the parent of derived MODE, otherwise the current value
of `comment-column'."

	(let (
			(mode (or mode major-mode))
		)
		(cond
			(
				;; is comment-column configured for mode
				(assq mode hpb-comment--column-alist)
				(cdr (assq mode hpb-comment--column-alist))
			)
			(
				;; fallback to parent mode (if exists)
				(get mode 'derived-mode-parent)
				(hpb-comment--get-comment-column (get mode 'derived-mode-parent))
			)
			(
				;; fallback to current value of comment-column
				t
				comment-column
			)
		)
	)
)

;;;###autoload
(defun hpb-comment--set-comment-column-hook ()
	"Set buffer local `comment-column' using `hpb-comment--get-comment-column'."

	(setq-local comment-column (hpb-comment--get-comment-column))
)

(provide 'hpb-comment)
