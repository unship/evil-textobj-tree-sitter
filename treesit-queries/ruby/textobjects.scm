; Class and Modules
(class
  body: (_)? @class.inner) @class.outer

(singleton_class
  value: (_)
  (_)+ @class.inner) @class.outer

(call
  receiver: (constant) @class_const
  method: (identifier) @class_method
  (#match? "Class" @class_const)
  (#match? "new" @class_method)
  (do_block (_)+ @class.inner)) @class.outer
  
(module
  body: (_)? @class.inner) @class.outer

; Functions and Blocks
(singleton_method
  body: (_)? @function.inner) @function.outer

(method
  body: (_)? @function.inner) @function.outer

(do_block
  body: (_)? @function.inner) @function.outer

(block
  body: (_)? @function.inner) @function.outer

; Parameters      
(method_parameters
  (_) @parameter.inner) @parameter.outer
        
(block_parameters 
  (_) @parameter.inner) @parameter.outer
        
(lambda_parameters 
  (_) @parameter.inner) @parameter.outer

; Comments
(comment) @comment.inner 
(comment)+ @comment.outer

(pair
  (_) @entry.inner) @entry.outer

(array
  (_) @entry.outer)

(string_array
  (_) @entry.outer)

(symbol_array
  (_) @entry.outer)

;;;; ported from queries/ruby/textobjects.scm
;;;; captures added: block.inner, block.outer, regex.inner, regex.outer

(block
  body: (block_body) @block.inner)

(block) @block.outer

(do_block
  body: (body_statement) @block.inner)

(do_block) @block.outer

(regex
  (string_content) @regex.inner) @regex.outer
