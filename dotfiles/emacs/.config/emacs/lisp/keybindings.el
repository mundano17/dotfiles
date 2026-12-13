;; -*- lexical-binding: t; -*-

(use-package which-key
  :ensure nil
  :config
  (setq which-key-idle-delay 0.3)
  (which-key-mode 1))

(defun open-config ()
  (interactive)
  (dired user-emacs-directory))



(use-package general
  :after evil
  :config
  (general-evil-setup t)

  (general-create-definer my/leader-keys
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "M-SPC")

  (my/leader-keys
    ;; access
    "SPC" '(project-find-file :which-key "Find file in project")
    "."   '(find-file :which-key "Find file")
    "/"   '(consult-ripgrep :which-key "Search project (ripgrep)")
    ","   '(consult-buffer :which-key "Switch buffer")

    ;; project
    "p" '(:ignore t :which-key "project")
    "pp" '(project-switch-project :which-key "choose project")
    "pc" '(project-compile :which-key "compile project")
    "pr" '(recompile :which-key "recompile")

    ;; code 
    "c"   '(:ignore t :which-key "code")
    "ca"  '(eglot-code-actions :which-key "Code actions")
    "cr"  '(eglot-rename :which-key "Rename symbol")
    "cf"  '(eglot-format :which-key "Format buffer")
    "ci"  '(eglot-code-action-organize-imports :which-key "Organize imports")
    "ch"  '(eglot-inlay-hints-mode :which-key "Toggle inlay hints")
    "cd"  '(xref-find-definitions :which-key "Go to definition")
    "cD"  '(xref-find-references :which-key "Find references")
    "ce"  '(consult-flymake :which-key "List errors/diagnostics")
    "cE"  '(flymake-show-buffer-diagnostics :which-key "Show buffer diagnostics")
    "cP"  '(flymake-show-project-diagnostics :which-key "Show project diagnostics")
    "cc"  '(consult-imenu :which-key "Jump to symbol")
    "cC"  '(consult-outline :which-key "Jump to outline")
    
    ;;magit
    "g" '(:ignore t :which-key "magit")
    "gg" '(magit :which-key "open magit")
    "gc" '(magit-commit :which-key "magit commit")

    ;; files
    "f"   '(:ignore t :which-key "files")
    "fs"  '(save-buffer :which-key "Save file")
    "fr"  '(consult-recent-file :which-key "Recent files")
    "ft"  '(treemacs :which-key "Toggle Treemacs")

    ;; buffers
    "b"   '(:ignore t :which-key "buffers")
    "bb"  '(consult-buffer :which-key "Switch buffer")
    "bk"  '(kill-current-buffer :which-key "Kill buffer")
    "bl"  '(tab-line-switch-to-next-tab :which-key "Next buffer")
    "bh"  '(tab-line-switch-to-prev-tab :which-key "Prev buffer")

    ;; windows
    "w"   '(:ignore t :which-key "windows")
    "wv"  '(split-window-right :which-key "Vertical split")
    "ws"  '(split-window-below :which-key "Horizontal split")
    "wd"  '(delete-window :which-key "Close window")
    "wh"  '(evil-window-left :which-key "Window left")
    "wj"  '(evil-window-down :which-key "Window down")
    "wk"  '(evil-window-up :which-key "Window up")
    "wl"  '(evil-window-right :which-key "Window right")

    ;; org mode
    "o" '(:ignore t :which-key "org")
    "od" '(org-deadline :which-key "insert deadline")
    "oaf" '(org-agenda-file-to-front :which-key "add file front in agenda")
    "oaa" '(org-agenda :which-key "view agenda")
    "ot"  '(org-toggle-checkbox :which-key "toggle checkbox")
    
    ;; miscelleneous
    "m" '(:ignore t :which-key "miscelleneous")
    "mk" '(open-config :which-key "open config")

    ;; workspaces
    "<tab>" '(:ignore t :which-key "Workspaces")
    "<tab>r" '(tab-rename :which-key "rename tab")
    "<tab>c" '(tab-close :which-key "close tab")
    "<tab>s" '(tab-switch :which-key "switch tab")
    "<tab>l" '(tab-next  :which-key "next tab")
    "<tab>h" '(tab-previous  :which-key "prev tab")
    "<tab>n" '(tab-bar-new-tab :which-key "new tab")))

(evil-define-key 'normal 'global
  (kbd "]d") #'flymake-goto-next-error
  (kbd "[d") #'flymake-goto-prev-error)

(keymap-global-set "C-c r" #'eval-buffer)

(provide 'keybindings)
