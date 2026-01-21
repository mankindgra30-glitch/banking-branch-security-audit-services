(define-map vulnerability-reports
  { report-id: uint }
  { branch-id: uint, severity: uint }
)

(define-map protocol-reviews
  { review-id: uint }
  { protocol-name: (string-ascii 40), score: uint }
)

(define-map staff-training
  { eval-id: uint }
  { employee: principal, certified: bool }
)

(define-map compliance-checks
  { check-id: uint }
  { branch-id: uint, compliant: bool }
)

(define-data-var report-counter uint u0)
(define-data-var review-counter uint u0)
(define-data-var training-counter uint u0)
(define-data-var compliance-counter uint u0)

(define-public (report-vulnerability (branch-id uint) (severity uint))
  (let ((report-id (+ (var-get report-counter) u1)))
    (map-insert vulnerability-reports
      { report-id: report-id }
      { branch-id: branch-id, severity: severity }
    )
    (var-set report-counter report-id)
    (ok report-id)
  )
)

(define-public (review-protocol (protocol-name (string-ascii 40)) (score uint))
  (let ((review-id (+ (var-get review-counter) u1)))
    (map-insert protocol-reviews
      { review-id: review-id }
      { protocol-name: protocol-name, score: score }
    )
    (var-set review-counter review-id)
    (ok review-id)
  )
)

(define-public (evaluate-training (employee principal) (certified bool))
  (let ((eval-id (+ (var-get training-counter) u1)))
    (map-insert staff-training
      { eval-id: eval-id }
      { employee: employee, certified: certified }
    )
    (var-set training-counter eval-id)
    (ok eval-id)
  )
)

(define-public (verify-compliance (branch-id uint) (compliant bool))
  (let ((check-id (+ (var-get compliance-counter) u1)))
    (map-insert compliance-checks
      { check-id: check-id }
      { branch-id: branch-id, compliant: compliant }
    )
    (var-set compliance-counter check-id)
    (ok check-id)
  )
)

(define-read-only (get-vulnerability-report (report-id uint))
  (ok (map-get? vulnerability-reports { report-id: report-id }))
)

(define-read-only (get-protocol-review (review-id uint))
  (ok (map-get? protocol-reviews { review-id: review-id }))
)

(define-read-only (get-training-record (eval-id uint))
  (ok (map-get? staff-training { eval-id: eval-id }))
)

(define-read-only (get-compliance-check (check-id uint))
  (ok (map-get? compliance-checks { check-id: check-id }))
)
