(use-package nerd-icons
  :ensure t)

(use-package doom-modeline
  :init
  (setq doom-modeline-icon t)
  (doom-modeline-mode 1)
  :custom
  (doom-modeline-height 20))


(provide 'plug_doom_modeline)
