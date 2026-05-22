; Ported from helix-editor/helix runtime/queries/svelte/textobjects.scm
; (helix HEAD a62d374fcb48). Helix uses "; inherits: html" to delegate to its
; HTML queries; Emacs treesit has no inheritance mechanism, so the parent
; queries are inlined here from ETT's own html/textobjects.scm.

(script_element (start_tag) (_) @xml-element.inner (end_tag))  @xml-element.outer

(style_element (start_tag) (_) @xml-element.inner (end_tag)) @xml-element.outer

(element (start_tag) (_)* @xml-element.inner (end_tag))

(element) @xml-element.outer

(comment) @comment.outer
