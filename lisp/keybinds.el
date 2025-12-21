(use-package move-text
  :ensure t
  :config
  (move-text-default-bindings))

(global-set-key (kbd "M-<up>")   #'move-text-up)
(global-set-key (kbd "M-<down>") #'move-text-down)

(use-package multiple-cursors
  :ensure t
  :config
  (global-set-key (kbd "C-M-<up>")   #'mc/mark-previous-like-this)
  (global-set-key (kbd "C-M-<down>") #'mc/mark-next-like-this))

(provide 'keybinds)
