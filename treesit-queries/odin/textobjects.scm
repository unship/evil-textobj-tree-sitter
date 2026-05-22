(procedure_declaration (identifier) (procedure (block) @function.inner)) @function.outer
(procedure_declaration (identifier) (procedure (uninitialized) @function.inner)) @function.outer
(overloaded_procedure_declaration (identifier) @function.inner) @function.outer

(procedure_type (parameters (parameter (identifier) @parameter.inner) @parameter.outer))
(procedure (parameters (parameter (identifier) @parameter.inner) @parameter.outer))

((procedure_declaration
  (attributes (attribute "@" "(" (identifier) @attr_name ")"))
  (identifier) (procedure (block) @test.inner)) @test.outer
 (#match? "test" @attr_name))

(comment) @comment.inner
(comment)+ @comment.outer
(block_comment) @comment.inner
(block_comment)+ @comment.outer

(struct_declaration (identifier) "::") @class.outer
(enum_declaration (identifier) "::") @class.outer
(union_declaration (identifier) "::") @class.outer
(bit_field_declaration (identifier) "::") @class.outer
(const_declaration (identifier) "::" [(array_type) (distinct_type) (bit_set_type) (pointer_type)]) @class.outer

;;;; ported from queries/odin/textobjects.scm
;;;; captures added: return.outer, return.inner, call.outer, call.inner, block.outer, block.inner, class.inner, assignment.lhs, assignment.rhs, assignment.inner, assignment.outer, attribute.inner, attribute.outer, number.inner

(return_statement
  (_)? @return.inner) @return.outer

(member_expression
  (call_expression)) @call.outer

(call_expression
  function: (_)
  .
  argument: (_) @call.inner
  argument: (_) @call.inner .)

(block
  .
  "{"
  _+ @block.inner
  "}") @block.outer

(struct_declaration
  "{"
  _+ @class.inner
  "}") @class.outer

(union_declaration
  "{"
  _+ @class.inner
  "}") @class.outer

(enum_declaration
  "{"
  _+ @class.inner
  "}") @class.outer

(assignment_statement
  .
  (_) @assignment.lhs
  (_) @assignment.lhs
  .
  (_) @assignment.rhs @assignment.inner .) @assignment.outer

(attribute
  (_) @attribute.inner) @attribute.outer

(number) @number.inner
