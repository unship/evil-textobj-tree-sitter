(script_element (start_tag) (_) @xml-element.inner (end_tag))  @xml-element.outer

(style_element (start_tag) (_) @xml-element.inner (end_tag)) @xml-element.outer

(element (start_tag) (_)* @xml-element.inner (end_tag))

(element) @xml-element.outer

(comment) @comment.outer

;;;; ported from queries/html/textobjects.scm
;;;; captures added: function.outer, function.inner, attribute.inner, attribute.outer, class.outer, class.inner

(element) @function.outer

(element
  (start_tag)
  .
  (_) @function.inner
  .
  (end_tag))

(attribute_value) @attribute.inner

(attribute) @attribute.outer

(element
  (start_tag)
  _+ @function.inner
  (end_tag))

(script_element) @function.outer

(script_element
  (start_tag)
  .
  (_) @function.inner
  .
  (end_tag))

(style_element) @function.outer

(style_element
  (start_tag)
  .
  (_) @function.inner
  .
  (end_tag))

((element
  (start_tag
    (tag_name) @_tag)) @class.outer
  (#match? @_tag "^(html|section|h[0-9]|header|title|head|body)$"))

((element
  (start_tag
    (tag_name) @_tag)
  .
  (_) @class.inner
  .
  (end_tag))
  (#match? @_tag "^(html|section|h[0-9]|header|title|head|body)$"))

((element
  (start_tag
    (tag_name) @_tag)
  _+ @class.inner
  (end_tag))
  (#match? @_tag "^(html|section|h[0-9]|header|title|head|body)$"))
