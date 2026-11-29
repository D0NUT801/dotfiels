;;; init.el --- All-in-one pastel pink Emacs config -*- lexical-binding: t; -*-

;;; --- 1. Package Manager Bootstrap (MELPA + built-in use-package) ---
(require 'package)
(setq package-archives '(("melpa"  . "https://melpa.org/packages/")
                         ("gnu"    . "https://elpa.gnu.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/nongnu/")))
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;;; --- 2. UI Cleanup & Basic Behavior ---
(setq inhibit-startup-screen t
      inhibit-startup-message t
      inhibit-startup-echo-area-message t
      ring-bell-function 'ignore
      visible-bell nil
      use-short-answers t
      frame-inhibit-implied-resize t)

(menu-bar-mode 1)                        ;; Keep top menu bar as a live shortcut cheat sheet
(when (fboundp 'tool-bar-mode)   (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(global-display-line-numbers-mode 1)
(column-number-mode 1)
(global-hl-line-mode 1)
(show-paren-mode 1)

(when (fboundp 'which-key-mode)
  (which-key-mode 1)
  (setq which-key-idle-delay 0.4))

(winner-mode 1)                          ;; C-c <left>/<right> to undo/redo window splits
(when (display-graphic-p)
  (context-menu-mode 1))

;;; --- 3. Font & Pastel Pink Palette ---
(defun eissa/apply-font (&optional frame)
  (with-selected-frame (or frame (selected-frame))
    (when (display-graphic-p)
      (cond
       ((find-font (font-spec :name "ComicShannsMono Nerd Font"))
        (set-face-attribute 'default nil :family "ComicShannsMono Nerd Font" :height 135))
       ((find-font (font-spec :name "JetBrainsMono Nerd Font"))
        (set-face-attribute 'default nil :family "JetBrainsMono Nerd Font" :height 130))
       ((find-font (font-spec :name "Consolas"))
        (set-face-attribute 'default nil :family "Consolas" :height 120))))))

(defun eissa/apply-pastel-pink-theme (&optional frame)
  (with-selected-frame (or frame (selected-frame))
    (let ((bg         "#fff0f5")
          (bg-alt     "#f7d6e0")
          (fg         "#4a1c2d")
          (fg-muted   "#7a6b8a")
          (pink       "#e06c9f")
          (berry      "#e65575")
          (lavender   "#a594dc")
          (selection  "#f2b6c9")
          (border     "#f2b6c9"))
      (set-face-attribute 'default nil :background bg :foreground fg)
      (custom-set-faces
       `(cursor ((t (:background ,berry))))
       `(region ((t (:background ,selection :foreground ,fg))))
       `(highlight ((t (:background ,bg-alt :foreground ,fg))))
       `(hl-line ((t (:background "#fae3ea"))))
       `(line-number ((t (:foreground ,fg-muted :background ,bg))))
       `(line-number-current-line ((t (:foreground ,berry :background "#fae3ea" :weight bold))))
       `(mode-line ((t (:background ,pink :foreground "#ffffff" :box (:line-width 1 :color ,berry)))))
       `(mode-line-inactive ((t (:background ,bg-alt :foreground ,fg-muted :box (:line-width 1 :color ,border)))))
       `(minibuffer-prompt ((t (:foreground ,berry :weight bold))))
       `(completions-common-part ((t (:foreground ,berry :weight bold))))
       `(font-lock-keyword-face ((t (:foreground ,berry :weight bold))))
       `(font-lock-function-name-face ((t (:foreground ,pink :weight bold))))
       `(font-lock-string-face ((t (:foreground "#6953b8"))))
       `(font-lock-variable-name-face ((t (:foreground "#b53657"))))
       `(font-lock-type-face ((t (:foreground "#5f48a3"))))
       `(font-lock-constant-face ((t (:foreground ,lavender))))
       `(font-lock-comment-face ((t (:foreground ,fg-muted :slant italic))))
       `(font-lock-warning-face ((t (:foreground ,berry :underline t))))
       `(org-level-1 ((t (:foreground ,berry :weight bold :height 1.2))))
       `(org-level-2 ((t (:foreground ,pink :weight bold :height 1.1))))
       `(org-level-3 ((t (:foreground "#6953b8" :weight bold))))
       ;; Plugin faces matched to palette
       `(vertico-current ((t (:background ,selection :foreground ,fg :weight bold))))
       `(corfu-default ((t (:background ,bg-alt :foreground ,fg))))
       `(corfu-current ((t (:background ,pink :foreground "#ffffff" :weight bold))))
       `(corfu-border ((t (:background ,pink))))
       `(rainbow-delimiters-depth-1-face ((t (:foreground ,berry))))
       `(rainbow-delimiters-depth-2-face ((t (:foreground ,pink))))
       `(rainbow-delimiters-depth-3-face ((t (:foreground ,lavender))))
       `(rainbow-delimiters-depth-4-face ((t (:foreground "#3a7bc8"))))
       `(rainbow-delimiters-depth-5-face ((t (:foreground "#a86e32"))))
       `(rainbow-delimiters-depth-6-face ((t (:foreground "#5f48a3"))))))))

(eissa/apply-font)
(eissa/apply-pastel-pink-theme)
(add-hook 'after-make-frame-functions #'eissa/apply-font)
(add-hook 'after-make-frame-functions #'eissa/apply-pastel-pink-theme)
(add-to-list 'default-frame-alist '(alpha-background . 88))

;;; --- 4. External Packages (Completion, Modeline, Delimiters) ---
(use-package nerd-icons)

(use-package doom-modeline
  :init (doom-modeline-mode 1)
  :config
  (setq doom-modeline-height 28
        doom-modeline-bar-width 4
        doom-modeline-icon t
        doom-modeline-major-mode-icon t
        doom-modeline-buffer-encoding nil))

(use-package vertico
  :init (vertico-mode 1)
  :config (setq vertico-cycle t))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package marginalia
  :init (marginalia-mode 1))

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.15)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  :init (global-corfu-mode 1))

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

;;; --- 5. Editing, CUA Copy/Paste & File Hygiene ---
(cua-mode 1)                             ;; Standard C-c (copy), C-x (cut), C-v (paste), C-z (undo)
(electric-pair-mode 1)
(delete-selection-mode 1)
(save-place-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(global-auto-revert-mode 1)

(setq-default indent-tabs-mode nil
              tab-width 4)
(setq scroll-conservatively 101
      scroll-margin 5)

(let ((backup-dir (expand-file-name "var/backups/" user-emacs-directory))
      (autosave-dir (expand-file-name "var/auto-saves/" user-emacs-directory)))
  (make-directory backup-dir t)
  (make-directory autosave-dir t)
  (setq backup-directory-alist `(("." . ,backup-dir))
        auto-save-file-name-transforms `((".*" ,autosave-dir t))
        custom-file (expand-file-name "var/custom.el" user-emacs-directory)))
(when (file-exists-p custom-file)
  (load custom-file 'noerror 'nomessage))

;;; --- 6. Dired, Org & Built-in Terminal ---
(setq dired-listing-switches "-alh --group-directories-first"
      dired-kill-when-opening-new-dired-buffer t)
(add-hook 'dired-mode-hook #'dired-hide-details-mode)

(setq org-startup-indented t
      org-src-fontify-natively t
      org-src-tab-acts-natively t
      org-hide-emphasis-markers t)

(defun eissa/toggle-eshell ()
  "Toggle an eshell split at the bottom of the screen."
  (interactive)
  (if (get-buffer-window "*eshell*")
      (delete-window (get-buffer-window "*eshell*"))
    (let ((win (split-window-below -14)))
      (select-window win)
      (eshell))))

;;; --- 7. Keybinds ---
(global-set-key (kbd "C-c i") (lambda () (interactive) (find-file user-init-file)))
(global-set-key (kbd "C-c r") (lambda () (interactive) (load-file user-init-file)))
(global-set-key (kbd "C-c f") #'recentf-open)
(global-set-key (kbd "C-c t") #'eissa/toggle-eshell)
(global-set-key (kbd "C-;")   #'comment-line)

(global-set-key (kbd "C-c d")
                (lambda () (interactive)
                  (let ((line (thing-at-point 'line t)))
                    (save-excursion
                      (end-of-line)
                      (newline)
                      (insert (string-trim-right line "\n"))))))

(defun eissa/move-line-up ()
  (interactive)
  (transpose-lines 1)
  (forward-line -2))

(defun eissa/move-line-down ()
  (interactive)
  (forward-line 1)
  (transpose-lines 1)
  (forward-line -1))

(global-set-key (kbd "M-<up>")   #'eissa/move-line-up)
(global-set-key (kbd "M-<down>") #'eissa/move-line-down)

;;; --- 8. Clean Typographic Welcome Screen (Zero ASCII Art) ---
(defun eissa/welcome-screen ()
  "Create and display a minimal, clean pastel welcome buffer."
  (let ((buf (get-buffer-create "*Welcome*")))
    (with-current-buffer buf
      (let ((inhibit-read-only t))
        (erase-buffer)
        (display-line-numbers-mode -1)
        (setq cursor-type nil)
        (insert "\n\n\n\n")
        (insert (propertize (concat (make-string 14 ?\s) "GNU Emacs " emacs-version "\n")
                            'face '(:foreground "#e65575" :weight bold :height 1.35)))
        (insert (propertize (concat (make-string 14 ?\s) "────────────────────────────────────\n\n")
                            'face '(:foreground "#f2b6c9")))
        (let ((actions '(("C-x C-f" "Open or create file"  . find-file)
                         ("C-c f"   "Recent files"         . recentf-open)
                         ("C-x d"   "File manager (Dired)" . dired)
                         ("C-c t"   "Toggle terminal"      . eissa/toggle-eshell)
                         ("C-c i"   "Edit init.el"         . (lambda () (interactive) (find-file user-init-file)))
                         ("C-h t"   "Interactive tutorial" . help-with-tutorial))))
          (dolist (item actions)
            (let* ((key (nth 0 item))
                   (label (nth 1 item))
                   (fn (cddr item))
                   (padded-key (format "%-10s" key)))
              (insert (make-string 14 ?\s))
              (insert (propertize padded-key 'face '(:foreground "#e06c9f" :weight bold)))
              (insert-text-button label
                                  'action (let ((target fn))
                                            (lambda (_) (call-interactively target)))
                                  'follow-link t
                                  'face '(:foreground "#4a1c2d"))
              (insert "\n"))))
        (insert "\n")
        (insert (propertize (format "%s%d packages active  ·  loaded in %s\n"
                                    (make-string 14 ?\s)
                                    (length package-activated-list)
                                    (emacs-init-time "%.2fs"))
                            'face '(:foreground "#7a6b8a" :slant italic)))
        (goto-char (point-min)))
      (special-mode))
    buf))

(setq initial-buffer-choice #'eissa/welcome-screen)
