(module
  (memory (export "memory") 1)

  (func (export "partone") (param $ptr i32) (param $len i32) (result i64)
    (local $end i32) (local $next i32) (local $digit i32) (local $id i32) (local $has-id i32)
    (local $entry i32) (local $count i32) (local $best i32) (local $best-count i32)
    (local $rank i32) (local $product i64)

    (local.set $end (i32.add (local.get $ptr) (local.get $len)))
    (local.set $next (local.get $end))

    (loop $parse
      (local.set $digit
        (if (result i32) (i32.eq (local.get $ptr) (local.get $end))
          (then (i32.const -1)) ;; eof as sep for last id 
          (else (i32.sub (i32.load8_u (local.get $ptr)) (i32.const 48)))))
      (if (i32.lt_u (local.get $digit) (i32.const 10))
        (then
          (local.set $id (i32.add (i32.mul (local.get $id) (i32.const 10)) (local.get $digit)))
          (local.set $has-id (i32.const 1)))
        (else
          (if (local.get $has-id)
            (then
              (local.set $entry (local.get $end))
              (block $done
                (block $append
                  (loop $search
                    (br_if $append (i32.eq (local.get $entry) (local.get $next)))
                    (if (i32.eq (i32.load (local.get $entry)) (local.get $id))
                      (then
                        (i32.store offset=4 (local.get $entry)
                          (i32.add (i32.load offset=4 (local.get $entry)) (i32.const 1)))
                        (br $done)))
                    (local.set $entry (i32.add (local.get $entry) (i32.const 8)))
                    (br $search)))
                (local.set $next (i32.add (local.get $entry) (i32.const 8)))
                (if (i32.gt_u (local.get $next) (i32.shl (memory.size) (i32.const 16)))
                  (then (drop (memory.grow (i32.const 1)))))
                (i32.store (local.get $entry) (local.get $id))
                (i32.store offset=4 (local.get $entry) (i32.const 1)))
              (local.set $id (i32.const 0))
              (local.set $has-id (i32.const 0))))))
      (local.set $ptr (i32.add (local.get $ptr) (i32.const 1)))
      (br_if $parse (i32.le_u (local.get $ptr) (local.get $end))))

    (local.set $product (i64.const 1))
    (block $out
      (loop $pick
        (local.set $entry (local.get $end))
        (local.set $best-count (i32.const 0))
        (block $found
          (loop $scan
            (br_if $found (i32.eq (local.get $entry) (local.get $next)))
            (local.set $count (i32.load offset=4 (local.get $entry)))
            (if (i32.gt_u (local.get $count) (local.get $best-count))
              (then
                (local.set $best (local.get $entry))
                (local.set $best-count (local.get $count))))
            (local.set $entry (i32.add (local.get $entry) (i32.const 8)))
            (br $scan)))
        (if (i32.eqz (local.get $best-count))
          (then
            (local.set $product (i64.const 0))
            (br $out)))
        (local.set $product
          (i64.mul (local.get $product) (i64.extend_i32_u (i32.load (local.get $best)))))
        (i32.store offset=4 (local.get $best) (i32.const 0))
        (local.set $rank (i32.add (local.get $rank) (i32.const 1)))
        (br_if $pick (i32.lt_u (local.get $rank) (i32.const 3)))))
    (local.get $product))

  ;; same as pi1
  (func (export "parttwo") (param $ptr i32) (param $len i32) (result i64)
    (local $end i32) (local $next i32) (local $digit i32) (local $id i32) (local $has-id i32)
    (local $entry i32) (local $count i32) (local $best i32) (local $best-count i32)
    (local $rank i32) (local $product i64)

       (local.set $end (i32.add (local.get $ptr) (local.get $len)))
    (local.set $next (local.get $end))

    (loop $parse
      (local.set $digit
        (if (result i32) (i32.eq (local.get $ptr) (local.get $end))
          (then (i32.const -1)) 
          (else (i32.sub (i32.load8_u (local.get $ptr)) (i32.const 48)))))
      (if (i32.lt_u (local.get $digit) (i32.const 10))
        (then
          (local.set $id (i32.add (i32.mul (local.get $id) (i32.const 10)) (local.get $digit)))
          (local.set $has-id (i32.const 1)))
        (else
          (if (local.get $has-id)
            (then
              (local.set $entry (local.get $end))
              (block $done
                (block $append
                  (loop $search
                    (br_if $append (i32.eq (local.get $entry) (local.get $next)))
                    (if (i32.eq 
                          (i32.load (local.get $entry)) 
                          (local.get $id))
                      (then
                        (i32.store offset=4 (local.get $entry)
                          (i32.add (i32.load offset=4 (local.get $entry)) (i32.const 1)))
                        (br $done)))
                    (local.set $entry (i32.add (local.get $entry) (i32.const 8)))
                    (br $search)))
                (local.set $next (i32.add (local.get $entry) (i32.const 8)))
                (if (i32.gt_u (local.get $next) (i32.shl (memory.size) (i32.const 16)))
                  (then (drop (memory.grow (i32.const 1)))))
                (i32.store (local.get $entry) (local.get $id))
                (i32.store offset=4 (local.get $entry) (i32.const 1)))
              (local.set $id (i32.const 0))
              (local.set $has-id (i32.const 0))))))
      (local.set $ptr (i32.add (local.get $ptr) (i32.const 1)))
      (br_if $parse (i32.le_u (local.get $ptr) (local.get $end))))

    (local.set $product (i64.const 1))
    (block $out
      (loop $pick
        (local.set $entry (local.get $end))
        (local.set $best-count (i32.const -1)) ;; reverse

        (block $found
          (loop $scan
            (br_if $found (i32.eq (local.get $entry) (local.get $next)))
            (local.set $count (i32.load offset=4 (local.get $entry)))
            (if (i32.and 
                  (i32.ne (local.get $count) (i32.const 0)) ;; not eq 
                  (i32.lt_u (local.get $count) (local.get $best-count)) ;; less than

                  )
              (then
                (local.set $best (local.get $entry))
                (local.set $best-count (local.get $count))))
            (local.set $entry (i32.add (local.get $entry) (i32.const 8)))
            (br $scan)))
        (if (i32.eq (local.get $best-count) (i32.const -1))
          (then
            (local.set $product (i64.const 0))
            (br $out)))
        (local.set $product
          (i64.mul (local.get $product) (i64.extend_i32_u (i32.load (local.get $best)))))
        (i32.store offset=4 (local.get $best) (i32.const 0))
        (local.set $rank (i32.add (local.get $rank) (i32.const 1)))
        (br_if $pick (i32.lt_u (local.get $rank) (i32.const 3)))))
    (local.get $product))
)
