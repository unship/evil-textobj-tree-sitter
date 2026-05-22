(arguments ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)
(function_arguments ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(lambda expression: (_) @function.inner) @function.outer
(function_definition (block) @function.inner) @function.outer

(class_definition) @class.inner @class.outer

(comment) @comment.inner @comment.outer

;;;; ported from queries/matlab/textobjects.scm
;;;; captures added: block.inner, block.outer, statement.outer, call.inner, call.outer, conditional.inner, conditional.outer, loop.inner, loop.outer, number.inner, return.inner, return.outer, assignment.lhs, assignment.rhs, assignment.outer

(_
  (block) @block.inner) @block.outer

(block
  (_) @statement.outer)

(source_file
  (_) @statement.outer)

(function_call
  (arguments)? @call.inner) @call.outer

(command) @call.outer

(command
  (command_argument)+ @call.inner)

(if_statement
  (block) @conditional.inner) @conditional.outer

(if_statement
  (elseif_clause
    (block) @conditional.inner))

(if_statement
  (else_clause
    (block) @conditional.inner))

(switch_statement
  (case_clause
    (block) @conditional.inner)) @conditional.outer

(switch_statement
  (otherwise_clause
    (block) @conditional.inner))

(for_statement
  (block) @loop.inner) @loop.outer

(while_statement
  (block) @loop.inner) @loop.outer

(try_statement
  (block) @conditional.inner) @conditional.outer

(catch_clause
  (block) @conditional.inner)

(number) @number.inner

(_
  (return_statement) @return.inner @return.outer)

(assignment
  left: (_) @assignment.lhs
  (_) @assignment.rhs) @assignment.outer
