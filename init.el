;; Disable startup screen
(setq inhibit-startup-screen t)

;; Better defaults
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq ring-bell-function 'ignore)

;; Config hot reloading
(defun reload-init-file ()
  (interactive)
  (load-file user-init-file))

(global-set-key (kbd "<f2>") #'reload-init-file)

;; Load lisp files
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/lang" user-emacs-directory))

;; package loading
(require 'packages)

;; main config stuff (ex. line numbers)
(require 'core)
(require 'keybinds)

;; plugins
(require 'plug_evil)
(require 'plug_doom_modeline)
(require 'plug_theme)
(require 'plug_magit)
(require 'plug_lsp)
(require 'plug_projectile)
(require 'plug_treemacs)
(require 'plug_hexl)
(require 'plug_centaur_tabs)

;; languages
(require 'custom_langs) ;; for custom languages
;; language configs
(require 'conf_c)

;; extra post-plugin loading stuff
(require 'execute)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
