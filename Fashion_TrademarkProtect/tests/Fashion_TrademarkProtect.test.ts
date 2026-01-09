;; Fashion Design Protection Test Suite

;; Test accounts
(define-constant designer-1 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
(define-constant designer-2 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5)
(define-constant manufacturer 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG)
(define-constant retailer 'ST2JHG361ZXG51QTKY2NQCVBPPRRE2KZB1HR05NNC)
(define-constant buyer 'ST2NEB84ASENDXKYGJPQW86YXQCEFEX2ZQPG87ND)

;; ============================================================================
;; Test 1: Register Fashion Design
;; ============================================================================

(define-public (test-register-design)
    (let
        (
            (result (contract-call? .fashion-design-protection register-design
                "Couture Evening Gown"
                u"Elegant silk evening gown with hand-beaded bodice and flowing train"
                u1  ;; Apparel category
                0x1234567890abcdef1234567890abcdef1234567890abcdef1234567890abcdef
                "ipfs://QmSketch123/evening-gown"
                "ipfs://QmTechSpecs123/gown-patterns"
                u3  ;; Premium protection
                u63072000  ;; 2 years protection
                u1500  ;; 15% royalty
                u10000000  ;; 10 STX license fee
            ))
        )
        (print { test: "register-design", result: result })
        result
    )
)

;; ============================================================================
;; Test 2: Register Trademark
;; ============================================================================

(define-public (test-register-trademark)
    (let
        (
            (result (contract-call? .fashion-design-protection register-trademark
                "LUXE BRAND"
                u2  ;; Brand trademark
                0xabcdef1234567890abcdef1234567890abcdef1234567890abcdef1234567890
                "ipfs://QmLogo456/luxe-brand"
                u"Premium luxury fashion brand established 2024"
                u157680000  ;; 5 years protection
                "Global"
                "Class 25: Clothing, Footwear, Headwear"
            ))
        )
        (print { test: "register-trademark", result: result })
        result
    )
)

;; ============================================================================
;; Test 3: Add Design Collaborator
;; ============================================================================

(define-public (test-add-collaborator)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Collaborative Collection Dress"
                    u"Design created with co-designer"
                    u1 u1
                    0x2222222222222222222222222222222222222222222222222222222222222222
                    "ipfs://QmColab/dress"
                    "ipfs://QmSpecs/dress"
                    u2
                    u31536000
                    u2000
                    u8000000
                )))
            )
            (let
                (
                    (collab-result (contract-call? .fashion-design-protection add-design-collaborator
                        design-id
                        designer-2
                        "Co-Designer"
                        u4000  ;; 40% share
                    ))
                )
                (print { 
                    test: "add-collaborator",
                    design-id: design-id,
                    result: collab-result
                })
                collab-result
            )
        )
    )
)

;; ============================================================================
;; Test 4: Create Fashion Collection
;; ============================================================================

(define-public (test-create-collection)
    (let
        (
            (result (contract-call? .fashion-design-protection create-collection
                "Spring/Summer 2024"
                "Spring-Summer"
                u2024
                u"Fresh and vibrant collection inspired by Mediterranean landscapes"
                u10000  ;; Reveal timestamp
                "ipfs://QmCollection789/ss2024"
            ))
        )
        (print { test: "create-collection", result: result })
        result
    )
)

;; ============================================================================
;; Test 5: Add Design to Collection
;; ============================================================================

(define-public (test-add-to-collection)
    (begin
        (let
            (
                (collection-id (try! (contract-call? .fashion-design-protection create-collection
                    "Autumn/Winter 2024"
                    "Autumn-Winter"
                    u2024
                    u"Cozy and sophisticated autumn collection"
                    u15000
                    "ipfs://QmAW2024"
                )))
            )
            (let
                (
                    (design-id (try! (contract-call? .fashion-design-protection register-design
                        "Cashmere Coat"
                        u"Luxurious cashmere winter coat"
                        u1 u1
                        0x3333333333333333333333333333333333333333333333333333333333333333
                        "ipfs://QmCoat/sketch"
                        "ipfs://QmCoat/specs"
                        u2
                        u47304000
                        u1800
                        u15000000
                    )))
                )
                (let
                    (
                        (add-result (contract-call? .fashion-design-protection add-design-to-collection
                            collection-id
                            design-id
                            true  ;; Flagship piece
                        ))
                    )
                    (print { 
                        test: "add-to-collection",
                        collection-id: collection-id,
                        design-id: design-id,
                        result: add-result
                    })
                    add-result
                )
            )
        )
    )
)

