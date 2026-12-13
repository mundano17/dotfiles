;; -*- lexical-binding: t; -*-

;; Defer GC and file-name handlers during startup for faster init.
(defvar my/default-file-name-handler-alist file-name-handler-alist)
(setq gc-cons-threshold (* 64 1024 1024)
      file-name-handler-alist nil)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  file-name-handler-alist my/default-file-name-handler-alist)))

;; Cache package autoloads across startups; init.el calls `package-initialize'.
(setq package-enable-at-startup nil
      package-quickstart t)

;; Avoid frame resize jitter when fonts or UI modes load.
(setq frame-inhibit-implied-resize t)

;; Apply UI chrome before the initial frame appears.
(setq default-frame-alist
      (append '((menu-bar-lines . 0)
                (tool-bar-lines . 0)
                (vertical-scroll-bars . nil))
              default-frame-alist))
