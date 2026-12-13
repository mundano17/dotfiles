;; -*- lexical-binding: t; -*-
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setopt inhibit-startup-screen t
        display-line-numbers-type 'relative
        ;; Throughput & redisplay responsiveness (especially for LSP + large buffers)
        read-process-output-max (* 1024 1024)
        inhibit-compacting-font-caches t
        redisplay-skip-fontification-on-input t
        fast-but-imprecise-scrolling t
        auto-window-vscroll nil
        frame-resize-pixelwise t
        ;; Smooth keyboard scrolling without abrupt half-screen jumps
        scroll-conservatively 101
        scroll-step 1
        ;; Subtle 1px window dividers
        window-divider-default-places t
        window-divider-default-right-width 1
        window-divider-default-bottom-width 1
        ;; Keep recentf/save-place state inside ~/.emacs.d cleanly
        recentf-max-saved-items 200)

(setq backup-directory-alist `(("." . "~/.emacs.d/backups")))

(add-hook 'prog-mode-hook #'display-line-numbers-mode)

(window-divider-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)


(add-to-list 'load-path
             (expand-file-name "lisp" user-emacs-directory))


(setq custom-file
      (expand-file-name "custom.el" user-emacs-directory))
(load custom-file t)

(require 'package)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(setq use-package-always-ensure t)

;; Configuration modules
(when (eq system-type 'darwin)
  (require 'macos))
(require 'ui)
(require 'code)
(require 'editing)
(require 'keybindings)
(require 'theme)
(require 'org-conf)
(require 'treesit-conf)
(require 'eglot-conf)
(require 'treemacs-conf)
(require 'ess_conf)
(require 'tab-conf)
