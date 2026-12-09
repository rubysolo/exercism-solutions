;;; hello-world.el --- Hello World Exercise (exercism)

;;; Commentary:

;;; Code:


(provide 'hello-world)

(defun hello (&optional name)
  "Say hello"
  (concat "Hello, " (or name "World") "!"))
;;; hello-world.el ends here