;; Fashion Design & Trademark Protection Smart Contract
;; A decentralized platform for fashion designers to register, protect, and license their designs and trademarks

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-unauthorized (err u102))
(define-constant err-already-exists (err u103))
(define-constant err-invalid-price (err u104))
(define-constant err-invalid-percentage (err u105))
(define-constant err-design-protected (err u106))
(define-constant err-trademark-taken (err u107))
(define-constant err-insufficient-funds (err u108))
(define-constant err-invalid-parameters (err u109))
(define-constant err-expired (err u110))
(define-constant err-counterfeit-detected (err u111))
(define-constant err-verification-failed (err u112))
(define-constant err-license-inactive (err u113))
(define-constant err-not-authentic (err u114))
(define-constant err-collection-locked (err u115))

;; Data Variables
(define-data-var design-nonce uint u0)
(define-data-var trademark-nonce uint u0)
(define-data-var license-nonce uint u0)
(define-data-var collection-nonce uint u0)
(define-data-var verification-nonce uint u0)
(define-data-var platform-fee-percentage uint u250) ;; 2.5%
(define-data-var timestamp-counter uint u0)

;; Design Categories
(define-constant CATEGORY-APPAREL u1)
(define-constant CATEGORY-ACCESSORIES u2)
(define-constant CATEGORY-FOOTWEAR u3)
(define-constant CATEGORY-JEWELRY u4)
(define-constant CATEGORY-TEXTILE u5)
(define-constant CATEGORY-PATTERN u6)

;; Trademark Types
(define-constant TRADEMARK-LOGO u1)
(define-constant TRADEMARK-BRAND u2)
(define-constant TRADEMARK-SLOGAN u3)
(define-constant TRADEMARK-PATTERN u4)
(define-constant TRADEMARK-COLOR u5)

;; License Types
(define-constant LICENSE-MANUFACTURING u1)
(define-constant LICENSE-RETAIL u2)
(define-constant LICENSE-WHOLESALE u3)
(define-constant LICENSE-EXCLUSIVE u4)
(define-constant LICENSE-TERRITORY u5)

;; Protection Levels
(define-constant PROTECTION-BASIC u1)
(define-constant PROTECTION-STANDARD u2)
(define-constant PROTECTION-PREMIUM u3)

;; Data Maps

;; Fashion Designs
(define-map fashion-designs
    uint
    {
        designer: principal,
        design-name: (string-ascii 100),
        description: (string-utf8 500),
        category: uint,
        design-hash: (buff 32),
        sketch-uri: (string-ascii 256),
        technical-specs-uri: (string-ascii 256),
        protection-level: uint,
        registration-timestamp: uint,
        expiry-timestamp: uint,
        is-active: bool,
        royalty-percentage: uint,
        base-license-fee: uint,
        total-licenses-issued: uint,
        total-revenue: uint,
        is-public-domain: bool
    }
)

;; Trademarks
(define-map trademarks
    uint
    {
        owner: principal,
        trademark-name: (string-ascii 100),
        trademark-type: uint,
        trademark-hash: (buff 32),
        visual-uri: (string-ascii 256),
        description: (string-utf8 300),
        registration-timestamp: uint,
        expiry-timestamp: uint,
        is-active: bool,
        renewal-count: uint,
        territory: (string-ascii 50),
        classification: (string-ascii 100)
    }
)

;; Design Collections
(define-map collections
    uint
    {
        creator: principal,
        collection-name: (string-ascii 100),
        season: (string-ascii 50),
        year: uint,
        description: (string-utf8 500),
        design-count: uint,
        is-locked: bool,
        reveal-timestamp: uint,
        collection-uri: (string-ascii 256)
    }
)

;; Collection Designs mapping
(define-map collection-designs
    { collection-id: uint, design-id: uint }
    { index: uint, is-flagship: bool }
)

;; Licenses
(define-map licenses
    uint
    {
        design-id: uint,
        licensee: principal,
        licensor: principal,
        license-type: uint,
        territory: (string-ascii 50),
        production-limit: uint,
        start-timestamp: uint,
        end-timestamp: uint,
        license-fee: uint,
        royalty-percentage: uint,
        is-active: bool,
        units-produced: uint,
        total-royalties-paid: uint
    }
)

