(defun cloth/system/open-current-directory-in-explorer ()
  (interactive)
  (w32-shell-execute "open" default-directory))

(defun cloth/system/open-current-directory-in-powershell ()
  (interactive)
  (w32-shell-execute "open" "powershell.exe" nil 1))

(defun cloth/system/open-current-directory-in-cmd ()
  (interactive)
  (w32-shell-execute "open" "cmd.exe" nil 1))

;;; keybind
(global-set-key (kbd "C-c e") #'cloth/system/open-current-directory-in-explorer)
(global-set-key (kbd "C-c s") #'cloth/system/open-current-directory-in-powershell)
(global-set-key (kbd "C-c t") #'cloth/system/open-current-directory-in-cmd)

(provide 'cloth-system)