;; ============================================================================
;; Test 6: Acquire Manufacturing License
;; ============================================================================

(define-public (test-acquire-license)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Designer Handbag"
                    u"Signature leather handbag with iconic hardware"
                    u2  ;; Accessories
                    0x4444444444444444444444444444444444444444444444444444444444444444
                    "ipfs://QmBag/design"
                    "ipfs://QmBag/construction"
                    u2
                    u63072000
                    u2000
                    u5000000
                )))
            )
            (let
                (
                    (license-result (contract-call? .fashion-design-protection acquire-license
                        design-id
                        u1  ;; Manufacturing license
                        "Italy"
                        u5000  ;; Production limit: 5000 units
                        u31536000  ;; 1 year
                    ))
                )
                (print { 
                    test: "acquire-license",
                    design-id: design-id,
                    result: license-result
                })
                license-result
            )
        )
    )
)

;; ============================================================================
;; Test 7: Pay Production Royalty
;; ============================================================================

(define-public (test-pay-royalty)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Signature Sneakers"
                    u"Limited edition designer sneakers"
                    u3  ;; Footwear
                    0x5555555555555555555555555555555555555555555555555555555555555555
                    "ipfs://QmSneaker/sketch"
                    "ipfs://QmSneaker/specs"
                    u2
                    u47304000
                    u1200
                    u3000000
                )))
            )
            (let
                (
                    (license-id (try! (contract-call? .fashion-design-protection acquire-license
                        design-id
                        u1
                        "USA"
                        u10000
                        u31536000
                    )))
                )
                (let
                    (
                        (royalty-result (contract-call? .fashion-design-protection pay-production-royalty
                            license-id
                            u1000  ;; 1000 units produced
                            u500000  ;; 0.5 STX revenue per unit
                        ))
                    )
                    (print { 
                        test: "pay-royalty",
                        license-id: license-id,
                        result: royalty-result
                    })
                    royalty-result
                )
            )
        )
    )
)

;; ============================================================================
;; Test 8: Register Authentic Item
;; ============================================================================

(define-public (test-register-authentic-item)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Luxury Watch"
                    u"Swiss-made luxury timepiece"
                    u2
                    0x6666666666666666666666666666666666666666666666666666666666666666
                    "ipfs://QmWatch/design"
                    "ipfs://QmWatch/specs"
                    u3
                    u94608000
                    u2500
                    u50000000
                )))
            )
            (let
                (
                    (auth-result (contract-call? .fashion-design-protection register-authentic-item
                        design-id
                        "WATCH-SN-123456789"
                        0x7777777777777777777777777777777777777777777777777777777777777777
                    ))
                )
                (print { 
                    test: "register-authentic-item",
                    design-id: design-id,
                    result: auth-result
                })
                auth-result
            )
        )
    )
)

;; ============================================================================
;; Test 9: Transfer Authentic Item
;; ============================================================================

(define-public (test-transfer-authentic-item)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Limited Edition Jacket"
                    u"Collector's edition leather jacket"
                    u1
                    0x8888888888888888888888888888888888888888888888888888888888888888
                    "ipfs://QmJacket/art"
                    "ipfs://QmJacket/tech"
                    u3
                    u63072000
                    u2000
                    u20000000
                )))
            )
            (let
                (
                    (verification-id (try! (contract-call? .fashion-design-protection register-authentic-item
                        design-id
                        "JACKET-LE-001"
                        0x9999999999999999999999999999999999999999999999999999999999999999
                    )))
                )
                (let
                    (
                        (transfer-result (contract-call? .fashion-design-protection transfer-authentic-item
                            verification-id
                            buyer
                            u15000000  ;; 15 STX sale price
                        ))
                    )
                    (print { 
                        test: "transfer-authentic-item",
                        verification-id: verification-id,
                        result: transfer-result
                    })
                    transfer-result
                )
            )
        )
    )
)

