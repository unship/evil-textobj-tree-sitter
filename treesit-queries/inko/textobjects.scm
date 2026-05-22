(class
  body: (_) @class.inner) @class.outer

(trait
  body: (_) @class.inner) @class.outer

(method
  body: (_) @function.inner) @function.outer

(reopen_class
  body: (_) @class.inner) @class.outer

(implement_trait
  body: (_) @class.inner) @class.outer

(external_function
  body: (_) @function.inner) @function.outer

(closure
  body: (_) @function.inner) @function.outer

(arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(type_arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(line_comment) @comment.inner

(line_comment)+ @comment.outer

(array (_) @entry.outer)

(tuple (_) @entry.outer)

(tuple_pattern (_) @entry.outer)

(define_field (_) @entry.inner) @entry.outer

;;;; ported from queries/inko/textobjects.scm
;;;; captures added: @loop.inner, @loop.outer, @conditional.inner, @conditional.outer, @call.outer, @call.inner, @return.inner, @return.outer, @block.inner, @block.outer, @number.inner, @assignment.lhs, @assignment.inner, @assignment.rhs, @assignment.outer

(while
  body: (block
    .
    "{"
    _+ @loop.inner
    "}")) @loop.outer

(while
  condition: (_) @conditional.inner)

(if
  alternative: (_
    (_) @conditional.inner)?) @conditional.outer

(call) @call.outer

(call
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")"))

(return
  (_)? @return.inner) @return.outer

(block
  (_)? @block.inner) @block.outer

[
  (integer)
  (float)
] @number.inner

(identifier_pattern
  name: (_) @assignment.lhs
  type: (_) @assignment.inner @assignment.rhs) @assignment.outer

