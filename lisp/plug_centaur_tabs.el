(use-package centaur-tabs
  :ensure t
  :demand t
  :config
  ;; Enable icons
  (setq centaur-tabs-set-icons t
        centaur-tabs-icon-type 'all-the-icons

        ;; Make tabs thinner
        centaur-tabs-height 24        ;; try 20–26
        centaur-tabs-bar-height 2     ;; thickness of indicator bar
        centaur-tabs-set-bar 'over    ;; bar on top (nvim-style)

        ;; Clean look
        centaur-tabs-set-close-button nil
        centaur-tabs-close-button "×"
        centaur-tabs-gray-out-icons 'buffer

        ;; Style
        centaur-tabs-style "bar")

  (centaur-tabs-mode 1))

(global-set-key (kbd "C-<tab>") #'centaur-tabs-forward)
(global-set-key (kbd "C-S-<tab>") #'centaur-tabs-backward)

(provide 'plug_centaur_tabs)
