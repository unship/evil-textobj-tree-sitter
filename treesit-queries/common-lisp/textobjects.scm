; Ported from helix-editor/helix runtime/queries/common-lisp/textobjects.scm
; (helix HEAD a62d374fcb48). Capture names normalized from helix's
; .around/.inside convention to ETT's .outer/.inner.

[
  (comment)
  (block_comment)
] @comment.inner

(comment)+ @comment.outer
(block_comment) @comment.outer
