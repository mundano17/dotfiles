;; -*- lexical-binding: t; -*-

;; macOS NS titlebar blending
(add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
(add-to-list 'default-frame-alist '(ns-appearance . dark))

(when (display-graphic-p)
  (modify-frame-parameters nil '((ns-transparent-titlebar . t)
                                 (ns-appearance . dark))))

;; Import shell PATH/env for GUI Emacs.app on macOS
(use-package exec-path-from-shell
  :ensure t)

(when (memq window-system '(mac ns))
  (exec-path-from-shell-initialize))

(provide 'macos)
