(function_definition
  body: (_) @function.inner) @function.outer

(function_declaration
  body: (_) @function.inner) @function.outer

(parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(comment) @comment.inner

(comment)+ @comment.outer

(table_constructor
  (field (_) @entry.inner) @entry.outer)

;;;; ported from queries/lua/textobjects.scm
;;;; captures added: block.inner, block.outer, call.outer

; block
(_
  (block) @block.inner) @block.outer

; call
(function_call) @call.outer
