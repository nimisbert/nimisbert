;;; ... -*- lexical-binding: t -*-
;; Remove UI elements
(tool-bar-mode -1) ; Hide outdated icons
(scroll-bar-mode -1) ; Hide always-visible scrollbar
(setq inhibit-splash-screen t) ; Remove the "Welcome to GNU Emacs"
(setq use-file-dialog nil) ; Ask for text info instead of GUI

;; Fix GUI elements appearing for a few milliseconds at startup
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

;; straight.el package manager
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; Install use-package for tidier specification and better performances
(straight-use-package 'use-package)
(setq straight-use-package-by-default t)
(setq use-package-always-defer t)

;; Optimizing and garbage collector
(use-package gcmh
  :demand
  :config
  (gcmh-mode 1))

;; Set sane defaults
(use-package emacs
  :init
  (setq initial-scratch-message nil)
  (defun display-startup-echo-area-message ()
    (message "")))

;; Confirmation dialogs accepts 'y' and 'n' instead of 'yes' or 'no'
(use-package emacs
  :init
  (defalias 'yes-or-no-p 'y-or-n-p))

;; Make everything use UTF-8
(use-package emacs
  :init
  (set-charset-priority 'unicode)
  (setq locale-coding-system 'utf-8
	coding-system-for-read 'utf-8
	coding-system-for-write 'utf-8)
  (set-terminal-coding-system 'utf-8)
  (set-keyboard-coding-system 'utf-8)
  (set-selection-coding-system 'utf-8)
  (prefer-coding-system 'utf-8)
  (setq default-process-coding-system '(utf-8-unix . utf-8unix)))

;; Use spaces but tab-width for modes that use tabs
(use-package emacs
  :init
  (setq-default indent-tabs-mode nil)
  (setq-default tab-width 2))

;; Correct bindings for MacOS
(use-package emacs
  :init
  (when (eq system-type 'darwin)
    (setq mac-command-modifier 'super)
    (setq mac-option-modifier 'meta)
    (setq mac-control-modifier 'control)))

;; Become evil
;(use-package evil
;  :demand ; No lazy loading
;  :config
;  (evil-mode 1))

;; Set font and theme
(use-package emacs
  :init
  (set-face-attribute 'default nil
                      :height 160))

(use-package doom-themes
  :demand
  :config
  (load-theme 'doom-molokai t))

;; Relative line numbering
(use-package emacs
  :init
  (defun ab/enable-line-numbers ()
    "Enable relative line numbers"
    (interactive)
    (display-line-numbers-mode)
    (setq display-line-numbers 'relative))
  (add-hook 'prog-mode-hook #'ab/enable-line-numbers))

;; Add nicer modelines
(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1))

;; Icons
;(use-package nerd-icons)

;; Allows to type ~, [, {, on Macos
(setq ns-right-alternate-modifier nil)

;; Project manager
;; M-x projectile-add-known-project
;; M-x projectile-switch-project
(use-package projectile
  :demand
  :init
  (projectile-mode +1))

;; Custom keybindings
;; Display available commands
(use-package which-key
  :demand
  :init
  (setq which-key-idle-delay 0.5) ; Open after .5s instead of 1s
  :config
  (which-key-mode))

;; Fuzzy finding
(use-package ivy
  :config
  (ivy-mode))

;; Git integration
(use-package magit
  :init)

(use-package diff-hl
  :init
  (add-hook 'magit-pre-refresh-hook 'diff-hl-magit-pre-refresh)
  (add-hook 'magit-post-refresh-hook 'diff-hl-magit-post-refresh)
  :config
  (global-diff-hl-mode))

;; Terminal
(use-package vterm)

;; Do not use ESC as a modifier
(use-package emacs
  :init
  (global-set-key (kbd "<escape>") 'keyboard-escape-quit))

;; Old
;(scroll-bar-mode -1) ; Disable visible scrollbar
;(tool-bar-mode -1)   ; Disable the toolbar
;(tooltip-mode -1)    ; Disable the tooltips
;(set-fringe-mode 1) ; Give some breathing room
;(menu-bar-mode -1)   ; Disable the menu bar
;(setq visible-bell t) ; Set up the visible bell
;(setq make-backup-files nil) ; Prevent backup files
;(setq ns-right-alternate-modifier nil) ; allows to type ~, [, {, on Macos

;(load-theme 'tango-dark) ; Color theme
;(set-face-attribute 'default nil :height 135)

;; Make ESC quit prompts
;(global-set-key (kbd "<escape>") 'keyboad-escape-quit)

;; Line numbers
;(column-number-mode)
;(global-display-line-numbers-mode t)

;; Disable line numbers for some
;(dolist (mode '(org-mode-hook
;                term-mode-hook
;                eshell-mode-hook))
;        (add-hook mode (lambda () (display-line-numbers-mode 0))))

;; Initialize package sources
;(require 'package)

;(setq package-archives '(("melpa" . "https://melpa.org/packages/")
;			 ("org" . "https://orgmode.org/elpa/")
;			 ("elpa" . "https://elpa.gnu.org/packages/")))

;(package-initialize)
;(unless package-archive-contents
;  (package-refresh-contents))

;(require 'use-package)
;(setq use-package-always-ensure t)

; Ivy search files
;(use-package ivy
;  :diminish
;  :bind (("C-s" . swiper)
;         :map ivy-minibuffer-map
;         ("TAB" . ivy-alt-done)	
;         ("C-l" . ivy-alt-done)
;         ("C-j" . ivy-next-line)
;         ("C-k" . ivy-previous-line)
;         :map ivy-switch-buffer-map
;         ("C-k" . ivy-previous-line)
;         ("C-l" . ivy-done)
;         ("C-d" . ivy-switch-buffer-kill)
;         :map ivy-reverse-i-search-map
;         ("C-k" . ivy-previous-line)
;         ("C-d" . ivy-reverse-i-search-kill))
;  :config (ivy-mode 1))
