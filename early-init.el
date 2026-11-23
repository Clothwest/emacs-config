(add-to-list 'default-frame-alist
             '(fullscreen . fullboth))

(add-hook 'before-init-hook
          (lambda ()
            (when (locate-library "gruber-darker-theme")
              (load-theme 'gruber-darker t))))
