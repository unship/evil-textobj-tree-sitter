[
  (generic_command)
] @function.outer

[
  (chapter)
  (part)
  (section)
  (subsection)
  (subsubsection)
  (paragraph)
  (subparagraph)
] @class.outer

;;;; ported from queries/latex/textobjects.scm
;;;; captures added: @block.inner, @block.outer, @frame.inner, @frame.outer, @call.outer, @call.inner, @class.inner

(generic_environment
  .
  (_)
  _+ @block.inner
  (_) .) @block.outer

((generic_environment
  (begin
    name: (curly_group_text
      (text) @_frame))
  _+ @frame.inner
  (_) .) @frame.outer
  (#eq? @_frame "frame"))

[
  (generic_command)
  (text_mode)
] @call.outer

(text_mode
  (curly_group
    "{"
    _+ @call.inner
    "}"))

(part
  text: (_)
  _+ @class.inner)

