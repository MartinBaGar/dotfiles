;;; adaptive-theme.el --- Vanilla port of doom-spacegrey -*- lexical-binding: t; -*-

(deftheme adaptive "A dark theme inspired by Atom Spacegrey Dark, ported from Doom.")

(let ((bg                   "{{ colors.surface.default.hex }}")
      (fg                   "{{ colors.on_surface.default.hex }}")
      (fg-alt               "{{ colors.on_surface_variant.default.hex }}")
      (base0                "{{ colors.outline_variant.default.hex }}")
      (base1                "{{ colors.surface_container.default.hex }}")
      (base2                "{{ colors.surface_container_high.default.hex }}")
      (base4                "{{ colors.surface_container_highest.default.hex }}")
      (base5                "{{ colors.on_surface_variant.default.hex }}")
      (base7                "{{ colors.on_surface_variant.default.hex }}")
      (red                  "{{ colors.error.default.hex }}")
      (orange               "{{ colors.tertiary.default.hex }}")
      (green                "{{ colors.secondary.default.hex }}")
      (blue                 "{{ colors.primary.default.hex }}")
      (violet               "{{ colors.tertiary.default.hex }}")
      (yellow               "{{ colors.tertiary.default.hex }}")
      (org-block-bg         "{{ colors.surface_container_low.default.hex }}")
      (org-meta-bg          "{{ colors.surface_container.default.hex }}")
      (modeline-inactive-bg "{{ colors.surface_container_low.default.hex }}")
      (doc-comments         "{{ colors.on_surface_variant.default.hex }}")
      (out2                 "{{ colors.primary.default.hex }}")
      (out3                 "{{ colors.secondary.default.hex }}")
      (out5                 "{{ colors.tertiary.default.hex }}")
      (out6                 "{{ colors.secondary.default.hex }}")
      (out7                 "{{ colors.tertiary.default.hex }}"))


  (custom-theme-set-faces
   'adaptive

   ;; Core UI
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,blue))))
   `(region ((t (:background ,base4 :extend t))))
   `(fringe ((t (:background ,bg :foreground ,base4))))
   `(vertical-border ((t (:foreground ,base0))))
   `(line-number ((t (:foreground ,base4))))
   `(line-number-current-line ((t (:foreground ,fg :weight bold))))
   `(minibuffer-prompt ((t (:foreground ,blue :weight bold))))
   `(error ((t (:foreground ,red :weight bold))))
   `(warning ((t (:foreground ,yellow :weight bold))))
   `(success ((t (:foreground ,green :weight bold))))

   ;; Modeline
   `(mode-line ((t (:background ,base1 :foreground ,fg-alt :box nil))))
   `(mode-line-inactive ((t (:background ,modeline-inactive-bg :foreground ,base5 :box nil))))
   `(mode-line-emphasis ((t (:foreground ,orange :weight bold))))

   ;; Syntax Highlighting
   `(font-lock-builtin-face ((t (:foreground ,orange))))
   `(font-lock-comment-face ((t (:foreground ,base5 :slant italic))))
   `(font-lock-doc-face ((t (:foreground ,doc-comments :slant italic))))
   `(font-lock-constant-face ((t (:foreground ,orange))))
   `(font-lock-function-name-face ((t (:foreground ,blue))))
   `(font-lock-keyword-face ((t (:foreground ,violet))))
   `(font-lock-string-face ((t (:foreground ,green))))
   `(font-lock-type-face ((t (:foreground ,yellow))))
   `(font-lock-variable-name-face ((t (:foreground ,red))))

   ;; Outline (Headers)
   `(outline-1 ((t (:foreground ,fg :weight ultra-bold :height 1.25))))
   `(outline-2 ((t (:foreground ,out2 :weight bold :height 1.25))))
   `(outline-3 ((t (:foreground ,out3 :weight bold :height 1.0))))
   `(outline-4 ((t (:foreground ,blue :weight bold :height 0.9))))
   `(outline-5 ((t (:foreground ,out5 :weight bold :height 0.8))))
   `(outline-6 ((t (:foreground ,out6 :weight bold :height 0.7))))
   `(outline-7 ((t (:foreground ,out7 :weight bold :height 0.6))))
   `(outline-8 ((t (:foreground ,fg :weight bold :height 0.5))))

   ;; Org Mode — Document & Metadata
   `(org-document-title ((t (:inherit variable-pitch :foreground ,blue :weight bold :height 1.5))))
   `(org-document-info ((t (:inherit variable-pitch :foreground ,base7 :slant italic :height 1.05))))
   `(org-document-info-keyword ((t (:inherit (shadow fixed-pitch) :height 0.85))))
   `(org-meta-line ((t (:inherit (shadow fixed-pitch) :height 0.85))))
   `(org-drawer ((t (:inherit (shadow fixed-pitch) :height 0.85))))
   `(org-special-keyword ((t (:inherit (shadow fixed-pitch) :height 0.85))))
   `(org-property-value ((t (:inherit fixed-pitch :foreground ,base7 :height 0.85))))

   ;; Org Mode — Neutral Block Defaults (quotes, examples, export blocks, indent rail)
   `(org-block ((t (:inherit fixed-pitch :extend t))))
   `(org-block-begin-line ((t (:inherit (shadow fixed-pitch) :height 1.0 :extend t))))
   `(org-block-end-line ((t (:inherit (shadow fixed-pitch) :height 1.0 :extend t))))
   `(org-quote ((t (:inherit variable-pitch :background ,org-block-bg :foreground ,fg-alt :extend t :weight normal :height 0.9))))
   `(org-modern-indent-bracket-line ((t (:inherit fixed-pitch
                                                  :family "JetBrainsMono Nerd Font"
                                                  :foreground ,base4
                                                  :height 0.9))))
   `(org-verse ((t (:inherit org-quote))))

   ;; Org Mode — Src Block Preset (Choose Option A OR Option B)

   ;; --- Option A: Ultra-Minimal Hairlines (src blocks only) ---
   ;; `(my/org-src-block ((t (:inherit fixed-pitch
   ;;                                  :background unspecified
   ;;                                  :extend t))))
   ;; `(my/org-src-begin-line ((t (:inherit fixed-pitch
   ;;                                       :background unspecified
   ;;                                       :foreground ,blue
   ;;                                       :weight semi-bold
   ;;                                       :overline ,base4
   ;;                                       :height 1.0
   ;;                                       :extend t))))
   ;; `(my/org-src-end-line ((t (:inherit fixed-pitch
   ;;                                     :background unspecified
   ;;                                     :foreground ,base5
   ;;                                     :height 1.0
   ;;                                     :extend t))))

   ;; --- Option B: Subtle Recessed Dark Card (unified #21262e surface) ---
   `(my/org-src-block ((t (:inherit fixed-pitch
                                    :background ,org-block-bg
                                    :extend t))))
   `(my/org-src-begin-line ((t (:inherit fixed-pitch
                                         :background unspecified
                                         :foreground ,blue
                                         :weight semi-bold
                                         :height 1.0
                                         :extend t))))
   `(my/org-src-end-line ((t (:inherit fixed-pitch
                                       :background unspecified
                                       :foreground ,base5
                                       :height 1.0
                                       :extend t))))

   ;; Org Mode — Inline Markup & Misc
   `(org-ellipsis ((t (:foreground ,red :underline nil))))
   `(org-hide ((t (:foreground ,bg))))
   `(org-code ((t (:inherit fixed-pitch :foreground ,green))))
   `(org-verbatim ((t (:inherit fixed-pitch :foreground ,green))))
   `(org-table ((t (:inherit fixed-pitch :foreground ,blue))))
   `(org-modern-block-name ((t (:foreground ,blue :weight semi-bold))))
   `(org-modern-label ((t (:inherit fixed-pitch :height 0.9 :weight semi-bold))))
   `(org-modern-tag ((t (:inherit fixed-pitch :height 0.7 :weight semi-bold :background ,base2))))

   ;; Markdown Mode
   `(markdown-markup-face ((t (:foreground ,base5))))
   `(markdown-header-face ((t (:inherit bold :foreground ,red))))
   `(markdown-code-face ((t (:inherit fixed-pitch :background ,org-meta-bg))))

   ;; CSS Mode
   `(css-proprietary-property ((t (:foreground ,orange))))
   `(css-property ((t (:foreground ,fg))))
   `(css-selector ((t (:foreground ,red))))))

(provide-theme 'adaptive)
;;; adaptive-theme.el ends here
