;; Line numbers
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

;; Disable in some modes where it’s annoying
(dolist (mode '(term-mode-hook
                eshell-mode-hook
                shell-mode-hook
                treemacs-mode-hook))
  (add-hook mode (lambda () (display-line-numbers-mode 0))))


;; Use spaces instead of tabs
(setq-default indent-tabs-mode nil)

;; Font
(set-face-attribute 'default nil
                    :family "FiraCode Nerd Font"
                    :height 140)

(setq-default
 compose-region-highlight-first t
 compose-region-max-length 2)

(setq compile-command "make -k")

(provide 'core)
;;; core.el ends here
