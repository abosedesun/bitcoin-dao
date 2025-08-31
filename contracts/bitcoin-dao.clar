;; BitcoinDAO - Decentralized Governance Protocol (Hardened Version)
;;
;; A sophisticated governance framework built on the Stacks blockchain that enables
;; decentralized decision-making through STX-weighted voting mechanisms. This version
;; includes comprehensive input validation to address security warnings and ensure
;; robust protection against malicious inputs and edge cases.

;; CONSTANTS & ERROR DEFINITIONS

(define-constant CONTRACT_OWNER tx-sender)

;; Error codes with descriptive naming for better debugging and user experience
(define-constant ERR_UNAUTHORIZED_ACCESS (err u100))
(define-constant ERR_PROPOSAL_NOT_FOUND (err u101))
(define-constant ERR_DUPLICATE_VOTE_ATTEMPT (err u102))
(define-constant ERR_VOTING_PERIOD_CLOSED (err u103))
(define-constant ERR_INVALID_PROPOSAL_STATUS (err u104))
(define-constant ERR_INSUFFICIENT_PRIVILEGES (err u105))
(define-constant ERR_INVALID_INPUT (err u106))
(define-constant ERR_FUNDING_LIMIT_EXCEEDED (err u107))
(define-constant ERR_EMPTY_REQUIRED_FIELD (err u108))

;; Proposal lifecycle states
(define-constant STATUS_DRAFT u0)
(define-constant STATUS_ACTIVE u1)
(define-constant STATUS_APPROVED u2)
(define-constant STATUS_REJECTED u3)
(define-constant STATUS_EXECUTED u4)

;; INPUT VALIDATION CONSTANTS
(define-constant MAX_FUNDING_REQUEST u100000000000) ;; 100,000 STX max
(define-constant MIN_FUNDING_REQUEST u1000000) ;; 1 STX minimum
(define-constant MAX_VOTING_POWER_PERCENT u100) ;; 100% of balance max
(define-constant MIN_TITLE_LENGTH u5)
(define-constant MIN_DESCRIPTION_LENGTH u20)

;; DATA STRUCTURES & STORAGE MAPS

(define-map governance-proposals
  uint
  {
    title: (string-ascii 100),
    description: (string-ascii 500),
    proposer: principal,
    requested-funding: uint,
    beneficiary: principal,
    category: (string-ascii 50),
    current-status: uint,
    affirmative-votes: uint,
    negative-votes: uint,
    total-stx-weight: uint,
    creation-block: uint,
    voting-deadline: uint,
    execution-timelock: uint,
  }
)

(define-map community-votes
  {
    proposal-id: uint,
    voter: principal,
  }
  {
    vote-choice: bool,
    stx-voting-power: uint,
    vote-timestamp: uint,
  }
)

(define-map voter-reputation
  principal
  uint
)

(define-map proposal-extensions
  uint
  {
    discussion-forum: (string-ascii 200),
    technical-specs: (string-ascii 200),
    milestone-roadmap: (string-ascii 300),
  }
)

;; GOVERNANCE PARAMETERS & CONFIGURATION

(define-data-var proposal-counter uint u0)
(define-data-var minimum-proposal-stake uint u1000000)
(define-data-var democratic-voting-period uint u1008)
(define-data-var security-execution-delay uint u144)
(define-data-var required-participation-quorum uint u10000000)