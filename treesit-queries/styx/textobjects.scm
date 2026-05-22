; Ported from helix-editor/helix runtime/queries/styx/textobjects.scm
; (helix HEAD a62d374fcb48). Capture names normalized from .around/.inside
; to .outer/.inner.

[(line_comment) (doc_comment)] @comment.inner

(line_comment)+ @comment.outer
(doc_comment)+ @comment.outer

(entry value: (_) @entry.inner) @entry.outer
