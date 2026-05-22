(function_declaration
  body: (_) @function.inner) @function.outer

(test_declaration (_) (block) @test.inner) @test.outer

; matches all of: struct, enum, union
; this unfortunately cannot be split up because
; of the way struct "container" types are defined
(variable_declaration (identifier) (struct_declaration
    (_) @class.inner)) @class.outer

(variable_declaration (identifier) (enum_declaration
    (_) @class.inner)) @class.outer

(variable_declaration (identifier) (enum_declaration
    (_) @class.inner)) @class.outer

(parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(arguments
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(comment) @comment.inner
(comment)+ @comment.outer

;;;; ported from queries/zig/textobjects.scm
;;;; captures added: loop.outer, loop.inner, block.outer, block.inner, statement.outer, conditional.outer, conditional.inner, call.outer, call.inner

(for_statement) @loop.outer

(for_statement
  body: (_) @loop.inner)

(while_statement) @loop.outer

(while_statement
  body: (_) @loop.inner)

(block) @block.outer

(block
  "{"
  _+ @block.inner
  "}")

(statement) @statement.outer

(if_statement) @conditional.outer

(if_statement
  condition: (_) @conditional.inner)

(if_statement
  body: (_) @conditional.inner)

(switch_expression) @conditional.outer

(switch_expression
  "("
  (_) @conditional.inner
  ")")

(switch_expression
  "{"
  _+ @conditional.inner
  "}")

(while_statement
  condition: (_) @conditional.inner)

(call_expression) @call.outer

(call_expression
  arguments: (arguments
    "("
    _+ @call.inner
    ")"))
