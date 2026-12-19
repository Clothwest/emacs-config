(require 'project)
(require 'cl-generic)
(require 'seq)
(require 'subr-x)

;;; .project.eld

;;; project patterns
(defconst cloth/project/metadata-file-patterns
  (list "./.*cep"
        "./.cloth/.*cep"))

;;; project disabled patterns
(defconst cloth/project/not-project-file-patterns
  (list "./.*cep-not"))

;;; helper functions

(defun cloth/project/find-file (patterns dir)
  (seq-some
   (lambda (pattern)
     (seq-find #'file-regular-p
               (file-expand-wildcards
                (expand-file-name pattern dir))))
   patterns))

(defun cloth/project/is-root (dir)
  (and
   (cloth/project/find-file
    cloth/project/metadata-file-patterns
    dir)
   ;; root disabled
   (not (cloth/project/find-file
         cloth/project/not-project-file-patterns
         dir))))

(defun cloth/project/read-metadata (file)
  "Read ignore patterns from FILE, one per line."
  (when (and file (file-regular-p file))
    (with-temp-buffer
      (insert-file-contents file)
      (goto-char (point-min))
      (let (patterns)
        (while (not (eobp))
          (let ((line
                 (string-trim
                  (buffer-substring-no-properties
                   (line-beginning-position)
                   (line-end-position)))))
            (unless (or (string-empty-p line)
                        (string-prefix-p "#" line))
              (push line patterns)))
          (forward-line 1))
        (nreverse patterns)))))

;;; project functions

(defun cloth/project/find-project (start-dir)
  (let ((root
         (locate-dominating-file
          start-dir
          (lambda (dir)
            (or (cloth/project/is-root dir)
                (file-directory-p
                 (expand-file-name ".git" dir)))))))
    (when (and root (cloth/project/is-root root))
      (list 'cloth-project
            :root
            (expand-file-name root)))))

(cl-defmethod project-root ((project (head cloth-project)))
  (plist-get (cdr project) :root))

(cl-defmethod project-ignores ((project (head cloth-project)) _dir)
  (append (cloth/project/read-metadata
           (cloth/project/find-file
            cloth/project/metadata-file-patterns
            (project-root project)))
          (cl-call-next-method)))

(add-hook 'project-find-functions #'cloth/project/find-project)

(provide 'cloth-project)
