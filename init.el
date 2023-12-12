(package-initialize)
(setq package-archives
      '(("gnu" . "http://elpa.gnu.org/packages/")
        ("melpa" . "http://melpa.org/packages/")
        ("org" . "http://orgmode.org/elpa/")))

(when window-system
      (custom-set-variables
       ;; custom-set-variables was added by Custom.
       ;; If you edit it by hand, you could mess it up, so be careful.
       ;; Your init file should contain only one such instance.
       ;; If there is more than one, they won't work right.
       '(custom-enabled-themes '(misterioso))
       '(global-display-line-numbers-mode t)
       '(ispell-dictionary nil)
       '(package-selected-packages '(company mmm-mode web-mode))
       '(show-paren-mode t)
       '(tool-bar-mode nil)
       '(tooltip-mode nil))

      (custom-set-faces
       ;; custom-set-faces was added by Custom.
       ;; If you edit it by hand, you could mess it up, so be careful.
       ;; Your init file should contain only one such instance.
       ;; If there is more than one, they won't work right.
       )
       (set-frame-parameter nil 'alpha 100))


(unless window-system
        ;; (set-face-foreground 'default "#00ff00")
        ;; (set-face-background 'default "#272727")
        (menu-bar-mode -1)
	(scroll-bar-mode -1)
	(custom-set-variables '(global-display-line-numbers-mode t))
	(set-frame-parameter nil 'alpha 70)
	(set-face-background 'mode-line "gray19")
	(set-face-foreground 'mode-line "white")
	)


(electric-pair-mode 1)


(setq inhibit-splash-screen t)

(setq initial-frame-alist
      (append (list
	       '(width . 208)
	       '(height . 120)
	       '(top . 0)
	       '(left . 0))
	      initial-frame-alist))

(setq auto-save-default nil)
(setq make-backup-files nil)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(global-display-line-numbers-mode t)
 '(package-selected-packages
   '(## julia-mode company-go go-mode web-mode mmm-mode company))
 '(warning-suppress-types '(((package reinitialization)))))
;; (custom-set-faces
;;  ;; custom-set-faces was added by Custom.
;;  ;; If you edit it by hand, you could mess it up, so be careful.
;;  ;; Your init file should contain only one such instance.
;;  ;; If there is more than one, they won't work right.
;;  '(font-lock-comment-delimiter-face ((t (:inherit font-lock-comment-face :foreground "color-64"))))
;;  '(font-lock-comment-face ((t (:foreground "color-64"))))
;;  '(font-lock-function-name-face ((t (:foreground "brightcyan"))))
;;  '(font-lock-keyword-face ((t (:foreground "color-214"))))
;;  '(font-lock-string-face ((t (:foreground "yellow"))))
;;  '(font-lock-type-face ((t (:foreground "color-39"))))
;;  '(font-lock-variable-name-face ((t (:foreground "color-184")))))
(setq-default line-spacing 5)
(setq org-startup-truncated nil)
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(add-hook 'go-mode-hook (lambda()
       (add-hook 'before-save-hook' 'gofmt-before-save)
       (set (make-local-variable 'company-backends) '(company-go))
       (setq indent-tabs-mode nil)
       (setq c-basic-offset 4)
       (setq tab-width 4)))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; Comment/uncomment this line to enable MELPA Stable if desired.  See `package-archive-priorities`
;; and `package-pinned-packages`. Most users will not need or want to do this.
;; (add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(package-install 'julia-mode)
(require 'julia-mode)

(setq-default c-basic-offset 4)

(setq display-line-numbers-type 'relative) 
(global-display-line-numbers-mode)

