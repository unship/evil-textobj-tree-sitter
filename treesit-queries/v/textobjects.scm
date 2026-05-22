(function_declaration
  body: (block)? @function.inner) @function.outer

((function_declaration
   name: (identifier) @_name
   body: (block)? @test.inner) @test.outer
 (#match? "^test" @_name))

(function_literal
  body: (block)? @function.inner) @function.outer

(parameter_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(call_expression
  (argument_list
    ((_) @parameter.inner) @parameter.outer))

(struct_declaration
    (struct_field_declaration) @class.inner) @class.outer

(struct_field_declaration
  ((_) @parameter.inner) @parameter.outer)

[(line_comment) (block_comment)] @comment.inner
[(line_comment)+ (block_comment)+] @comment.outer

;;;; ported from queries/v/textobjects.scm
;;;; captures added: assignment.lhs, assignment.rhs, assignment.inner, block.inner, block.outer, call.outer, call.inner, conditional.inner, conditional.outer, loop.inner, loop.outer, number.inner, return.inner, return.outer, statement.outer

; assignment
[
  (var_declaration
    var_list: (_) @assignment.lhs
    expression_list: (_)* @assignment.rhs)
  (assignment_statement
    left: (_) @assignment.lhs
    right: (_)* @assignment.rhs)
]

[
  (var_declaration
    var_list: (_) @assignment.inner)
  (assignment_statement
    left: (_) @assignment.inner)
]

[
  (var_declaration
    expression_list: (_) @assignment.inner)
  (assignment_statement
    right: (_) @assignment.inner)
]

; block
(_
  (block
    .
    "{"
    _+ @block.inner
    "}")) @block.outer

; call
(call_expression) @call.outer

(call_expression
  arguments: (argument_list
    .
    "("
    _+ @call.inner
    ")"))

; conditional
(if_expression
  block: (block
    .
    "{"
    _+ @conditional.inner
    "}")?) @conditional.outer

; loop
(for_statement
  body: (block
    .
    "{"
    _+ @loop.inner
    "}")?) @loop.outer

[
  (int_literal)
  (float_literal)
] @number.inner

; return
(return_statement
  (_)* @return.inner) @return.outer

; statements
(block
  (_) @statement.outer)

