(function_declaration
  body: (_) @function.inner) @function.outer

(function_expression
  body: (_) @function.inner) @function.outer

(arrow_function
  body: (_) @function.inner) @function.outer

(method_definition
  body: (_) @function.inner) @function.outer

(generator_function_declaration
  body: (_) @function.inner) @function.outer

(class_declaration
  body: (class_body) @class.inner) @class.outer

(class
  (class_body) @class.inner) @class.outer

(export_statement
  declaration: [
    (function_declaration) @function.outer
    (class_declaration) @class.outer 
  ])

(formal_parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(comment) @comment.inner

(comment)+ @comment.outer

(array 
  (_) @entry.outer)

(pair
  (_) @entry.inner) @entry.outer

(pair_pattern
  (_) @entry.inner) @entry.outer

;;;; ported from queries/ecma/textobjects.scm
;;;; captures added: @loop.inner, @loop.outer, @conditional.inner, @conditional.outer, @call.inner, @call.outer, @block.inner, @block.outer, @regex.inner, @regex.outer, @number.inner, @assignment.inner, @assignment.outer, @assignment.lhs, @assignment.rhs, @return.inner, @return.outer, @statement.outer

(for_in_statement
  body: (statement_block
    .
    "{"
    _+ @loop.inner
    "}")) @loop.outer

(for_statement
  body: (statement_block
    .
    "{"
    _+ @loop.inner
    "}")) @loop.outer

(while_statement
  body: (statement_block
    .
    "{"
    _+ @loop.inner
    "}")) @loop.outer

(do_statement
  body: (statement_block
    .
    "{"
    _+ @loop.inner
    "}")) @loop.outer

(if_statement
  consequence: (statement_block
    .
    "{"
    _+ @conditional.inner
    "}")) @conditional.outer

(if_statement
  alternative: (else_clause
    (statement_block
      .
      "{"
      _+ @conditional.inner
      "}"))) @conditional.outer

(if_statement) @conditional.outer

(switch_statement
  body: (_)? @conditional.inner) @conditional.outer

(call_expression) @call.outer

(call_expression
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")"))

(new_expression
  constructor: (identifier) @call.outer
  arguments: (arguments
    .
    "("
    _+ @call.inner
    ")") @call.outer)

(statement_block
  (_)* @block.inner) @block.outer

(regex
  (regex_pattern) @regex.inner) @regex.outer

(number) @number.inner

(lexical_declaration
  (variable_declarator
    name: (_) @assignment.lhs
    value: (_) @assignment.inner @assignment.rhs)) @assignment.outer

(variable_declarator
  name: (_) @assignment.inner)

(object
  (pair
    key: (_) @assignment.lhs
    value: (_) @assignment.inner @assignment.rhs) @assignment.outer)

(return_statement
  (_) @return.inner) @return.outer

(return_statement) @statement.outer

[
  (if_statement)
  (expression_statement)
  (for_statement)
  (while_statement)
  (do_statement)
  (for_in_statement)
  (export_statement)
  (lexical_declaration)
] @statement.outer
