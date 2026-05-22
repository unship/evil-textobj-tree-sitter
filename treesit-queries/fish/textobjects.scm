(function_definition) @function.outer

(comment) @comment.inner

(comment)+ @comment.outer

;;;; ported from queries/fish/textobjects.scm
;;;; captures added: assignment.lhs, assignment.inner, assignment.rhs, assignment.outer, block.outer, call.outer, conditional.inner, conditional.outer, function.inner, loop.inner, loop.outer, number.inner, parameter.outer, return.inner, return.outer, statement.outer

; assignment
(command
  name: (word) @_command
  argument: (word) @_varname @assignment.lhs @assignment.inner
  argument: (_)* @assignment.rhs
  (#not-match? @_varname "^[-].*")
  (#eq? @_command "set")) @assignment.outer

(command
  name: (word) @_name
  argument: (_)* @assignment.inner
  (#eq? @_name "set"))

; block
([
  (case_clause)
  (if_statement)
  (switch_statement)
  (else_clause)
  (for_statement)
  (while_statement)
]) @block.outer

; call
(command) @call.outer

; conditional
(if_statement
  (command) @conditional.inner) @conditional.outer

(switch_statement
  (_) @conditional.inner) @conditional.outer

; function
((function_definition) @function.inner @function.outer)

; loop
(for_statement
  (_) @loop.inner) @loop.outer

(while_statement
  condition: (command)
  (command) @loop.inner) @loop.outer

; number
[
  (integer)
  (float)
] @number.inner

; parameter
(command
  argument: (_) @parameter.outer)

; return
(return
  (_) @return.inner) @return.outer

; statement
(command) @statement.outer
