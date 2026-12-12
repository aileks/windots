;;; dustveil-theme.el -*- lexical-binding: t; -*-

(deftheme dustveil
  "Dustveil: dark gray surfaces, neutral code, and yellow keywords."
  :background-mode 'dark
  :kind 'color-scheme)

(defgroup dustveil nil
  "Dustveil theme."
  :group 'faces
  :prefix "dustveil-")

(defconst dustveil-bg "#1b1b1b")
(defconst dustveil-surface "#232323")
(defconst dustveil-selection "#313131")
(defconst dustveil-border "#494949")
(defconst dustveil-dim "#6e6e6e")
(defconst dustveil-comment "#8e8e8e")
(defconst dustveil-punct "#acacac")
(defconst dustveil-foreground "#e2e2e2")
(defconst dustveil-foreground-bright "#f4f4f4")
(defconst dustveil-accent "#d6c99a")
(defconst dustveil-overlay "#292929")
(defconst dustveil-selection-strong "#525252")
(defconst dustveil-border-strong "#5c5c5c")
(defconst dustveil-ui-muted "#818181")
(defconst dustveil-secondary "#e9decd")
(defconst dustveil-string "#bcc7a7")
(defconst dustveil-accent-bright "#e6d9ac")
(defconst dustveil-error "#c29593")
(defconst dustveil-error-bright "#d4a9a6")
(defconst dustveil-warning "#cda98b")
(defconst dustveil-warning-bright "#dcba9c")
(defconst dustveil-success "#97af9b")
(defconst dustveil-success-bright "#abc2ae")

(defface dustveil-parameter-face
  '((t (:inherit font-lock-variable-name-face)))
  "Face for formal parameters and named arguments."
  :group 'dustveil)

(defcustom dustveil-transparent nil
  "Use the terminal's default background when non-nil.
GUI frames always use the theme's dark canvas; set the frame
parameter `alpha-background' separately for GUI transparency.
Popup faces retain explicit backgrounds.  Reload the theme with
`load-theme' after changing this option."
  :type 'boolean
  :group 'dustveil)

(let ((tty-background (if dustveil-transparent "unspecified-bg" dustveil-bg)))
  (custom-theme-set-faces
   'dustveil
   `(default ((((type tty)) (:background ,tty-background
                             :foreground ,dustveil-foreground))
              (t (:background ,dustveil-bg :foreground ,dustveil-foreground))))
   `(fringe ((((type tty)) (:background ,tty-background
                            :foreground ,dustveil-ui-muted))
             (t (:background ,dustveil-bg :foreground ,dustveil-ui-muted))))))

(custom-theme-set-faces
 'dustveil

 ;; --- base -------------------------------------------------------------------
 `(cursor ((t (:background ,dustveil-foreground-bright))))
 `(region ((t (:background ,dustveil-selection-strong :foreground ,dustveil-foreground-bright :extend t))))
 `(highlight ((t (:background ,dustveil-selection :foreground ,dustveil-foreground-bright))))
 `(hl-line ((t (:background ,dustveil-surface))))
 `(secondary-selection ((t (:background ,dustveil-selection :foreground ,dustveil-foreground :extend t))))
 `(vertical-border ((t (:foreground ,dustveil-border))))
 `(window-divider ((t (:foreground ,dustveil-border))))
 `(shadow ((t (:foreground ,dustveil-ui-muted))))
 `(escape-glyph ((t (:foreground ,dustveil-ui-muted))))
 `(nobreak-space ((t (:foreground ,dustveil-secondary :underline t))))
 `(file-name-shadow ((t (:inherit shadow))))
 `(fill-column-indicator ((t (:foreground ,dustveil-border))))
 `(line-number ((t (:foreground ,dustveil-ui-muted :background unspecified))))
 `(line-number-current-line ((t (:foreground ,dustveil-accent :background unspecified))))
 `(minibuffer-prompt ((t (:foreground ,dustveil-foreground-bright))))
 `(trailing-whitespace ((t (:background ,dustveil-surface))))
 `(show-paren-match ((t (:foreground ,dustveil-foreground-bright :background ,dustveil-selection :bold t))))
 `(show-paren-mismatch ((t (:foreground ,dustveil-error :background ,dustveil-selection))))
 `(match ((t (:background ,dustveil-surface
              :foreground ,dustveil-accent))))

 ;; --- search -------------------------------------------------------------------
 `(isearch ((t (:background ,dustveil-selection-strong :foreground ,dustveil-foreground-bright
                :extend t))))
 `(isearch-fail ((t (:foreground ,dustveil-error))))
 `(lazy-highlight ((t (:background ,dustveil-selection :foreground ,dustveil-foreground :extend t))))
 `(query-replace ((t (:inherit isearch))))
 ;; --- mode-line, header-line, tab-bar ---------------------------------------------
 `(mode-line ((t (:background ,dustveil-surface :foreground ,dustveil-foreground :box nil))))
 `(mode-line-inactive ((t (:inherit mode-line))))
 `(mode-line-active ((t (:inherit mode-line))))
 `(mode-line-buffer-id ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(mode-line-highlight ((t (:foreground ,dustveil-foreground-bright))))
 `(mode-line-emphasis ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(header-line ((t (:inherit mode-line))))
 `(header-line-highlight ((t (:inherit mode-line-highlight))))
 `(tab-bar ((t (:background ,dustveil-bg
                :foreground ,dustveil-ui-muted))))
 `(tab-bar-tab ((t (:background ,dustveil-surface
                    :foreground ,dustveil-foreground :weight bold))))
 `(tab-bar-tab-inactive ((t (:background ,dustveil-bg
                             :foreground ,dustveil-ui-muted))))
 `(tab-bar-tab-group-current ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(tab-bar-tab-group-inactive ((t (:inherit tab-bar-tab-inactive))))
 `(tab-line ((t (:inherit tab-bar))))
 `(tab-line-tab ((t (:inherit tab-bar-tab-inactive))))
 `(tab-line-tab-current ((t (:inherit tab-bar-tab))))
 `(tab-line-tab-inactive ((t (:inherit tab-bar-tab-inactive))))
 `(tab-line-tab-inactive-alternate ((t (:inherit tab-line-tab-inactive))))
 `(tab-line-highlight ((t (:background ,dustveil-selection-strong :foreground ,dustveil-foreground-bright :extend t))))
 `(tab-line-close-highlight ((t (:foreground ,dustveil-foreground-bright))))

 ;; --- font lock --------------------------------------------------------------------
 `(font-lock-comment-face ((t (:foreground ,dustveil-comment :italic t))))
 `(font-lock-comment-delimiter-face ((t (:inherit font-lock-comment-face))))
 `(font-lock-doc-face ((t (:inherit font-lock-comment-face))))
 `(font-lock-doc-markup-face ((t (:foreground ,dustveil-foreground))))
 `(font-lock-string-face ((t (:foreground ,dustveil-string))))
 `(font-lock-keyword-face ((t (:foreground ,dustveil-accent :weight normal :slant normal))))
 `(font-lock-builtin-face ((t (:inherit font-lock-function-call-face))))
 `(font-lock-function-name-face ((t (:foreground ,dustveil-foreground-bright :weight bold))))
 `(font-lock-function-call-face ((t (:foreground ,dustveil-foreground))))
 `(font-lock-variable-name-face ((t (:foreground ,dustveil-foreground))))
 `(font-lock-variable-use-face ((t (:inherit font-lock-variable-name-face))))
 `(font-lock-constant-face ((t (:foreground ,dustveil-foreground))))
 `(font-lock-type-face ((t (:foreground ,dustveil-punct))))
 `(font-lock-property-name-face ((t (:inherit font-lock-variable-name-face))))
 `(font-lock-property-use-face ((t (:inherit font-lock-property-name-face))))
 `(font-lock-regexp-face ((t (:inherit font-lock-string-face))))
 `(font-lock-number-face ((t (:foreground ,dustveil-punct))))
 `(font-lock-operator-face ((t (:foreground ,dustveil-punct))))
 `(font-lock-punctuation-face ((t (:inherit font-lock-operator-face))))
 `(font-lock-bracket-face ((t (:inherit font-lock-punctuation-face))))
 `(font-lock-delimiter-face ((t (:inherit font-lock-punctuation-face))))
 `(font-lock-misc-punctuation-face ((t (:inherit font-lock-punctuation-face))))
 `(font-lock-preprocessor-face ((t (:inherit font-lock-punctuation-face))))
 `(font-lock-negation-char-face ((t (:inherit font-lock-operator-face))))
 `(font-lock-warning-face ((t (:foreground ,dustveil-warning))))
 `(font-lock-escape-face ((t (:foreground ,dustveil-foreground-bright))))
 `(font-lock-regexp-grouping-backslash ((t (:foreground ,dustveil-foreground-bright))))
 `(font-lock-regexp-grouping-construct ((t (:foreground ,dustveil-foreground-bright))))
 ;; --- ESS -------------------------------------------------------------------------
 `(ess-function-call-face ((t (:inherit font-lock-function-call-face))))
 `(ess-numbers-face ((t (:inherit font-lock-number-face))))
 `(ess-constant-face ((t (:inherit font-lock-constant-face))))
 `(ess-operator-face ((t (:inherit font-lock-operator-face))))
 `(ess-%op%-face ((t (:inherit font-lock-operator-face))))
 `(ess-assignment-face ((t (:inherit font-lock-operator-face))))
 `(ess-paren-face ((t (:inherit font-lock-bracket-face))))
 `(ess-modifiers-face ((t (:inherit font-lock-builtin-face))))
 `(ess-matrix-face ((t (:inherit font-lock-property-name-face))))
 `(ess-keyword-face ((t (:inherit font-lock-keyword-face))))
 `(ess-r-control-flow-keyword-face ((t (:inherit font-lock-keyword-face))))

 ;; --- diagnostics ----------------
 `(error ((t (:foreground ,dustveil-error))))
 `(warning ((t (:foreground ,dustveil-warning))))
 `(success ((t (:foreground ,dustveil-success))))
 `(flymake-error ((t (:underline (:style wave :color ,dustveil-error)))))
 `(flymake-warning ((t (:underline (:style wave :color ,dustveil-warning)))))
 `(flymake-note ((t (:underline (:style wave :color ,dustveil-ui-muted)))))
 ;; --- eglot ------------------------------------------------------------------------
 `(eglot-highlight-symbol-face ((t (:background ,dustveil-surface))))
 `(eglot-diagnostic-tag-unnecessary-face ((t (:inherit shadow))))
 `(eglot-diagnostic-tag-deprecated-face ((t (:strike-through t))))
 `(eglot-inlay-hint-face ((t (:inherit shadow :height 0.8 :slant italic))))
 `(eglot-type-hint-face ((t (:inherit eglot-inlay-hint-face
                             :foreground ,dustveil-ui-muted))))
 `(eglot-parameter-hint-face ((t (:inherit eglot-inlay-hint-face
                                  :foreground ,dustveil-ui-muted))))
 `(eglot-semantic-namespace ((t (:inherit font-lock-variable-use-face))))
 `(eglot-semantic-type ((t (:inherit font-lock-type-face))))
 `(eglot-semantic-class ((t (:inherit font-lock-type-face))))
 `(eglot-semantic-enum ((t (:inherit font-lock-type-face))))
 `(eglot-semantic-interface ((t (:inherit font-lock-type-face))))
 `(eglot-semantic-struct ((t (:inherit font-lock-type-face))))
 `(eglot-semantic-typeParameter ((t (:inherit font-lock-type-face))))
 `(eglot-semantic-variable ((t (:inherit font-lock-variable-use-face))))
 `(eglot-semantic-parameter ((t (:inherit dustveil-parameter-face))))
 `(eglot-semantic-property ((t (:inherit font-lock-property-use-face))))
 `(eglot-semantic-enumMember ((t (:inherit font-lock-constant-face))))
 `(eglot-semantic-event ((t (:inherit font-lock-property-name-face))))
 `(eglot-semantic-macro ((t (:inherit font-lock-preprocessor-face))))
 `(eglot-semantic-keyword ((t (:inherit font-lock-keyword-face))))
 `(eglot-semantic-modifier ((t (:inherit font-lock-keyword-face))))
 `(eglot-semantic-comment ((t (:inherit font-lock-comment-face))))
 `(eglot-semantic-string ((t (:inherit font-lock-string-face))))
 `(eglot-semantic-number ((t (:inherit font-lock-number-face))))
 `(eglot-semantic-regexp ((t (:inherit font-lock-regexp-face))))
 `(eglot-semantic-operator ((t (:inherit font-lock-operator-face))))
 `(eglot-semantic-decorator ((t (:inherit font-lock-variable-use-face))))
 ;; Generic function tokens cannot distinguish definitions from calls.
 ;; Eglot adds these faces over the major mode's standard font-lock faces.
 `(eglot-semantic-function ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-method ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 ;; Modifiers must preserve the underlying token's color and font style.
 `(eglot-semantic-declaration ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-definition ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-readonly ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-static ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-abstract ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-async ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-modification ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-documentation ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-defaultLibrary ((t (:inherit unspecified :foreground unspecified :weight unspecified :slant unspecified))))
 `(eglot-semantic-deprecated ((t (:inherit eglot-diagnostic-tag-deprecated-face))))

 ;; --- completions ---------------------------------------------------------------------
 `(completions-common-part ((t (:inherit nil :foreground unspecified :bold t))))
 `(completions-first-difference ((t (:inherit completions-common-part :foreground unspecified))))
 `(completions-annotations ((t (:inherit shadow :slant italic))))
 `(completions-highlight ((t (:background ,dustveil-selection-strong :foreground ,dustveil-foreground-bright :extend t))))
 `(completions-group-title ((t (:foreground ,dustveil-foreground-bright :weight bold))))
 `(completions-group-separator ((t (:foreground ,dustveil-dim
                                    :strike-through t))))
 `(corfu-default ((t (:background ,dustveil-surface
                      :foreground ,dustveil-foreground))))
 `(corfu-current ((t (:background ,dustveil-selection-strong :foreground ,dustveil-foreground-bright
                      :extend t))))
 `(corfu-annotations ((t (:inherit completions-annotations))))
 `(corfu-deprecated ((t (:inherit shadow :strike-through t))))
 `(corfu-bar ((t (:background ,dustveil-ui-muted))))
 `(corfu-border ((t (:background ,dustveil-border))))
 `(corfu-echo ((t (:inherit completions-annotations))))
 `(corfu-popupinfo ((t (:background ,dustveil-surface
                        :foreground ,dustveil-foreground))))
 `(corfu-quick1 ((t (:foreground ,dustveil-foreground :bold t))))
 `(corfu-quick2 ((t (:foreground ,dustveil-secondary :bold t))))
 `(vertico-current ((t (:background ,dustveil-selection-strong :foreground ,dustveil-foreground-bright
                        :extend t))))
 `(vertico-group-title ((t (:inherit completions-group-title))))
 `(vertico-group-separator ((t (:foreground ,dustveil-dim))))
 `(orderless-match-face-0 ((t (:inherit completions-common-part :foreground unspecified))))
 `(orderless-match-face-1 ((t (:inherit completions-common-part :foreground unspecified))))
 `(orderless-match-face-2 ((t (:inherit completions-common-part :foreground unspecified))))
 `(orderless-match-face-3 ((t (:inherit completions-common-part :foreground unspecified))))
 `(marginalia-documentation ((t (:inherit completions-annotations))))
 `(marginalia-key ((t (:foreground ,dustveil-foreground :bold t))))
 `(marginalia-value ((t (:foreground ,dustveil-foreground))))
 `(marginalia-lighter ((t (:inherit shadow))))
 `(marginalia-modified ((t (:foreground ,dustveil-secondary))))
 `(marginalia-date ((t (:foreground ,dustveil-foreground))))
 `(marginalia-type ((t (:foreground ,dustveil-foreground))))
 `(marginalia-on ((t (:foreground ,dustveil-foreground))))
 `(marginalia-off ((t (:inherit shadow))))
 `(marginalia-installed ((t (:foreground ,dustveil-foreground))))
 `(marginalia-archive ((t (:inherit shadow))))
 `(marginalia-null ((t (:inherit shadow))))
 `(marginalia-number ((t (:foreground ,dustveil-secondary))))
 `(marginalia-function ((t (:foreground ,dustveil-foreground))))
 `(marginalia-symbol ((t (:foreground ,dustveil-secondary))))
 `(consult-help ((t (:foreground ,dustveil-foreground))))
 `(consult-key ((t (:foreground ,dustveil-foreground :bold t))))
 `(consult-grep-context ((t (:inherit completions-annotations))))
 `(consult-preview-line ((t (:background ,dustveil-surface))))
 `(consult-preview-insertion ((t (:background ,dustveil-surface))))
 `(consult-preview-match ((t (:foreground ,dustveil-accent :bold t))))
 `(consult-highlight-match ((t (:inherit completions-common-part :foreground unspecified))))
 `(consult-highlight-mark ((t (:background ,dustveil-surface))))
 `(consult-async-split ((t (:foreground ,dustveil-foreground :bold t))))
 `(consult-async-running ((t (:foreground ,dustveil-secondary))))
 `(consult-async-failed ((t (:foreground ,dustveil-error))))
 `(consult-async-finished ((t (:foreground ,dustveil-success))))
 `(consult-async-option ((t (:foreground ,dustveil-foreground))))
 `(consult-narrow-indicator ((t (:foreground ,dustveil-ui-muted))))
 `(consult-imenu-prefix ((t (:inherit shadow))))
 `(consult-line-number ((t (:inherit shadow))))

 ;; --- dired -------------------------------------------------------
 `(dired-directory ((t (:foreground ,dustveil-foreground))))
 `(dired-symlink ((t (:foreground ,dustveil-foreground))))
 `(dired-broken-symlink ((t (:foreground ,dustveil-error :bold t))))
 `(dired-flagged ((t (:foreground ,dustveil-error
                      :background ,dustveil-surface))))
 `(dired-marked ((t (:foreground ,dustveil-foreground-bright
                     :background ,dustveil-selection-strong))))
 `(dired-mark ((t (:foreground ,dustveil-foreground :bold t))))
 `(dired-header ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(dired-special ((t (:foreground ,dustveil-foreground))))
 `(dired-ignored ((t (:foreground ,dustveil-ui-muted))))
 `(dired-warning ((t (:foreground ,dustveil-warning))))

 ;; --- diff, magit, vc ------------------------------------------------------------------
 `(diff-added ((t (:foreground ,dustveil-success
                   :background ,dustveil-bg))))
 `(diff-removed ((t (:foreground ,dustveil-error
                     :background ,dustveil-bg))))
 `(diff-changed ((t (:foreground ,dustveil-warning))))
 `(diff-refine-added ((t (:foreground ,dustveil-success :bold t))))
 `(diff-refine-removed ((t (:foreground ,dustveil-error :bold t))))
 `(diff-refine-changed ((t (:foreground ,dustveil-warning :bold t))))
 `(diff-header ((t (:foreground ,dustveil-ui-muted))))
 `(diff-hunk-header ((t (:foreground ,dustveil-ui-muted
                         :background ,dustveil-surface))))
 `(diff-file-header ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(magit-section-highlight ((t (:background ,dustveil-surface))))
 `(magit-section-heading ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(magit-section-heading-selection ((t (:foreground ,dustveil-foreground))))
 `(magit-dimmed ((t (:foreground ,dustveil-ui-muted))))
 `(magit-hash ((t (:inherit shadow))))
 `(magit-header-line ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(magit-branch-local ((t (:foreground ,dustveil-foreground))))
 `(magit-branch-remote ((t (:foreground ,dustveil-foreground))))
 `(magit-branch-current ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(magit-tag ((t (:foreground ,dustveil-foreground))))
 `(magit-refname ((t (:foreground ,dustveil-foreground))))
 `(magit-log-author ((t (:foreground ,dustveil-foreground))))
 `(magit-log-date ((t (:inherit shadow))))
 `(magit-diff-hunk-heading ((t (:foreground ,dustveil-ui-muted
                                :background ,dustveil-bg))))
 `(magit-diff-hunk-heading-highlight ((t (:foreground ,dustveil-ui-muted
                                          :background
                                          ,dustveil-surface))))
 `(magit-diff-added ((t (:foreground ,dustveil-success))))
 `(magit-diff-added-highlight ((t (:foreground ,dustveil-success
                                   :background ,dustveil-surface))))
 `(magit-diff-removed ((t (:foreground ,dustveil-error))))
 `(magit-diff-removed-highlight ((t (:foreground ,dustveil-error
                                     :background
                                     ,dustveil-surface))))
 `(magit-diff-context ((t (:foreground ,dustveil-foreground))))
 `(magit-diff-context-highlight ((t (:foreground ,dustveil-foreground
                                     :background
                                     ,dustveil-surface))))
 `(magit-diff-our ((t (:foreground ,dustveil-foreground))))
 `(magit-diff-their ((t (:foreground ,dustveil-foreground))))
 `(magit-diff-base ((t (:foreground ,dustveil-foreground))))
 `(magit-diff-base-highlight ((t (:foreground ,dustveil-foreground
                                  :background
                                  ,dustveil-surface))))
 `(magit-diffstat-added ((t (:foreground ,dustveil-success))))
 `(magit-diffstat-removed ((t (:foreground ,dustveil-error))))
 `(git-commit-summary ((t (:foreground ,dustveil-foreground))))
 `(ediff-current-diff-A ((t (:foreground ,dustveil-foreground
                             :background ,dustveil-surface))))
 `(ediff-current-diff-B ((t (:foreground ,dustveil-foreground
                             :background ,dustveil-surface))))
 `(ediff-current-diff-C ((t (:foreground ,dustveil-secondary
                             :background ,dustveil-surface))))
 `(ediff-current-diff-Ancestor ((t (:foreground ,dustveil-ui-muted
                                    :background ,dustveil-surface))))
 `(ediff-fine-diff-A ((t (:foreground ,dustveil-foreground :bold t
                          :background ,dustveil-surface))))
 `(ediff-fine-diff-B ((t (:foreground ,dustveil-foreground :bold t
                          :background ,dustveil-surface))))
 `(ediff-fine-diff-C ((t (:foreground ,dustveil-secondary :bold t
                          :background ,dustveil-surface))))
 `(ediff-fine-diff-Ancestor ((t (:foreground ,dustveil-ui-muted
                                 :background
                                 ,dustveil-surface))))
 `(ediff-even-diff-A ((t (:foreground ,dustveil-foreground
                          :background ,dustveil-bg))))
 `(ediff-even-diff-B ((t (:foreground ,dustveil-foreground
                          :background ,dustveil-bg))))
 `(ediff-even-diff-C ((t (:foreground ,dustveil-foreground
                          :background ,dustveil-bg))))
 `(ediff-even-diff-Ancestor ((t (:foreground ,dustveil-foreground
                                 :background
                                 ,dustveil-bg))))
 `(ediff-odd-diff-A ((t (:foreground ,dustveil-foreground
                         :background ,dustveil-surface))))
 `(ediff-odd-diff-B ((t (:foreground ,dustveil-foreground
                         :background ,dustveil-surface))))
 `(ediff-odd-diff-C ((t (:foreground ,dustveil-foreground
                         :background ,dustveil-surface))))
 `(ediff-odd-diff-Ancestor ((t (:foreground ,dustveil-foreground
                                :background
                                ,dustveil-surface))))
 `(smerge-upper ((t (:foreground ,dustveil-error
                     :background ,dustveil-bg))))
 `(smerge-lower ((t (:foreground ,dustveil-success
                     :background ,dustveil-bg))))
 `(smerge-base ((t (:foreground ,dustveil-warning
                    :background ,dustveil-bg))))
 `(smerge-markers ((t (:foreground ,dustveil-ui-muted
                       :background ,dustveil-surface))))
 `(smerge-refined-added ((t (:foreground ,dustveil-success :bold t))))
 `(smerge-refined-removed ((t (:foreground ,dustveil-error :bold t))))
 `(smerge-refined-changed ((t (:foreground ,dustveil-warning :bold t))))

 ;; --- org ---------------------------------------------------------------------------
 ;; A TTY cannot use its unknown default background as an invisible foreground.
 `(org-hide ((t (:foreground ,dustveil-bg))))
 `(org-document-title ((t (:foreground ,dustveil-foreground-bright :bold t :height 1.2))))
 `(org-document-info ((t (:foreground ,dustveil-ui-muted))))
 `(org-level-1 ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(org-level-2 ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(org-level-3 ((t (:foreground ,dustveil-foreground-bright))))
 `(org-level-4 ((t (:foreground ,dustveil-foreground-bright))))
 `(org-level-5 ((t (:foreground ,dustveil-foreground-bright))))
 `(org-level-6 ((t (:foreground ,dustveil-foreground-bright))))
 `(org-level-7 ((t (:foreground ,dustveil-foreground-bright))))
 `(org-level-8 ((t (:foreground ,dustveil-foreground-bright))))
 `(org-todo ((t (:foreground ,dustveil-foreground :bold t))))
 `(org-done ((t (:foreground ,dustveil-success :bold t))))
 `(org-priority ((t (:foreground ,dustveil-warning))))
 `(org-tag ((t (:inherit shadow))))
 `(org-date ((t (:foreground ,dustveil-foreground))))
 `(org-special-keyword ((t (:inherit shadow))))
 `(org-meta-line ((t (:inherit shadow))))
 `(org-drawer ((t (:inherit shadow))))
 `(org-property-value ((t (:foreground ,dustveil-foreground))))
 `(org-table ((t (:foreground ,dustveil-foreground))))
 `(org-formula ((t (:foreground ,dustveil-foreground))))
 `(org-block ((t (:background ,dustveil-bg :extend t))))
 `(org-block-begin-line ((t (:foreground ,dustveil-ui-muted
                             :background ,dustveil-bg
                             :extend t))))
 `(org-block-end-line ((t (:inherit org-block-begin-line))))
 `(org-code ((t (:foreground ,dustveil-foreground
                 :background ,dustveil-bg :extend nil))))
 `(org-inline-src-block ((t (:inherit org-block :extend nil))))
 `(org-verbatim ((t (:foreground ,dustveil-foreground))))
 `(org-quote ((t (:inherit org-block :slant italic :extend t))))
 `(org-headline-done ((t (:foreground ,dustveil-ui-muted))))
 `(org-checkbox ((t (:foreground ,dustveil-foreground :bold t))))
 `(org-link ((t (:foreground ,dustveil-accent :underline t))))
 `(org-footnote ((t (:foreground ,dustveil-ui-muted))))
 `(org-ellipsis ((t (:foreground ,dustveil-ui-muted))))
 `(org-column ((t (:background ,dustveil-surface))))
 `(org-column-title ((t (:foreground ,dustveil-foreground-bright :bold t
                         :background ,dustveil-surface))))
 `(org-clock-overlay ((t (:background ,dustveil-surface))))
 `(org-agenda-clocking ((t (:background ,dustveil-surface))))
 `(org-agenda-structure ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(org-agenda-date ((t (:foreground ,dustveil-foreground))))
 `(org-agenda-date-today ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(org-agenda-date-weekend ((t (:foreground ,dustveil-foreground))))
 `(org-agenda-done ((t (:foreground ,dustveil-ui-muted))))
 `(org-scheduled ((t (:foreground ,dustveil-foreground))))
 `(org-scheduled-today ((t (:foreground ,dustveil-foreground))))
 `(org-imminent-deadline ((t (:inherit org-warning))))
 `(org-upcoming-deadline ((t (:foreground ,dustveil-warning))))
 `(org-time-grid ((t (:inherit shadow))))
 `(org-warning ((t (:foreground ,dustveil-warning :bold t))))

 ;; --- markdown -------------------------------------------------------------------------
 `(markdown-header-face-1 ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(markdown-header-face-2 ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(markdown-header-face-3 ((t (:foreground ,dustveil-foreground-bright))))
 `(markdown-header-face-4 ((t (:foreground ,dustveil-foreground-bright))))
 `(markdown-header-face-5 ((t (:foreground ,dustveil-foreground-bright))))
 `(markdown-header-face-6 ((t (:foreground ,dustveil-foreground-bright))))
 `(markdown-header-delimiter-face ((t (:foreground ,dustveil-ui-muted))))
 `(markdown-header-rule-face ((t (:foreground ,dustveil-ui-muted))))
 `(markdown-hr-face ((t (:foreground ,dustveil-dim))))
 `(markdown-blockquote-face ((t (:foreground ,dustveil-secondary :italic t))))
 `(markdown-code-face ((t (:background ,dustveil-bg
                           :foreground ,dustveil-foreground
                           :inherit fixed-pitch :extend nil))))
 `(markdown-pre-face ((t (:inherit markdown-code-face :extend t))))
 `(markdown-inline-code-face ((t (:inherit markdown-code-face
                                  :foreground ,dustveil-foreground :extend nil))))
 `(markdown-language-keyword-face ((t (:foreground ,dustveil-foreground))))
 `(markdown-markup-face ((t (:foreground ,dustveil-ui-muted))))
 `(markdown-list-face ((t (:foreground ,dustveil-foreground))))
 `(markdown-link-face ((t (:foreground ,dustveil-accent :underline t))))
 `(markdown-url-face ((t (:foreground ,dustveil-accent :underline t))))
 `(markdown-plain-url-face ((t (:foreground ,dustveil-accent :underline t))))
 `(markdown-reference-face ((t (:foreground ,dustveil-foreground))))
 `(markdown-footnote-marker-face ((t (:foreground ,dustveil-ui-muted))))
 `(markdown-metadata-key-face ((t (:foreground ,dustveil-foreground))))
 `(markdown-metadata-value-face ((t (:foreground ,dustveil-foreground))))
 `(markdown-gfm-checkbox-face ((t (:foreground ,dustveil-foreground :bold t))))
 `(markdown-math-face ((t (:foreground ,dustveil-foreground))))
 `(markdown-missing-link-face ((t (:foreground ,dustveil-foreground))))
 `(markdown-comment-face ((t (:inherit font-lock-comment-face))))
 `(markdown-strike-through-face ((t (:foreground ,dustveil-ui-muted
                                     :strike-through t))))

 ;; --- info, help, custom, compilation --------------------------------------------------
 `(info-title-1 ((t (:foreground ,dustveil-secondary :bold t))))
 `(info-title-2 ((t (:foreground ,dustveil-secondary))))
 `(info-title-3 ((t (:foreground ,dustveil-foreground))))
 `(info-title-4 ((t (:foreground ,dustveil-foreground))))
 `(info-menu-header ((t (:foreground ,dustveil-foreground :bold t))))
 `(info-menu-star ((t (:foreground ,dustveil-foreground))))
 `(info-node ((t (:foreground ,dustveil-foreground :bold t))))
 `(info-header-node ((t (:foreground ,dustveil-ui-muted))))
 `(info-header-xref ((t (:foreground ,dustveil-foreground))))
 `(info-xref ((t (:foreground ,dustveil-foreground))))
 `(info-xref-visited ((t (:foreground ,dustveil-secondary))))
 `(info-index-match ((t (:inherit isearch))))
 `(help-argument-name ((t (:foreground ,dustveil-foreground :italic t))))
 `(help-key-binding ((t (:background ,dustveil-bg
                         :foreground ,dustveil-foreground :bold t))))
 `(widget-field ((t (:background ,dustveil-bg :box (:color ,dustveil-border)
                     :foreground ,dustveil-foreground))))
 `(widget-single-line-field ((t (:background ,dustveil-bg :box (:color ,dustveil-border)
                                 :foreground ,dustveil-foreground))))
 `(widget-button ((t (:foreground ,dustveil-foreground :bold t))))
 `(custom-variable-tag ((t (:foreground ,dustveil-foreground :bold t))))
 `(custom-face-tag ((t (:foreground ,dustveil-secondary))))
 `(custom-group-tag ((t (:foreground ,dustveil-secondary :bold t))))
 `(custom-state ((t (:foreground ,dustveil-foreground))))
 `(custom-comment ((t (:inherit font-lock-comment-face))))
 `(custom-comment-tag ((t (:foreground ,dustveil-ui-muted))))
 `(custom-documentation ((t (:foreground ,dustveil-foreground))))
 `(compilation-error ((t (:inherit error))))
 `(compilation-warning ((t (:inherit warning))))
 `(compilation-info ((t (:foreground ,dustveil-accent))))
 `(compilation-line-number ((t (:inherit shadow))))
 `(compilation-column-number ((t (:inherit shadow))))
 `(compilation-mode-line-fail ((t (:foreground ,dustveil-foreground :bold t))))
 `(compilation-mode-line-exit ((t (:foreground ,dustveil-success :bold t))))
 `(compilation-mode-line-run ((t (:foreground ,dustveil-secondary :bold t))))
 `(whitespace-trailing ((t (:background ,dustveil-surface))))
 `(whitespace-line ((t (:background ,dustveil-surface
                        :foreground ,dustveil-secondary))))
 `(whitespace-space ((t (:foreground ,dustveil-surface))))
 `(whitespace-hspace ((t (:foreground ,dustveil-surface))))
 `(whitespace-tab ((t (:foreground ,dustveil-surface))))
 `(whitespace-newline ((t (:foreground ,dustveil-surface))))
 `(whitespace-indentation ((t (:foreground ,dustveil-surface))))
 `(whitespace-empty ((t (:foreground ,dustveil-surface))))

 ;; --- misc ui ------------------------------------------------------------------------------
 `(link ((t (:foreground ,dustveil-accent :underline t))))
 `(link-visited ((t (:foreground ,dustveil-accent :underline t))))
 `(tooltip ((t (:background ,dustveil-surface
                :foreground ,dustveil-foreground))))
 `(child-frame-border ((t (:background ,dustveil-border))))
 `(which-key-key-face ((t (:foreground ,dustveil-foreground :bold t))))
 `(which-key-command-description-face ((t (:foreground ,dustveil-foreground))))
 `(which-key-group-description-face ((t (:foreground ,dustveil-ui-muted))))
 `(which-key-special-key-face ((t (:foreground ,dustveil-foreground :bold t))))
 `(which-key-separator-face ((t (:foreground ,dustveil-dim))))
 `(which-key-note-face ((t (:inherit shadow :italic t))))
 `(dashboard-banner-logo-title ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(dashboard-items-face ((t (:foreground ,dustveil-foreground))))
 `(dashboard-heading ((t (:foreground ,dustveil-foreground-bright :bold t))))
 `(dashboard-navigator-face ((t (:foreground ,dustveil-foreground))))
 `(transient-key ((t (:foreground ,dustveil-foreground :bold t))))
 `(transient-heading ((t (:foreground ,dustveil-secondary :bold t))))
 `(transient-argument ((t (:foreground ,dustveil-foreground))))
 `(transient-value ((t (:foreground ,dustveil-secondary))))
 `(transient-inactive-argument ((t (:inherit shadow))))
 `(transient-inactive-value ((t (:inherit shadow))))
 `(transient-unreachable ((t (:foreground ,dustveil-ui-muted :strike-through t))))
 `(transient-unreachable-key ((t (:foreground ,dustveil-ui-muted))))
 )

;; Eat inherits these ANSI faces for its first 16 terminal colors.
(let ((colors `((black . ,dustveil-bg)
                (red . ,dustveil-error)
                (green . ,dustveil-success)
                (yellow . ,dustveil-warning)
                (blue . ,dustveil-accent)
                (magenta . ,dustveil-secondary)
                (cyan . ,dustveil-punct)
                (white . ,dustveil-foreground)
                (bright-black . ,dustveil-comment)
                (bright-red . ,dustveil-error-bright)
                (bright-green . ,dustveil-success-bright)
                (bright-yellow . ,dustveil-warning-bright)
                (bright-blue . ,dustveil-accent-bright)
                (bright-magenta . ,dustveil-foreground-bright)
                (bright-cyan . ,dustveil-foreground)
                (bright-white . ,dustveil-foreground-bright))))
  (dolist (prefix '("ansi-color-" "term-color-"))
    (dolist (entry colors)
      (custom-theme-set-faces
       'dustveil
       `(,(intern (concat prefix (symbol-name (car entry))))
         ((t (:foreground ,(cdr entry) :background ,(cdr entry)))))))))
;;;###autoload
(and load-file-name
     (boundp 'custom-theme-load-path)
     (add-to-list 'custom-theme-load-path
                  (file-name-as-directory
                   (file-name-directory load-file-name))))

(provide 'dustveil-theme)
(provide-theme 'dustveil)
