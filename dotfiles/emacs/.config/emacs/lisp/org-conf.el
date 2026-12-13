;; -*- lexical-binding: t; -*-
(use-package evil-org
  :ensure t
  :after org
  :hook (org-mode . (lambda () (evil-org-mode)))
  :config
  (require 'evil-org-agenda)
  (evil-org-agenda-set-keys))

(setq org-startup-indented t)
(setq org-directory "~/org/")
(setq org-return-follows-link t)
(setq org-hide-emphasis-markers t)

(use-package org-roam
  :ensure t)


(provide 'org-conf)
