[
  (macro_def)
  (function_def)
] @function.outer

(argument) @parameter.inner

[
  (bracket_comment)
  (line_comment)
] @comment.inner

(line_comment)+ @comment.outer

(bracket_comment) @comment.outer

;;;; ported from queries/cmake/textobjects.scm
;;;; captures added: @function.inner, @conditional.outer, @conditional.inner, @loop.outer, @loop.inner, @call.outer, @call.inner

(function_def
  .
  (function_command)
  _+ @function.inner
  (endfunction_command) .)

(if_condition) @conditional.outer

(if_condition
  .
  (if_command)
  _+ @conditional.inner
  (endif_command) .)

(foreach_loop) @loop.outer

(foreach_loop
  .
  (foreach_command)
  _+ @loop.inner
  (endforeach_command) .)

(normal_command) @call.outer

(normal_command
  "("
  _+ @call.inner
  ")")
