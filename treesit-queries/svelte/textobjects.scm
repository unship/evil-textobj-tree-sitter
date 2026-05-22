; Ported from helix-editor/helix runtime/queries/svelte/textobjects.scm
; (helix HEAD a62d374fcb48). Helix uses "; inherits: html" to delegate to its
; HTML queries; Emacs treesit has no inheritance mechanism, so the parent
; queries are inlined here from ETT's own html/textobjects.scm.

(script_element (start_tag) (_) @xml-element.inner (end_tag))  @xml-element.outer

(style_element (start_tag) (_) @xml-element.inner (end_tag)) @xml-element.outer

(element (start_tag) (_)* @xml-element.inner (end_tag))

(element) @xml-element.outer

(comment) @comment.outer

;;;; ported from queries/svelte/textobjects.scm
;;;; captures added: block.outer, conditional.outer, block.inner, conditional.inner, loop.outer, loop.inner

; Svelte-specific text objects
; based on grammar defined at
; https://github.com/tree-sitter-grammars/tree-sitter-svelte
; if block
(if_statement) @block.outer @conditional.outer

(if_statement
  (if_start)
  .
  _+ @block.inner @conditional.inner
  .
  (if_end))

; each block
(each_statement) @block.outer @loop.outer

(each_statement
  (each_start)
  .
  _+ @block.inner @loop.inner
  .
  (each_end))

; key block
(key_statement) @block.outer

(key_statement
  (key_start)
  .
  _+ @block.inner
  .
  (key_end))

; await block
(await_statement) @block.outer

(await_statement
  (await_start)
  .
  _+ @block.inner
  .
  (await_end))

; snippet block
(snippet_statement) @block.outer

(snippet_statement
  (snippet_start)
  .
  _+ @block.inner
  .
  (snippet_end))
