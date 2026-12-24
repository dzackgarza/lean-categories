# cryptographic-actions: Encryption maps and commuting actions
objects: Families of bijections E: K × M → C with decryption D(k,E(k,m)) = m (keyed permutations); public key versions as functions with trapdoor; commuting actions of two monoids on a set for key agreement.
morphisms: Maps of keys, messages and ciphertexts commuting with E.
kind: chosen
paired-with: the parameters (group, generator, curve, modulus) are chosen data
equality: Equality of functions on a finite message space.
forgets-to: 001.map
parallel-routes: none

### cryptographic-actions.keyed-permutation
kind: constructor
statement: Shift, affine, substitution, transposition, Hill and Vigenère maps as group elements acting on words over an alphabet Z/n; inverse key; composition as group product; exhaustive key search and frequency scores as statistics on candidates.
as-functor: Action functor from the key group to permutations of A^k.
why: finite alphabet; affine and Hill keys need invertible multiplier or matrix over Z/n
origin: native
compute: group action by letters or blocks
engines: Sage: sage.crypto.classical {ShiftCryptosystem, AffineCryptosystem, SubstitutionCryptosystem, TranspositionCryptosystem, HillCryptosystem, VigenereCryptosystem} (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.classical AffineCryptosystem.{enciphering, deciphering, inverse_key, brute_force, rank_by_chi_square}
formal: mathlib MulAction, MulAction.toPermHom (the action as permutations) ; new for the named ciphers
needs: 010.product
test: the composite of two affine maps x ↦ ax+b on Z/n is affine; not: x ↦ 2x+1 is invertible on Z/26.
from: cap:cryptography.classical-and-stream-ciphers; Sage names of the same operation: crypto.classical * crypto.classical_cipher * crypto.cryptosystem * crypto.cipher * crypto.util *

### cryptographic-actions.iterated-round-maps
kind: method
statement: Substitution–permutation and Feistel networks: composites of key addition in F_2^n, parallel S-boxes and linear layers, key schedule maps; each layer as a map of vector spaces, and the polynomial system of all rounds; Feistel is bijective for every round function.
as-functor: Composition in the category of finite sets; linear layers in F_2-vector spaces or modules over F_{2^8}[x]/(x^4+1).
why: finite state space
origin: native
compute: table and matrix application
engines: Sage: sage.crypto.block_cipher.present PRESENT (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto/block_cipher), sage.crypto.block_cipher.des DES, sage.crypto.block_cipher.sdes SimplifiedDES, sage.crypto.block_cipher.miniaes MiniAES, sage.crypto.mq.rijndael_gf RijndaelGF (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto/mq), sage.crypto.mq.sr SR, sage.crypto.mq.sr SR_generic.polynomial_system
formal: new
needs: boolean-functions.function
test: the inverse of a Feistel network runs the round keys in reverse; not: the round function of a Feistel network must be invertible.
from: cap:cryptography.block-ciphers cap:cryptography.multivariate-quadratic-systems; Sage names of the same operation: crypto.block_cipher.* * crypto.mq.* *

### cryptographic-actions.commuting-actions
kind: constructor
statement: Commutative monoids acting on a set with base point g: a·(b·g) = b·(a·g) gives a shared element; instances g^{ab} in a cyclic group, class group action or isogeny walks for coprime torsion (pushout of isogenies), signatures from the identity sB = R + hA on an Edwards curve.
as-functor: From (group action, base point) to a commuting square.
why: finite cyclic group order for exponents; coprime kernels for the isogeny square
origin: native
compute: exponentiation or Vélu formulas
engines: Sage: sage.crypto.public_key.key_exchange.finite_field_diffie_hellman FiniteFieldDiffieHellman (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto/public_key/key_exchange), sage.crypto.public_key.key_exchange.sidh SIDH, sage.crypto.ed25519 Ed25519 (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto)
formal: mathlib MulAction | mathlib SMulCommClass
needs: elliptic-curves.isogeny
test: (g^a)^b = (g^b)^a; not: this holds for conjugation actions of a non-abelian group without a commutation hypothesis.
from: cap:cryptography.public-key-schemes; Sage names of the same operation: crypto.public_key.key_exchange.* * crypto.ed25519 *

### cryptographic-actions.residuosity
kind: method
statement: Squaring modulo a product n = pq of primes ≡ 3 mod 4: a permutation of quadratic residues, the generator x ↦ x² mod n with least significant bits, inversion with the factorization by the Chinese remainder theorem.
as-functor: Endomorphism of the group of squares in (Z/n)^×.
why: squaring is a bijection on squares only when both primes are 3 mod 4
origin: native
compute: modular exponentiation
engines: Sage: sage.crypto.stream blum_blum_shub (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.public_key.blum_goldwasser BlumGoldwasser (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto/public_key)
formal: mathlib ZMod.chineseRemainder
needs: 022.quotient
test: for n = 21 the squares form a group of order 3 on which squaring is a permutation; not: squaring is injective on (Z/n)^×.
from: cap:cryptography.classical-and-stream-ciphers cap:cryptography.public-key-schemes; Sage names of the same operation: crypto.public_key.blum_goldwasser *

### cryptographic-actions.noisy-linear-systems
kind: constructor
statement: Laws of samples (a,⟨a,s⟩+e) in (Z/q)^n × Z/q with secret s and error law χ; ring version over R_q = Z[x]/(Φ_m,q); parameter choices; q-ary lattice generators of random, cyclotomic or knapsack type.
as-functor: Laws natural under coordinate changes in GL_n(Z/q).
why: finite modulus q for the uniform law
origin: native
compute: sample and reduce modulo q
engines: Sage: sage.crypto.lwe {LWE, RingLWE, Regev, LindnerPeikert, UniformNoiseLWE, samples, balance_sample} (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.lattice gen_lattice
formal: new
needs: probability.discrete-gaussians probability.sampling
test: with e = 0 the secret is found by linear algebra when the vectors a generate; not: samples with non-zero error are independent of s in law for all parameters.
from: cap:cryptography.public-key-schemes; Sage names of the same operation: crypto.lwe * crypto.lattice *