;; ============================================================================
;; Test 10: Verify Item Authenticity
;; ============================================================================

(define-public (test-verify-authenticity)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Signature Scarf"
                    u"Silk scarf with signature print"
                    u2
                    0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
                    "ipfs://QmScarf/design"
                    "ipfs://QmScarf/pattern"
                    u2
                    u31536000
                    u1500
                    u2000000
                )))
            )
            (let
                (
                    (verification-id (try! (contract-call? .fashion-design-protection register-authentic-item
                        design-id
                        "SCARF-001"
                        0xbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
                    )))
                )
                (let
                    (
                        (verify-result (contract-call? .fashion-design-protection verify-item-authenticity
                            verification-id
                            0xbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
                        ))
                    )
                    (print { 
                        test: "verify-authenticity",
                        verification-id: verification-id,
                        result: verify-result
                    })
                    verify-result
                )
            )
        )
    )
)

;; ============================================================================
;; Test 11: Report Counterfeit
;; ============================================================================

(define-public (test-report-counterfeit)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Designer Sunglasses"
                    u"Iconic aviator sunglasses"
                    u2
                    0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
                    "ipfs://QmGlasses/design"
                    "ipfs://QmGlasses/specs"
                    u2
                    u47304000
                    u1800
                    u5000000
                )))
            )
            (let
                (
                    (report-result (contract-call? .fashion-design-protection report-counterfeit
                        design-id
                        'ST-SUSPICIOUS-SELLER
                        "ipfs://QmEvidence/counterfeit-photos"
                        u"Selling fake sunglasses on unauthorized marketplace"
                    ))
                )
                (print { 
                    test: "report-counterfeit",
                    design-id: design-id,
                    result: report-result
                })
                report-result
            )
        )
    )
)

;; ============================================================================
;; Test 12: Link Trademark to Design
;; ============================================================================

(define-public (test-link-trademark)
    (begin
        (let
            (
                (trademark-id (try! (contract-call? .fashion-design-protection register-trademark
                    "ELEGANCE"
                    u2
                    0xdddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
                    "ipfs://QmElegance/logo"
                    u"Elegance brand for haute couture"
                    u94608000
                    "Europe"
                    "Class 25"
                )))
            )
            (let
                (
                    (design-id (try! (contract-call? .fashion-design-protection register-design
                        "Elegance Couture Dress"
                        u"Haute couture evening dress"
                        u1
                        0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
                        "ipfs://QmDress/sketch"
                        "ipfs://QmDress/pattern"
                        u3
                        u63072000
                        u2500
                        u30000000
                    )))
                )
                (let
                    (
                        (link-result (contract-call? .fashion-design-protection link-trademark-to-design
                            design-id
                            trademark-id
                            "Primary Brand Label"
                        ))
                    )
                    (print { 
                        test: "link-trademark",
                        design-id: design-id,
                        trademark-id: trademark-id,
                        result: link-result
                    })
                    link-result
                )
            )
        )
    )
)

;; ============================================================================
;; Test 13: Update Design Pricing
;; ============================================================================

(define-public (test-update-pricing)
    (begin
        (let
            (
                (design-id (try! (contract-call? .fashion-design-protection register-design
                    "Premium Boots"
                    u"Handcrafted leather boots"
                    u3
                    0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
                    "ipfs://QmBoots/design"
                    "ipfs://QmBoots/construction"
                    u2
                    u47304000
                    u1500
                    u8000000
                )))
            )
            (let
                (
                    (update-result (contract-call? .fashion-design-protection update-design-pricing
                        design-id
                        u12000000  ;; New license fee
                        u2000      ;; New royalty 20%
                    ))
                )
                (print { 
                    test: "update-pricing",
                    design-id: design-id,
                    result: update-result
                })
                update-result
            )
        )
    )
)

