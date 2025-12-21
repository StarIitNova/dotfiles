(use-package flycheck
  :hook (prog-mode . flycheck-mode))

(use-package lsp-mode
  :commands lsp
  :hook ((c-mode c++-mode objc-mode) . lsp)
  :init
  (setq lsp-keymap-prefix "C-c l")  ;; optional shortcut prefix
  :config
  (setq lsp-prefer-flymake nil))    ;; Use flycheck instead of flymake

(use-package lsp-ui
  :commands lsp-ui-mode
  :after lsp-mode
  :config
  (setq lsp-ui-sideline-enable t
        lsp-ui-doc-enable t
        lsp-ui-doc-delay 0.3))

(use-package company
  :hook (after-init . global-company-mode)
  :config
  (setq company-idle-delay 0.2
        company-minimum-prefix-length 1))

(setq lsp-semantic-tokens-enable t)
(add-hook 'lsp-mode-hook #'lsp-semantic-tokens-mode)

(setq lsp-clients-clangd-args
      '("--background-index"
        "--clang-tidy"
        "--completion-style=detailed"))

(provide 'plug_lsp)
