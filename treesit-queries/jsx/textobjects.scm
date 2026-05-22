; See runtime/queries/ecma/README.md for more info.

; inherits: _jsx,_javascript,ecma

;;;; ported from queries/jsx/textobjects.scm
;;;; captures added: attribute.outer, attribute.inner

(jsx_attribute) @attribute.outer

(jsx_attribute
  (property_identifier)
  (_
    (_) @attribute.inner))