;; ============================================================================
;; Test 14: Register Design Lineage
;; ============================================================================

(define-public (test-register-lineage)
    (begin
        (let
            (
                (parent-design-id (try! (contract-call? .fashion-design-protection register-design
                    "Original Classic Coat"
                    u"Iconic trench coat design"
                    u1
                    0x1111111111111111111111111111111111111111111111111111111111111111
                    "ipfs://QmOriginal/coat"
                    "ipfs://QmOriginal/specs"
                    u3
                    u94608000
                    u2000
                    u25000000
                )))
            )
            (let
                (
                    (derived-design-id (try! (contract-call? .fashion-design-protection register-design
                        "Modern Reinterpretation Coat"
                        u"Contemporary version of classic design"
                        u1
                        0x2222222222222222222222222222222222222222222222222222222222222222
                        "ipfs://QmModern/coat"
                        "ipfs://QmModern/specs"
                        u2
                        u47304000
                        u1800
                        u15000000
                    )))
                )
                (let
                    (
                        (lineage-result (contract-call? .fashion-design-protection register-design-lineage
                            derived-design-id
                            parent-design-id
                            "Inspired By"
                            u500  ;; 5% tribute
                        ))
                    )
                    (print { 
                        test: "register-lineage",
                        parent: parent-design-id,
                        derived: derived-design-id,
                        result: lineage-result
                    })
                    lineage-result
                )
            )
        )
    )
)

;; ============================================================================
;; Test 15: Lock Collection
;; ============================================================================

(define-public (test-lock-collection)
    (begin
        (let
            (
                (collection-id (try! (contract-call? .fashion-design-protection create-collection
                    "Exclusive Capsule"
                    "Special"
                    u2024
                    u"Limited release capsule collection"
                    u20000
                    "ipfs://QmCapsule/collection"
                )))
            )
            (let
                (
                    (lock-result (contract-call? .fashion-design-protection lock-collection
                        collection-id
                    ))
                )
                (print { 
                    test: "lock-collection",
                    collection-id: collection-id,
                    result: lock-result
                })
                lock-result
            )
        )
    )
)

;; ============================================================================
;; Test 16: Renew Trademark
;; ============================================================================

(define-public (test-renew-trademark)
    (begin
        (let
            (
                (trademark-id (try! (contract-call? .fashion-design-protection register-trademark
                    "STYLE ICON"
                    u2
                    0x3333333333333333333333333333333333333333333333333333333333333333
                    "ipfs://QmStyle/brand"
                    u"Fashion brand for contemporary styles"
                    u31536000
                    "North America"
                    "Class 25"
                )))
            )
            (let
                (
                    (renew-result (contract-call? .fashion-design-protection renew-trademark
                        trademark-id
                        u31536000  ;; Extend by 1 year
                    ))
                )
                (print { 
                    test: "renew-trademark",
                    trademark-id: trademark-id,
                    result: renew-result
                })
                renew-result
            )
        )
    )
)

;; ============================================================================
;; Run All Tests
;; ============================================================================

(define-public (run-all-tests)
    (begin
        (print "=== Starting Fashion Design Protection Test Suite ===")
        
        (try! (test-register-design))
        (print "✓ Test 1: Register Design")
        
        (try! (test-register-trademark))
        (print "✓ Test 2: Register Trademark")
        
        (try! (test-add-collaborator))
        (print "✓ Test 3: Add Collaborator")
        
        (try! (test-create-collection))
        (print "✓ Test 4: Create Collection")
        
        (try! (test-add-to-collection))
        (print "✓ Test 5: Add to Collection")
        
        (try! (test-update-pricing))
        (print "✓ Test 13: Update Pricing")
        
        (try! (test-lock-collection))
        (print "✓ Test 15: Lock Collection")
        
        (print "=== Test Suite Completed ===")
        (ok true)
    )
)
