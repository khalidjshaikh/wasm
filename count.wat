;; count.wat — WebAssembly module that counts from 1 to 10
;;
;; Exports:
;;   memory  - 1 page of linear memory for results
;;   count   - () -> ()  writes numbers 1..10 as i32 at offsets 0,4,8,...36
;;   get     - (i32) -> i32  returns the n-th number (0-indexed)

(module
  (memory (export "memory") 1)

  ;; Store numbers 1 to 10 into linear memory as consecutive i32 values
  (func (export "count")
    (local $i    i32)   ;; loop counter (1..10)
    (local $addr i32)   ;; current write offset in memory

    (local.set $i    (i32.const 1))
    (local.set $addr (i32.const 0))

    (loop $loop
      (i32.store (local.get $addr) (local.get $i))

      (local.set $addr (i32.add (local.get $addr) (i32.const 4)))
      (local.set $i    (i32.add (local.get $i)    (i32.const 1)))

      (br_if $loop (i32.le_u (local.get $i) (i32.const 10)))
    )
  )

  ;; Return the i32 at offset n*4 (0-indexed)
  (func (export "get") (param $n i32) (result i32)
    (i32.load (i32.shl (local.get $n) (i32.const 2)))
  )
)
