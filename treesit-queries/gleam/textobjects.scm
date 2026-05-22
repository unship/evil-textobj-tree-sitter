(function
  parameters: (function_parameters (function_parameter)? @parameter.inner)
  body: (block) @function.inner) @function.outer

(anonymous_function
  body: (block) @function.inner) @function.outer

((function
   name: (identifier) @_name
   body: (block) @test.inner) @test.outer
 (#match? "_test$" @_name))

;;;; ported from queries/gleam/textobjects.scm
;;;; captures added: assignment.lhs, assignment.inner, assignment.rhs, assignment.outer, block.inner, block.outer, call.inner, call.outer, class.inner, class.outer, comment.outer, conditional.inner, conditional.outer, number.inner, parameter.outer, return.inner, return.outer, statement.outer

; assignments
(let
  pattern: (_) @assignment.lhs @assignment.inner
  value: (_) @assignment.rhs) @assignment.outer

; block
(block
  "{"
  .
  _+ @block.inner
  .
  "}") @block.outer

; calls
(function_call
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")")) @call.outer

; class
(type_definition
  (data_constructors) @class.inner) @class.outer

; comment
(comment) @comment.outer

; conditionals
(case
  clauses: (case_clauses
    (case_clause) @conditional.inner)) @conditional.outer

; numbers
[
  (integer)
  (float)
] @number.inner

; parameters in functions declarations
(function_parameters
  "," @parameter.outer
  .
  (function_parameter) @parameter.inner @parameter.outer)

; returns
(function
  body: (block
    (_) @return.inner @return.outer .))

; statements
(block
  (_) @statement.outer)
