(function_definition
  body: (_) @function.inner) @function.outer

(command
  argument: (_) @parameter.inner)

(comment) @comment.inner

(comment)+ @comment.outer

(array
  (_) @entry.outer)

;;;; ported from queries/bash/textobjects.scm
;;;; captures added: conditional.outer, conditional.inner, loop.inner, loop.outer, regex.inner, number.inner, assignment.outer, assignment.inner, assignment.lhs, assignment.rhs

(case_statement) @conditional.outer

(if_statement
  (_) @conditional.inner) @conditional.outer

(for_statement
  (_) @loop.inner) @loop.outer

(while_statement
  (_) @loop.inner) @loop.outer

(regex) @regex.inner

((word) @number.inner
  (#match? @number.inner "^[0-9]+$"))

(variable_assignment) @assignment.outer

(variable_assignment
  name: (_) @assignment.inner @assignment.lhs)

(variable_assignment
  value: (_) @assignment.inner @assignment.rhs)