;; Authenticity Verification
(define-map authenticity-records
    uint
    {
        design-id: uint,
        item-serial: (string-ascii 50),
        manufacturer: principal,
        production-timestamp: uint,
        verification-hash: (buff 32),
        current-owner: principal,
        transfer-count: uint,
        is-authentic: bool
    }
)

;; Counterfeit Reports
(define-map counterfeit-reports
    { design-id: uint, reporter: principal, report-timestamp: uint }
    {
        reported-seller: principal,
        evidence-uri: (string-ascii 256),
        description: (string-utf8 300),
        verified: bool,
        action-taken: bool
    }
)

;; Collaborators on designs
(define-map design-collaborators
    { design-id: uint, collaborator: principal }
    {
        role: (string-ascii 50),
        share-percentage: uint,
        is-active: bool
    }
)

;; Design inspiration/derivatives tracking
(define-map design-lineage
    { design-id: uint, parent-design-id: uint }
    {
        relationship: (string-ascii 50),
        tribute-percentage: uint
    }
)

;; Trademark usage by designs
(define-map design-trademarks
    { design-id: uint, trademark-id: uint }
    { usage-type: (string-ascii 50) }
)

;; Royalty payments
(define-map royalty-payments
    uint
    {
        license-id: uint,
        payer: principal,
        recipient: principal,
        amount: uint,
        units-sold: uint,
        payment-timestamp: uint
    }
)

;; Ownership transfers for authenticity records
(define-map ownership-history
    { verification-id: uint, transfer-index: uint }
    {
        from-owner: principal,
        to-owner: principal,
        transfer-timestamp: uint,
        transfer-price: uint
    }
)

;; Counters
(define-map user-design-count principal uint)
(define-map user-trademark-count principal uint)
(define-map user-license-count principal uint)
(define-map design-verification-count uint uint)

;; ============================================================================
;; Read-Only Functions
;; ============================================================================

(define-read-only (get-design (design-id uint))
    (map-get? fashion-designs design-id)
)

(define-read-only (get-trademark (trademark-id uint))
    (map-get? trademarks trademark-id)
)

(define-read-only (get-collection (collection-id uint))
    (map-get? collections collection-id)
)

(define-read-only (get-license (license-id uint))
    (map-get? licenses license-id)
)

(define-read-only (get-authenticity-record (verification-id uint))
    (map-get? authenticity-records verification-id)
)

(define-read-only (get-design-collaborator (design-id uint) (collaborator principal))
    (map-get? design-collaborators { design-id: design-id, collaborator: collaborator })
)

(define-read-only (get-platform-fee)
    (var-get platform-fee-percentage)
)

(define-read-only (get-timestamp)
    (var-get timestamp-counter)
)

(define-read-only (get-user-design-count (user principal))
    (default-to u0 (map-get? user-design-count user))
)

(define-read-only (calculate-platform-fee (amount uint))
    (/ (* amount (var-get platform-fee-percentage)) u10000)
)

(define-read-only (calculate-royalty (amount uint) (royalty-percentage uint))
    (/ (* amount royalty-percentage) u10000)
)

(define-read-only (is-design-active (design-id uint) (current-timestamp uint))
    (match (map-get? fashion-designs design-id)
        design-data
            (and
                (get is-active design-data)
                (< current-timestamp (get expiry-timestamp design-data))
            )
        false
    )
)

(define-read-only (is-trademark-active (trademark-id uint) (current-timestamp uint))
    (match (map-get? trademarks trademark-id)
        trademark-data
            (and
                (get is-active trademark-data)
                (< current-timestamp (get expiry-timestamp trademark-data))
            )
        false
    )
)

(define-read-only (verify-design-hash (design-id uint) (provided-hash (buff 32)))
    (match (map-get? fashion-designs design-id)
        design-data
            (is-eq (get design-hash design-data) provided-hash)
        false
    )
)

(define-read-only (get-counterfeit-report 
    (design-id uint) 
    (reporter principal) 
    (report-timestamp uint))
    (map-get? counterfeit-reports 
        { design-id: design-id, reporter: reporter, report-timestamp: report-timestamp })
)

;; ============================================================================
;; Public Functions - Design Registration
;; ============================================================================

