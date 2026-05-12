;; 1. Limpando a interface e Configurações Básicas
(setq inhibit-startup-screen t)
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode t)
(setq-default tab-width 4)
(setq-default cursor-type 'bar)      ; Cursor em barra vertical
(electric-pair-mode 1)               ; Auto-fechamento de parênteses/aspas
(show-paren-mode 1)                  ; Destaca o parêntese correspondente

;; Desabilita a janela de Warnings irritante (só mostra se for um Error grave)
(setq warning-minimum-level :error)

;; 2. Configurando o Repositório de Pacotes (MELPA e GNU) e use-package
(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu" . "https://elpa.gnu.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/packages/")))
(package-initialize)

;; Atualiza a lista de pacotes local para encontrar as dependências mais novas (como o compat-30)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t) ; Sempre baixa o pacote se não estiver instalado

;; 3. O Stack de Navegação (Fuzzy Finder moderno)
(use-package vertico
  :init (vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :init (marginalia-mode)) ; Adiciona descrições ricas nas buscas

;; 4. Autocompletar no código
(use-package corfu
  :custom
  (corfu-auto t)          ; Autocompletar automático
  (corfu-quit-no-match t) ; Sai do menu se não houver match
  :init
  (global-corfu-mode))

;; 5. O melhor cliente Git do mundo
(use-package magit
  :bind ("C-x g" . magit-status))

;; 6. LSP (Eglot - Nativo no Emacs 29+)
(use-package eglot
  :ensure nil ; nil porque já é nativo
  :hook ((python-mode . eglot-ensure)
         (js-mode . eglot-ensure)
         (c-mode . eglot-ensure)))

;; 7. Tema Dracula
(use-package dracula-theme
  :ensure t
  :config
  (load-theme 'dracula t))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("8c7e832be864674c220f9a9361c851917a93f921fedb7717b1b5ece47690c098" default))
 '(package-selected-packages
   '(doom-themes magit corfu marginalia orderless vertico use-package pkg-info flycheck ess auto-package-update auto-complete)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
