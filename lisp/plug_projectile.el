(use-package projectile
  :ensure t
  :init
  (projectile-mode +1)
  :custom
  (projectile-project-search-path '("~/projects/"))
  :bind-keymap
  ("C-c p" . projectile-command-map))

(defun my-projectile-compile ()
  (interactive)
  (let ((default-directory (projectile-project-root)))
    (call-interactively 'compile)))
(global-set-key (kbd "<f5>") 'my-projectile-compile)

(when (featurep 'evil)
  (evil-ex-define-cmd "e" 'projectile-find-file))

(provide 'plug_projectile)
