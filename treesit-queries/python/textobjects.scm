(function_definition
  body: (block)? @function.inner) @function.outer

(class_definition
  body: (block)? @class.inner) @class.outer

(parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)
  
(lambda_parameters
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(argument_list
  ((_) @parameter.inner . ","? @parameter.outer) @parameter.outer)

(comment) @comment.inner

(comment)+ @comment.outer

((function_definition
   name: (identifier) @_name
   body: (block)? @test.inner) @test.outer
 (#match? "^test_" @_name))

(list
  (_) @entry.outer)

(tuple
  (_) @entry.outer)

(set
  (_) @entry.outer)

(pair
  (_) @entry.inner) @entry.outer

;; Additional queries

(for_statement
 body: (_) @loop.inner) @loop.outer

(while_statement
 body: (_) @loop.inner) @loop.outer

(if_statement
 consequence: (_) @conditional.inner) @conditional.outer

;;;; ported from queries/python/textobjects.scm
;;;; captures added: @block.inner, @block.outer, @statement.outer, @call.inner, @call.outer, @return.inner, @return.outer, @number.inner, @assignment.inner, @assignment.outer, @assignment.lhs, @assignment.rhs

(_
  (block) @block.inner) @block.outer

(block
  (_) @statement.outer)

(module
  (_) @statement.outer)

(call) @call.outer

(call
  arguments: (argument_list
    .
    "("
    _+ @call.inner
    ")"))

(return_statement
  (_)? @return.inner) @return.outer

[
  (integer)
  (float)
] @number.inner

(assignment
  left: (_) @assignment.lhs
  right: (_) @assignment.inner @assignment.rhs) @assignment.outer

(assignment
  left: (_) @assignment.inner)

(augmented_assignment
  left: (_) @assignment.lhs
  right: (_) @assignment.inner @assignment.rhs) @assignment.outer

(augmented_assignment
  left: (_) @assignment.inner)