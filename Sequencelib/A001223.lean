import Mathlib

namespace OEIS_A001223

-- Define primes and their gaps
noncomputable def nthPrime (n : ℕ) : ℕ :=
  Nat.nth Nat.Prime n

noncomputable def primeGap (n : ℕ) : ℕ :=
  nthPrime (n + 1) - nthPrime n

-- Every enumerated value is prime, and primes increase
theorem nthPrime_isPrime (n : ℕ) :
    Nat.Prime (nthPrime n) := by
  exact Nat.prime_nth_prime n

theorem nthPrime_strictMono :
    StrictMono nthPrime := by
  exact Nat.nth_strictMono
    Nat.infinite_setOfPred_prime

-- Check the first few terms
theorem nthPrime_zero : nthPrime 0 = 2 := by
  simp [nthPrime]

theorem primeGap_zero : primeGap 0 = 1 := by
  simp [primeGap, nthPrime]

theorem primeGap_one : primeGap 1 = 2 := by
  simp [primeGap, nthPrime]

theorem primeGap_two : primeGap 2 = 2 := by
  simp [primeGap, nthPrime]

theorem primeGap_three : primeGap 3 = 4 := by
  simp [primeGap, nthPrime]

-- Every gap is positive
theorem primeGap_pos (n : ℕ) :
    0 < primeGap n := by
  have h : nthPrime n < nthPrime (n + 1) :=
    nthPrime_strictMono (Nat.lt_succ_self n)
  unfold primeGap
  omega

-- The primes after 2 are odd
theorem nthPrime_odd_of_pos (n : ℕ) (hn : 0 < n) :
    Odd (nthPrime n) := by
  have h : nthPrime 0 < nthPrime n :=
    nthPrime_strictMono hn
  rw [nthPrime_zero] at h
  exact (nthPrime_isPrime n).odd_of_ne_two (by omega)

-- Every gap after the first is even
theorem primeGap_even_of_pos (n : ℕ) (hn : 0 < n) :
    Even (primeGap n) := by
  change Even (nthPrime (n + 1) - nthPrime n)
  exact Nat.Odd.sub_odd
    (nthPrime_odd_of_pos (n + 1) (by omega))
    (nthPrime_odd_of_pos n hn)

-- Every gap after the first is at least 2
theorem primeGap_ge_two (n : ℕ) (hn : 0 < n) :
    2 ≤ primeGap n := by
  have hpos := primeGap_pos n
  obtain ⟨k, hk⟩ := primeGap_even_of_pos n hn
  omega

-- The first gap is the only gap equal to 1
theorem primeGap_eq_one_iff_zero (n : ℕ) :
    primeGap n = 1 ↔ n = 0 := by
  constructor
  · intro h
    by_contra hne
    have hn : 0 < n := by omega
    have htwo := primeGap_ge_two n hn
    omega
  · intro hn
    subst n
    exact primeGap_zero

-- The gap bridges consecutive primes
theorem primeGap_add_nthPrime (n : ℕ) :
    primeGap n + nthPrime n = nthPrime (n + 1) := by
  have h : nthPrime n < nthPrime (n + 1) :=
    nthPrime_strictMono (Nat.lt_succ_self n)
  unfold primeGap
  omega

-- The first n gaps telescope to the n-th prime minus 2
theorem sum_primeGaps (n : ℕ) :
    (∑ k ∈ Finset.range n, primeGap k) =
      nthPrime n - 2 := by
  induction n with
  | zero =>
      simp [nthPrime_zero]
  | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      have hbridge := primeGap_add_nthPrime n
      have htwo : 2 ≤ nthPrime n :=
        (nthPrime_isPrime n).two_le
      have hnext :
          nthPrime n < nthPrime (n + 1) :=
        nthPrime_strictMono (Nat.lt_succ_self n)
      omega

end OEIS_A001223