(define-public (register-design
    (design-name (string-ascii 100))
    (description (string-utf8 500))
    (category uint)
    (design-hash (buff 32))
    (sketch-uri (string-ascii 256))
    (technical-specs-uri (string-ascii 256))
    (protection-level uint)
    (protection-duration uint)
    (royalty-percentage uint)
    (base-license-fee uint))
    (let
        (
            (design-id (+ (var-get design-nonce) u1))
            (current-time (get-timestamp))
            (expiry-time (+ current-time protection-duration))
        )
        (asserts! (> base-license-fee u0) err-invalid-price)
        (asserts! (<= royalty-percentage u5000) err-invalid-percentage) ;; Max 50%
        (asserts! (> protection-duration u0) err-invalid-parameters)
        
        (map-set fashion-designs design-id
            {
                designer: tx-sender,
                design-name: design-name,
                description: description,
                category: category,
                design-hash: design-hash,
                sketch-uri: sketch-uri,
                technical-specs-uri: technical-specs-uri,
                protection-level: protection-level,
                registration-timestamp: current-time,
                expiry-timestamp: expiry-time,
                is-active: true,
                royalty-percentage: royalty-percentage,
                base-license-fee: base-license-fee,
                total-licenses-issued: u0,
                total-revenue: u0,
                is-public-domain: false
            }
        )
        
        (map-set user-design-count tx-sender
            (+ (get-user-design-count tx-sender) u1))
        
        (var-set design-nonce design-id)
        (var-set timestamp-counter (+ current-time u1))
        
        (ok design-id)
    )
)

(define-public (add-design-collaborator
    (design-id uint)
    (collaborator principal)
    (role (string-ascii 50))
    (share-percentage uint))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get designer design-data)) err-unauthorized)
        (asserts! (<= share-percentage u10000) err-invalid-percentage)
        
        (map-set design-collaborators
            { design-id: design-id, collaborator: collaborator }
            {
                role: role,
                share-percentage: share-percentage,
                is-active: true
            }
        )
        
        (ok true)
    )
)

(define-public (register-design-lineage
    (design-id uint)
    (parent-design-id uint)
    (relationship (string-ascii 50))
    (tribute-percentage uint))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
            (parent-data (unwrap! (map-get? fashion-designs parent-design-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get designer design-data)) err-unauthorized)
        (asserts! (<= tribute-percentage u5000) err-invalid-percentage)
        
        (map-set design-lineage
            { design-id: design-id, parent-design-id: parent-design-id }
            {
                relationship: relationship,
                tribute-percentage: tribute-percentage
            }
        )
        
        (ok true)
    )
)

;; ============================================================================
;; Public Functions - Trademark Registration
;; ============================================================================

(define-public (register-trademark
    (trademark-name (string-ascii 100))
    (trademark-type uint)
    (trademark-hash (buff 32))
    (visual-uri (string-ascii 256))
    (description (string-utf8 300))
    (protection-duration uint)
    (territory (string-ascii 50))
    (classification (string-ascii 100)))
    (let
        (
            (trademark-id (+ (var-get trademark-nonce) u1))
            (current-time (get-timestamp))
            (expiry-time (+ current-time protection-duration))
        )
        (asserts! (> protection-duration u0) err-invalid-parameters)
        
        (map-set trademarks trademark-id
            {
                owner: tx-sender,
                trademark-name: trademark-name,
                trademark-type: trademark-type,
                trademark-hash: trademark-hash,
                visual-uri: visual-uri,
                description: description,
                registration-timestamp: current-time,
                expiry-timestamp: expiry-time,
                is-active: true,
                renewal-count: u0,
                territory: territory,
                classification: classification
            }
        )
        
        (map-set user-trademark-count tx-sender
            (+ (default-to u0 (map-get? user-trademark-count tx-sender)) u1))
        
        (var-set trademark-nonce trademark-id)
        (var-set timestamp-counter (+ current-time u1))
        
        (ok trademark-id)
    )
)

(define-public (renew-trademark (trademark-id uint) (additional-duration uint))
    (let
        (
            (trademark-data (unwrap! (map-get? trademarks trademark-id) err-not-found))
            (renewal-fee u1000000) ;; 1 STX renewal fee
            (platform-fee (calculate-platform-fee renewal-fee))
            (net-fee (- renewal-fee platform-fee))
        )
        (asserts! (is-eq tx-sender (get owner trademark-data)) err-unauthorized)
        (asserts! (> additional-duration u0) err-invalid-parameters)
        
        ;; Transfer renewal fee
        (try! (stx-transfer? renewal-fee tx-sender (as-contract tx-sender)))
        (try! (as-contract (stx-transfer? platform-fee tx-sender contract-owner)))
        
        (map-set trademarks trademark-id
            (merge trademark-data {
                expiry-timestamp: (+ (get expiry-timestamp trademark-data) additional-duration),
                renewal-count: (+ (get renewal-count trademark-data) u1)
            })
        )
        
        (ok true)
    )
)

