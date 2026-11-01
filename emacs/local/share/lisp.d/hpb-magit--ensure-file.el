;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-magit--ensure-file ()
	"Return file name of the current buffer relative to its git repository.

Signal `user-error' when buffer is not visiting a file or the file is not
in a git repository.
See `hpb-buffer--ensure-file', `hpb-magit--is-magit-file'."

	(hpb-buffer--ensure-file)
	(or (hpb-magit--is-magit-file)
		(user-error "Not in git repository")
	)
)

(provide 'hpb-magit--ensure-file)
