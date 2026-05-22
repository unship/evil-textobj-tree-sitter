(comment) @comment.outer @comment.inner

;;;; ported from queries/heex/textobjects.scm
;;;; captures added: function.outer, function.inner, attribute.inner, attribute.outer

(tag) @function.outer

(tag
  (start_tag)
  .
  (_) @function.inner
  .
  (end_tag))

(attribute_value) @attribute.inner

(attribute) @attribute.outer

(tag
  (start_tag)
  _+ @function.inner
  (end_tag))
