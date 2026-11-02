;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-buffer--is-visiting-file ()
	"Return not-nill when buffer is visiting a file."
	(buffer-file-name)
)

(provide 'hpb-buffer--is-visiting-file)
