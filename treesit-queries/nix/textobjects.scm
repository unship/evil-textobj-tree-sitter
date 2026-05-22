(comment) @comment.inner
(comment)+ @comment.outer

(formals
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(function_expression
  body: (_) @function.inner) @function.outer

(binding
  (_) @entry.inner) @entry.outer

;;;; ported from queries/nix/textobjects.scm
;;;; captures added: conditional.inner, conditional.outer, number.inner
(if_expression
  (_) @conditional.inner) @conditional.outer

[
  (integer_expression)
  (float_expression)
] @number.inner
