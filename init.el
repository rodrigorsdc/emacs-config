;;; init.el --- Configuração Portátil do Emacs (Arquivo Único) -*- lexical-binding: t; -*-

;; 1. Otimização de Performance (Inicialização)
;; Aumenta o limite do Garbage Collector para carregar mais rápido durante o boot
(setq gc-cons-threshold (* 50 1024 1024))
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 2 1024 1024))))

;; 2. Configurações Básicas de Interface
(setq inhibit-startup-screen t)
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode t)
(setq-default tab-width 4)
(setq-default cursor-type 'bar)
(electric-pair-mode 1)
(show-paren-mode 1)
(setq warning-minimum-level :error)

;; 3. Gerenciamento de Pacotes (Auto-instalação)
(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu" . "https://elpa.gnu.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/packages/")))
(package-initialize)

;; Bootstrap: Garante que o 'use-package' esteja instalado na primeira execução em uma máquina nova
(unless (package-installed-p 'use-package)
  (message "Nova máquina detectada! Instalando use-package...")
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
;; Garante que todos os pacotes definidos com use-package sejam baixados se faltarem
(setq use-package-always-ensure t)

;; 4. Stack de Navegação (Fuzzy Finder moderno)
(use-package vertico
  :init (vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :init (marginalia-mode))

;; 5. Autocompletar e Programação
(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-quit-no-match t)
  :init
  (global-corfu-mode))

(use-package magit
  :bind ("C-x g" . magit-status))

(use-package eglot
  :ensure nil ; Nativo no Emacs 29+
  :hook ((python-mode . eglot-ensure)
         (js-mode . eglot-ensure)
         (c-mode . eglot-ensure)))

;; 6. Aparência (Tema)
(use-package dracula-theme
  :config
  (load-theme 'dracula t))

;; 7. Lógica Condicional por Sistema Operacional
;; Útil para ajustar fontes ou teclas que mudam entre Linux, Mac e Windows
(cond
 ((eq system-type 'darwin) ; macOS
  (setq mac-command-modifier 'meta)) ; Usa Command como Alt/Meta
 ((eq system-type 'windows-nt) ; Windows
  ;; Ajustes para Windows aqui
  )
 (t ; Linux e outros
  ;; Ajustes para Linux aqui
  ))

;; O Emacs continuará escrevendo as variáveis de Customização abaixo desta linha
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
