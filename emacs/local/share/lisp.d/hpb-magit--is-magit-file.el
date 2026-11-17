;; -*- Mode: Emacs-Lisp -*-

(require 'magit)

;;;###autoload
(defun hpb-magit--is-magit-file ()
	"Return file name of the current buffer relative to its git repository, if in git respository."

	(and
		(hpb-buffer--is-visiting-file)
		(magit-file-relative-name)
	)
)

(provide 'hpb-magit--is-magit-file)