(define-public (link-trademark-to-design
    (design-id uint)
    (trademark-id uint)
    (usage-type (string-ascii 50)))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
            (trademark-data (unwrap! (map-get? trademarks trademark-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get designer design-data)) err-unauthorized)
        (asserts! (is-eq tx-sender (get owner trademark-data)) err-unauthorized)
        
        (map-set design-trademarks
            { design-id: design-id, trademark-id: trademark-id }
            { usage-type: usage-type }
        )
        
        (ok true)
    )
)

;; ============================================================================
;; Public Functions - Collections
;; ============================================================================

(define-public (create-collection
    (collection-name (string-ascii 100))
    (season (string-ascii 50))
    (year uint)
    (description (string-utf8 500))
    (reveal-timestamp uint)
    (collection-uri (string-ascii 256)))
    (let
        (
            (collection-id (+ (var-get collection-nonce) u1))
            (current-time (get-timestamp))
        )
        (map-set collections collection-id
            {
                creator: tx-sender,
                collection-name: collection-name,
                season: season,
                year: year,
                description: description,
                design-count: u0,
                is-locked: false,
                reveal-timestamp: reveal-timestamp,
                collection-uri: collection-uri
            }
        )
        
        (var-set collection-nonce collection-id)
        (var-set timestamp-counter (+ current-time u1))
        
        (ok collection-id)
    )
)

(define-public (add-design-to-collection
    (collection-id uint)
    (design-id uint)
    (is-flagship bool))
    (let
        (
            (collection-data (unwrap! (map-get? collections collection-id) err-not-found))
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get creator collection-data)) err-unauthorized)
        (asserts! (not (get is-locked collection-data)) err-collection-locked)
        
        (map-set collection-designs
            { collection-id: collection-id, design-id: design-id }
            {
                index: (get design-count collection-data),
                is-flagship: is-flagship
            }
        )
        
        (map-set collections collection-id
            (merge collection-data {
                design-count: (+ (get design-count collection-data) u1)
            })
        )
        
        (ok true)
    )
)

(define-public (lock-collection (collection-id uint))
    (let
        (
            (collection-data (unwrap! (map-get? collections collection-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get creator collection-data)) err-unauthorized)
        
        (map-set collections collection-id
            (merge collection-data { is-locked: true })
        )
        
        (ok true)
    )
)

;; ============================================================================
;; Public Functions - Licensing
;; ============================================================================

(define-public (acquire-license
    (design-id uint)
    (license-type uint)
    (territory (string-ascii 50))
    (production-limit uint)
    (duration uint))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
            (license-id (+ (var-get license-nonce) u1))
            (current-time (get-timestamp))
            (license-fee (get base-license-fee design-data))
            (platform-fee (calculate-platform-fee license-fee))
            (designer-amount (- license-fee platform-fee))
        )
        (asserts! (is-design-active design-id current-time) err-expired)
        (asserts! (> production-limit u0) err-invalid-parameters)
        (asserts! (> duration u0) err-invalid-parameters)
        
        ;; Transfer license fee
        (try! (stx-transfer? license-fee tx-sender (as-contract tx-sender)))
        (try! (as-contract (stx-transfer? designer-amount tx-sender (get designer design-data))))
        (try! (as-contract (stx-transfer? platform-fee tx-sender contract-owner)))
        
        ;; Create license
        (map-set licenses license-id
            {
                design-id: design-id,
                licensee: tx-sender,
                licensor: (get designer design-data),
                license-type: license-type,
                territory: territory,
                production-limit: production-limit,
                start-timestamp: current-time,
                end-timestamp: (+ current-time duration),
                license-fee: license-fee,
                royalty-percentage: (get royalty-percentage design-data),
                is-active: true,
                units-produced: u0,
                total-royalties-paid: u0
            }
        )
        
        ;; Update counters
        (map-set user-license-count tx-sender
            (+ (default-to u0 (map-get? user-license-count tx-sender)) u1))
        
        (map-set fashion-designs design-id
            (merge design-data {
                total-licenses-issued: (+ (get total-licenses-issued design-data) u1),
                total-revenue: (+ (get total-revenue design-data) license-fee)
            })
        )
        
        (var-set license-nonce license-id)
        (var-set timestamp-counter (+ current-time u1))
        
        (ok license-id)
    )
)

