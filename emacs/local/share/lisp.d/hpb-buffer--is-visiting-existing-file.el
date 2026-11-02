;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-buffer--is-visiting-existing-file ()
	"Return non-nil when buffer is visiting a file that exists on disk."
	(and
		(buffer-file-name)
		(file-exists-p (buffer-file-name))
	)
)

(provide 'hpb-buffer--is-visiting-existing-file)
