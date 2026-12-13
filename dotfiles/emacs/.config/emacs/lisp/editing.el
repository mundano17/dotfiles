;; -*- lexical-binding: t; -*-
(use-package evil 
  :init
  (setq evil-want-keybinding nil)
  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))

(electric-pair-mode 1)
(global-hl-line-mode 1)
(setopt show-paren-when-point-inside-paren t)
(show-paren-mode 1)
(add-hook 'prog-mode-hook #'subword-mode)

(defun my/pulse-current-line (&rest _)
  "Briefly highlight the current line after jumping."
  (pulse-momentary-highlight-one-line (point)))

(add-hook 'xref-after-jump-hook #'my/pulse-current-line)
(add-hook 'imenu-after-jump-hook #'my/pulse-current-line)

(provide 'editing)
