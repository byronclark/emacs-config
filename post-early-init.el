;;; post-early-init.el --- Configuration before interface loads -*- no-byte-compile: t; lexical-binding: t; -*-

(defvar byronc/emacs-local-dir (expand-file-name "~/.emacs.local/"))

(defvar byronc/emacs-local-early-dir (expand-file-name "early-init" byronc/emacs-local-dir))

(when (file-exists-p byronc/emacs-local-early-dir)
  (mapc 'load (directory-files byronc/emacs-local-early-dir 't "^[^#\.].*\\.el$")))
