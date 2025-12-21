(setq inhibit-startup-screen t)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Font & size
(set-face-attribute 'default nil :family "FiraCode Nerd Font" :height 130)

;; Start maximized
(add-to-list 'default-frame-alist '(fullscreen . maximized))
