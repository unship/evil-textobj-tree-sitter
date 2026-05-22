(comment) @comment.inner
(comment)+ @comment.outer

(function_arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(attribute
  (_) @entry.inner) @entry.outer

(tuple
  (_) @entry.outer)

;;;; ported from queries/hcl/textobjects.scm
;;;; captures added: assignment.lhs, assignment.rhs, assignment.outer, assignment.inner, block.inner, block.outer, statement.outer, call.inner, call.outer, conditional.inner, conditional.outer, loop.inner, loop.outer, number.inner
(attribute
  (identifier) @assignment.lhs
  (expression) @assignment.inner @assignment.rhs) @assignment.outer

(attribute
  (identifier) @assignment.inner)

(block
  (body)? @block.inner) @block.outer

(block
  (body
    (_) @statement.outer))

(function_call
  (function_arguments) @call.inner) @call.outer

(conditional
  (expression) @conditional.inner) @conditional.outer

(for_cond
  (expression) @conditional.inner) @conditional.outer

(for_expr
  (for_object_expr
    (for_intro) @loop.inner
    (expression) @loop.inner
    (expression) @loop.inner
    (for_cond)? @loop.inner)) @loop.outer

(for_expr
  (for_object_expr
    (for_intro) @loop.inner))

(for_expr
  (for_object_expr
    (expression) @loop.inner))

(for_expr
  (for_tuple_expr
    (for_intro) @loop.inner
    (expression) @loop.inner
    (for_cond)? @loop.inner)) @loop.outer

(for_expr
  (for_tuple_expr
    (for_intro) @loop.inner))

(for_expr
  (for_tuple_expr
    (expression) @loop.inner))

(numeric_lit) @number.inner
