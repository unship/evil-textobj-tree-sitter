(method_declaration
  body: (_)? @function.inner) @function.outer

(constructor_declaration
  body: (_) @function.inner) @function.outer

(interface_declaration
  body: (_) @class.inner) @class.outer

(class_declaration
  body: (_) @class.inner) @class.outer

(record_declaration
  body: (_) @class.inner) @class.outer

(enum_declaration
  body: (_) @class.inner) @class.outer

(formal_parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(type_parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(type_arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(argument_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

[
  (line_comment)
  (block_comment)
] @comment.inner

(line_comment)+ @comment.outer

(block_comment) @comment.outer

(array_initializer
  (_) @entry.outer)

(enum_body
  (enum_constant) @entry.outer)

;;;; ported from queries/java/textobjects.scm
;;;; captures added: @return.inner @return.outer @loop.inner @loop.outer @conditional.inner @conditional.outer @block.outer @call.outer @call.inner @number.inner @statement.outer

(return_statement
  (_)? @return.inner) @return.outer

(for_statement
  body: (_)? @loop.inner) @loop.outer

(enhanced_for_statement
  body: (_)? @loop.inner) @loop.outer

(while_statement
  body: (_)? @loop.inner) @loop.outer

(do_statement
  body: (_)? @loop.inner) @loop.outer

(if_statement
  condition: (_
    (parenthesized_expression) @conditional.inner) @conditional.outer)

(if_statement
  consequence: (_)? @conditional.inner
  alternative: (_)? @conditional.inner) @conditional.outer

(switch_expression
  body: (_)? @conditional.inner) @conditional.outer

; blocks
(block) @block.outer

(method_invocation) @call.outer

(method_invocation
  arguments: (argument_list
    .
    "("
    _+ @call.inner
    ")"))

[
  (decimal_integer_literal)
  (decimal_floating_point_literal)
  (hex_integer_literal)
  (binary_integer_literal)
  (octal_integer_literal)
] @number.inner

; scopename
; statement
(statement) @statement.outer

(return_statement) @statement.outer
