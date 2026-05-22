
(class_definition
  (body) @class.inner) @class.outer

(function_definition
  (body) @function.inner) @function.outer

(lambda (body) @function.inner) @function.outer

(parameters 
  [
    (identifier)
    (typed_parameter)
    (default_parameter)    
    (typed_default_parameter)  
  ] @parameter.inner @parameter.outer)

(arguments (_expression) @parameter.inner @parameter.outer)

[
  (const_statement)
  (variable_statement)
  (pair)
  (enumerator)
] @entry.outer

(comment) @comment.inner
(comment)+ @comment.outer

;;;; ported from queries/gdscript/textobjects.scm
;;;; captures added: conditional.inner, conditional.outer, loop.inner, loop.outer

(if_statement
  body: (_) @conditional.inner) @conditional.outer

(if_statement
  alternative: (_
    (_) @conditional.inner)?) @conditional.outer

(if_statement
  condition: (_) @conditional.inner)

[
  (for_statement)
  (while_statement)
] @loop.outer

(while_statement
  body: (_) @loop.inner)

(for_statement
  body: (_) @loop.inner)