(define-public (pay-production-royalty
    (license-id uint)
    (units-produced uint)
    (revenue-per-unit uint))
    (let
        (
            (license-data (unwrap! (map-get? licenses license-id) err-not-found))
            (total-revenue (* units-produced revenue-per-unit))
            (royalty-amount (calculate-royalty total-revenue (get royalty-percentage license-data)))
            (platform-fee (calculate-platform-fee royalty-amount))
            (designer-amount (- royalty-amount platform-fee))
            (payment-id (+ u1 (default-to u0 (map-get? design-verification-count (get design-id license-data)))))
        )
        (asserts! (is-eq tx-sender (get licensee license-data)) err-unauthorized)
        (asserts! (get is-active license-data) err-license-inactive)
        (asserts! 
            (<= (+ (get units-produced license-data) units-produced) 
                (get production-limit license-data)) 
            err-invalid-parameters)
        
        ;; Transfer royalty
        (try! (stx-transfer? royalty-amount tx-sender (as-contract tx-sender)))
        (try! (as-contract (stx-transfer? designer-amount tx-sender (get licensor license-data))))
        (try! (as-contract (stx-transfer? platform-fee tx-sender contract-owner)))
        
        ;; Record payment
        (map-set royalty-payments payment-id
            {
                license-id: license-id,
                payer: tx-sender,
                recipient: (get licensor license-data),
                amount: royalty-amount,
                units-sold: units-produced,
                payment-timestamp: (get-timestamp)
            }
        )
        
        ;; Update license
        (map-set licenses license-id
            (merge license-data {
                units-produced: (+ (get units-produced license-data) units-produced),
                total-royalties-paid: (+ (get total-royalties-paid license-data) royalty-amount)
            })
        )
        
        (var-set timestamp-counter (+ (get-timestamp) u1))
        
        (ok payment-id)
    )
)

;; ============================================================================
;; Public Functions - Authenticity Verification
;; ============================================================================

(define-public (register-authentic-item
    (design-id uint)
    (item-serial (string-ascii 50))
    (verification-hash (buff 32)))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
            (verification-id (+ (var-get verification-nonce) u1))
            (current-time (get-timestamp))
        )
        ;; Only designer or licensed manufacturers can register authentic items
        (asserts! 
            (or 
                (is-eq tx-sender (get designer design-data))
                (is-some (map-get? licenses verification-id)))
            err-unauthorized)
        
        (map-set authenticity-records verification-id
            {
                design-id: design-id,
                item-serial: item-serial,
                manufacturer: tx-sender,
                production-timestamp: current-time,
                verification-hash: verification-hash,
                current-owner: tx-sender,
                transfer-count: u0,
                is-authentic: true
            }
        )
        
        (map-set design-verification-count design-id
            (+ (default-to u0 (map-get? design-verification-count design-id)) u1))
        
        (var-set verification-nonce verification-id)
        (var-set timestamp-counter (+ current-time u1))
        
        (ok verification-id)
    )
)

(define-public (transfer-authentic-item
    (verification-id uint)
    (new-owner principal)
    (sale-price uint))
    (let
        (
            (auth-record (unwrap! (map-get? authenticity-records verification-id) err-not-found))
            (current-time (get-timestamp))
        )
        (asserts! (is-eq tx-sender (get current-owner auth-record)) err-unauthorized)
        (asserts! (get is-authentic auth-record) err-not-authentic)
        
        ;; Record transfer history
        (map-set ownership-history
            { verification-id: verification-id, transfer-index: (get transfer-count auth-record) }
            {
                from-owner: tx-sender,
                to-owner: new-owner,
                transfer-timestamp: current-time,
                transfer-price: sale-price
            }
        )
        
        ;; Update authenticity record
        (map-set authenticity-records verification-id
            (merge auth-record {
                current-owner: new-owner,
                transfer-count: (+ (get transfer-count auth-record) u1)
            })
        )
        
        (var-set timestamp-counter (+ current-time u1))
        
        (ok true)
    )
)

