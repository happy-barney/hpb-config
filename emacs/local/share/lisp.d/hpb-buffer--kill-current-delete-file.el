;;; -*- Mode: Emacs-Lisp -*-

;;;###autoload
(defun hpb-buffer--kill-current-delete-file ()
	"Kill the current buffer and delete the file it is visiting."
	(interactive)

	(let* (
			(filename (hpb-buffer--ensure-file))
			(exists   (file-exists-p filename))
		)
		(when (y-or-n-p
				(if exists
					(format "Delete %s? " filename)
					(format "File %s does not exist, kill buffer? " filename)
				)
			)
			(set-buffer-modified-p nil)
			(when (kill-buffer)
				(when exists
					(delete-file filename)
					(message "Deleted file %s" filename)
				)
			)
		)
	)
)

(provide 'hpb-buffer--kill-current-delete-file)
