;; -*- lexical-binding: t; -*-
(defun my/python-setup-venv ()
  "Configure buffer-local virtualenv paths from project `.venv' if present."
  (when-let* ((root (or (when-let* ((proj (project-current)))
                          (project-root proj))
                        (locate-dominating-file default-directory ".venv")))
              (venv (expand-file-name ".venv" root))
              ((file-directory-p venv))
              (bin (expand-file-name "bin" venv))
              ((file-directory-p bin)))
    (setq-local python-shell-virtualenv-root venv)
    (setq-local exec-path (cons bin exec-path))
    (setq-local process-environment
                (append (list (concat "VIRTUAL_ENV=" (directory-file-name venv))
                              (concat "PATH=" bin path-separator (getenv "PATH")))
                        process-environment))))

(defun my/eglot-organize-imports-before-save ()
  "Organize imports via Eglot when the current buffer is managed."
  (when (eglot-managed-p)
    (ignore-errors (eglot-code-action-organize-imports (point-min) (point-max)))))

(add-hook 'python-ts-mode-hook #'my/python-setup-venv -10)
(add-hook 'go-ts-mode-hook
          (lambda ()
            (add-hook 'before-save-hook #'my/eglot-organize-imports-before-save nil t)))
(add-hook 'rust-ts-mode-hook
          (lambda ()
            (add-hook 'before-save-hook #'my/eglot-organize-imports-before-save nil t)))

(use-package eglot
  :ensure nil
  :hook ((go-ts-mode
          go-mod-ts-mode
          go-work-ts-mode
          python-ts-mode
          rust-ts-mode
          typescript-ts-mode
          tsx-ts-mode
          js-ts-mode
          html-ts-mode
          css-ts-mode
          r-ts-mode) . eglot-ensure)
  :custom
  (eglot-autoshutdown t)
  (eglot-extend-to-xref t)
  (eglot-events-buffer-config '(:size 0 :format full))
  :config
  (setq-default eglot-workspace-configuration
                '(:rust-analyzer (:check (:command "clippy")
					 :cargo (:allFeatures t))
				 :gopls (:staticcheck t
						      :gofumpt t
						      :analyses (:unusedparams t :shadow t)))))

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(ess-r-mode . ("air" "language-server"))))

(provide 'eglot-conf)
