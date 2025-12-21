(defun my-c-mode-setup ()
  (setq c-basic-offset 4
        tab-width 4
        indent-tabs-mode nil))

(add-hook 'c-mode-hook 'my-c-mode-setup)
(add-hook 'c++-mode-hook 'my-c-mode-setup)

;; clang-format
(use-package clang-format
  :ensure t
  :bind (:map c-mode-base-map
              ("C-c C-f" . clang-format-region)))

(defun my-c-mode-auto-format ()
  (add-hook 'before-save-hook
            'clang-format-buffer nil t))

(add-hook 'c-mode-hook 'my-c-mode-auto-format)
(add-hook 'c++-mode-hook 'my-c-mode-auto-format)

(setq clang-format-style-option "file")

(provide 'conf_c)
