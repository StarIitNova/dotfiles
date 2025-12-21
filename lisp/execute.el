(defvar my-run-executable-history nil
  "History list for running compiled executables.")

(defun my-run-executable (command)
  "Run a compiled executable in the Projectile project root."
  (interactive
   (let ((default-directory (projectile-project-root))) ;; TEMP for minibuffer
     (list (read-shell-command
            "Run executable: "
            (let ((default-exe "a.out"))
              (if (file-exists-p default-exe) (concat default-directory default-exe) default-exe))
            'my-run-executable-history))))
  (let ((default-directory (projectile-project-root))
        (buf (get-buffer-create "*Run Executable*")))
    (with-current-buffer buf
      (read-only-mode -1)
      (erase-buffer))
    (start-process-shell-command "run-executable" buf command)
    (display-buffer buf)
    (with-current-buffer buf
      (read-only-mode 1)
      (compilation-mode))))

(global-set-key (kbd "<f6>") 'my-run-executable)


(provide 'execute)
