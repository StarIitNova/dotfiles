(use-package treemacs
  :ensure t
  :defer t
  :init
  ;; Optional keybind similar to nvim-tree toggle
  (global-set-key (kbd "C-x t t") #'treemacs)
  :config
  (setq treemacs-width 30
        treemacs-is-never-other-window t
        treemacs-collapse-dirs 3
        treemacs-follow-after-init t
        treemacs-silent-refresh t
        treemacs-silent-filewatch t
        treemacs-silent-refresh-on-project-switch t
        treemacs-show-hidden-files t
        treemacs-git-mode 'deferred
        treemacs-filewatch-mode t
        treemacs-fringe-indicator-mode 'always)

  (treemacs-follow-mode t)
  (treemacs-filewatch-mode t)
  (treemacs-project-follow-mode t))

(use-package treemacs-projectile
  :after (treemacs projectile)
  :ensure t)

(use-package treemacs-all-the-icons
  :after treemacs
  :ensure t
  :config
  (treemacs-load-theme "all-the-icons"))

(use-package treemacs-magit
  :after (treemacs magit)
  :ensure t)

(add-hook 'emacs-startup-hook #'treemacs)

(setq treemacs-no-png-images nil      ; allow icons
      treemacs-indent-guide-style 'line
      treemacs-resize-icons 14)

(setq treemacs-show-cursor nil)

(provide 'plug_treemacs)
