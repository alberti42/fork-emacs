;;; nsfns-tests.el --- tests for nsfns.m -*- lexical-binding: t -*-

;; Copyright (C) 2026 Free Software Foundation, Inc.

;; This file is part of GNU Emacs.

;; GNU Emacs is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; GNU Emacs is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with GNU Emacs.  If not, see <https://www.gnu.org/licenses/>.

;;; Code:

(require 'ert)

(declare-function ns-frame-geometry "nsfns.m" (&optional frame))
(declare-function ns-frame-edges "nsfns.m" (&optional frame type))

(ert-deftest nsfns-tests-frame-geometry-not-ns ()
  "Test that a frame without an NS window has no geometry and no edges."
  (skip-unless (and (featurep 'ns) (not (display-graphic-p))))
  (should-not (ns-frame-geometry))
  (should-not (ns-frame-edges)))

;;; nsfns-tests.el ends here
