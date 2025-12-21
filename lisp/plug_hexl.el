(use-package hexl
  :commands hexl-mode
  :config
  (setq hexl-bits 8))

;; Auto-detect binary files and use hexl-mode
(add-to-list 'auto-mode-alist
             '("\\.bin\\'" . hexl-mode))

(setq find-file-visit-truename t)
(setq backup-enable-predicate nil)

(provide 'plug_hexl)
