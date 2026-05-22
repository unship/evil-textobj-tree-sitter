(function_definition (_)? @function.inner) @function.outer

(short_function_definition (_)? @function.inner) @function.outer

(macro_definition (_)? @function.inner) @function.outer

(struct_definition (_)? @class.inner) @class.outer

(abstract_definition (_)? @class.inner) @class.outer

(primitive_definition (_)? @class.inner) @class.outer

(parameter_list
  ; Match all children of parameter_list *except* keyword_parameters
  ([(identifier)
    (slurp_parameter)
    (optional_parameter)
    (typed_parameter)
    (tuple_expression)
    (interpolation_expression)
    (call_expression)]
  @parameter.inner . ","? @parameter.outer) @parameter.outer)

(keyword_parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(argument_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(type_parameter_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(line_comment) @comment.inner

(line_comment)+ @comment.outer

(block_comment) @comment.inner

(block_comment)+ @comment.outer

(_expression (macro_identifier
    (identifier) @_name
    (#match? "^(test|test_throws|test_logs|inferred|test_deprecated|test_warn|test_nowarn|test_broken|test_skip)$" @_name)
  )
  .
  (macro_argument_list) @test.inner) @test.outer

;;;; ported from queries/julia/textobjects.scm
;;;; captures added: block.inner, block.outer, conditional.inner, conditional.outer, loop.inner, loop.outer, call.inner, call.outer, assignment.lhs, assignment.inner, assignment.rhs, assignment.outer, regex.inner, regex.outer

; Blocks
(compound_statement) @block.outer

(compound_statement
  .
  (_) @block.inner
  (_)? @block.inner .)

(quote_statement) @block.outer

(quote_statement
  .
  (_) @block.inner
  (_)? @block.inner .)

(let_statement) @block.outer

(let_statement
  .
  (_) @block.inner
  (_)? @block.inner .)

; Conditionals
(if_statement
  condition: (_) @conditional.inner) @conditional.outer

(if_statement
  alternative: (elseif_clause
    condition: (_) @conditional.inner))

((if_statement
  condition: (_)
  .
  (_) @conditional.inner
  (_)? @conditional.inner
  .
  [
    "end"
    (elseif_clause)
    (else_clause)
  ]) @conditional.outer
  (elseif_clause
    condition: (_)
    .
    (_) @conditional.inner
    (_)? @conditional.inner .))

(else_clause
  .
  (_) @conditional.inner
  (_)? @conditional.inner .)

; Loops
(for_statement) @loop.outer

(for_statement
  .
  (_) @loop.inner
  (_)? @loop.inner .)

(while_statement
  condition: (_) @loop.inner) @loop.outer

(while_statement
  condition: (_)
  .
  (_) @loop.inner
  (_)? @loop.inner .)

; Calls
(call_expression) @call.outer

(call_expression
  (argument_list
    .
    "("
    .
    (_) @call.inner
    (_)? @call.inner
    .
    ")"))

(macrocall_expression) @call.outer

(macrocall_expression
  (argument_list
    .
    "("
    .
    (_) @call.inner
    (_)? @call.inner
    .
    ")"))

(broadcast_call_expression) @call.outer

(broadcast_call_expression
  (argument_list
    .
    "("
    .
    (_) @call.inner
    (_)? @call.inner
    .
    ")"))

; Assignment
(assignment
  .
  (_) @assignment.lhs
  (_) @assignment.inner @assignment.rhs .) @assignment.outer

(assignment
  .
  (_) @assignment.inner)

(compound_assignment_expression
  .
  (_) @assignment.lhs
  (_) @assignment.inner @assignment.rhs .) @assignment.outer

(compound_assignment_expression
  .
  (_) @assignment.inner)

; Regex
((prefixed_string_literal
  prefix: (identifier) @_prefix) @regex.inner @regex.outer
  (#eq? @_prefix "r"))