(define-public (verify-item-authenticity
    (verification-id uint)
    (provided-hash (buff 32)))
    (match (map-get? authenticity-records verification-id)
        auth-record
            (if (and
                    (is-eq (get verification-hash auth-record) provided-hash)
                    (get is-authentic auth-record))
                (ok true)
                err-verification-failed)
        err-not-found
    )
)

;; ============================================================================
;; Public Functions - Counterfeit Protection
;; ============================================================================

(define-public (report-counterfeit
    (design-id uint)
    (reported-seller principal)
    (evidence-uri (string-ascii 256))
    (description (string-utf8 300)))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
            (current-time (get-timestamp))
        )
        (map-set counterfeit-reports
            { design-id: design-id, reporter: tx-sender, report-timestamp: current-time }
            {
                reported-seller: reported-seller,
                evidence-uri: evidence-uri,
                description: description,
                verified: false,
                action-taken: false
            }
        )
        
        (var-set timestamp-counter (+ current-time u1))
        
        (ok true)
    )
)

(define-public (verify-counterfeit-report
    (design-id uint)
    (reporter principal)
    (report-timestamp uint)
    (is-counterfeit bool))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
            (report-data (unwrap! (map-get? counterfeit-reports 
                { design-id: design-id, reporter: reporter, report-timestamp: report-timestamp })
                err-not-found))
        )
        ;; Only designer can verify reports
        (asserts! (is-eq tx-sender (get designer design-data)) err-unauthorized)
        
        (map-set counterfeit-reports
            { design-id: design-id, reporter: reporter, report-timestamp: report-timestamp }
            (merge report-data {
                verified: true,
                action-taken: is-counterfeit
            })
        )
        
        (ok true)
    )
)

;; ============================================================================
;; Public Functions - Design Management
;; ============================================================================

(define-public (update-design-pricing
    (design-id uint)
    (new-license-fee uint)
    (new-royalty-percentage uint))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get designer design-data)) err-unauthorized)
        (asserts! (> new-license-fee u0) err-invalid-price)
        (asserts! (<= new-royalty-percentage u5000) err-invalid-percentage)
        
        (map-set fashion-designs design-id
            (merge design-data {
                base-license-fee: new-license-fee,
                royalty-percentage: new-royalty-percentage
            })
        )
        
        (ok true)
    )
)

(define-public (release-to-public-domain (design-id uint))
    (let
        (
            (design-data (unwrap! (map-get? fashion-designs design-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get designer design-data)) err-unauthorized)
        
        (map-set fashion-designs design-id
            (merge design-data {
                is-public-domain: true,
                is-active: false
            })
        )
        
        (ok true)
    )
)

(define-public (revoke-license (license-id uint))
    (let
        (
            (license-data (unwrap! (map-get? licenses license-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get licensor license-data)) err-unauthorized)
        
        (map-set licenses license-id
            (merge license-data { is-active: false })
        )
        
        (ok true)
    )
)

;; ============================================================================
;; Admin Functions
;; ============================================================================

(define-public (update-platform-fee (new-fee uint))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (asserts! (<= new-fee u1000) err-invalid-percentage) ;; Max 10%
        (var-set platform-fee-percentage new-fee)
        (ok true)
    )
)

(define-public (advance-timestamp (increment uint))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (var-set timestamp-counter (+ (var-get timestamp-counter) increment))
        (ok (var-get timestamp-counter))
    )
)

;; ============================================================================
;; Utility Functions
;; ============================================================================

(define-read-only (get-design-full-info (design-id uint))
    (match (map-get? fashion-designs design-id)
        design-data
            (ok {
                design: design-data,
                verifications: (default-to u0 (map-get? design-verification-count design-id)),
                is-active-now: (is-design-active design-id (get-timestamp))
            })
        err-not-found
    )
)

(define-read-only (calculate-license-cost
    (base-fee uint)
    (production-units uint))
    (let
        (
            (volume-discount (if (> production-units u10000)
                u500  ;; 5% discount for large orders
                u0))
            (discounted-fee (- base-fee (/ (* base-fee volume-discount) u10000)))
            (platform-fee (calculate-platform-fee discounted-fee))
        )
        (ok {
            base-fee: base-fee,
            discount: volume-discount,
            discounted-fee: discounted-fee,
            platform-fee: platform-fee,
            total-cost: discounted-fee
        })
    )
)

(define-read-only (get-ownership-history 
    (verification-id uint) 
    (transfer-index uint))
    (map-get? ownership-history 
        { verification-id: verification-id, transfer-index: transfer-index })
)
