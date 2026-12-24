# linear-codes: Linear codes with Hamming metric
objects: Pairs C ⊆ F^n: a subspace of the coordinate space F^I over a finite field F, I a finite index set, with the Hamming metric; block codes over an alphabet are arbitrary subsets of A^I.
morphisms: Linear isometries of the ambient spaces mapping C into C': monomial matrices, optionally with field automorphisms (semilinear); inclusions C ⊂ C'.
kind: existence
paired-with: linear-codes-with-encoder (generator matrix, evaluation points) is chosen data
equality: Equality of subspaces; monomial or permutation equivalence is a separate decision.
forgets-to: 025.forget-to-abelian-groups, 028.submodule
parallel-routes: points of Grassmannians modulo monomial groups; matroids of columns

### linear-codes.linear-code
kind: constructor
statement: From a generating family, a parity check matrix, or a subspace; length n, dimension k, rate k/n, ambient space, membership, syndrome, subcode relation, intersection, sum, direct enumeration of codewords.
as-functor: Subobject of F^I; covariant for monomial maps.
why: F finite makes counting and distances finite; the linear algebra works over every field
origin: native
compute: row reduction
engines: Sage: sage.coding.linear_code LinearCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code.html), sage.coding.code_constructions {from_parity_check_matrix, random_linear_code} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/code_constructions.html), sage.coding.linear_code_no_metric AbstractLinearCodeNoMetric.{ambient_space, rate, is_subcode, syndrome, dimension} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code_no_metric.html), sage.coding.linear_code LinearCode.intersection; GAP GUAVA: GeneratorMatCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codegen.gd), CheckMatCode; Macaulay2: linearCode (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2), ambientSpace
formal: new submodule of functions I → F with hammingDist
needs: 028.submodule matrices-r.matrix
test: a k-dimensional code over F_q has q^k words; not: every subset closed under addition is linear over F_4.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.linear_code * coding.linear_code_no_metric * coding.abstract_code * coding.code_constructions *

### linear-codes.encoder
kind: constructor
statement: Injective linear map F^k → F^n with image C: generator matrix, systematic form with information set, unencoding, standard form up to permutation, redundancy matrix, encoders by polynomials.
as-functor: Torsor of GL_k(F) over C; morphisms must commute with encoders.
why: a basis exists since C is finite-dimensional
origin: native
compute: reduced echelon form
engines: Sage: sage.coding.encoder Encoder (https://doc.sagemath.org/html/en/reference/coding/sage/coding/encoder.html), sage.coding.encoder Encoder.{encode, unencode, generator_matrix}, sage.coding.linear_code LinearCodeGeneratorMatrixEncoder (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code.html), sage.coding.linear_code_no_metric LinearCodeSystematicEncoder (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code_no_metric.html), sage.coding.linear_code_no_metric AbstractLinearCodeNoMetric.{generator_matrix, systematic_generator_matrix, information_set, is_information_set, standard_form}; GAP GUAVA: GeneratorMat (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeops.gd), PutStandardForm (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/matrices.gd), InformationWord; Macaulay2: messages (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2)
formal: new
needs: linear-codes.linear-code 054.basis
test: a systematic encoder restricted to the information set is the identity; not: each k-subset of positions is an information set.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.encoder *

### linear-codes.hamming-metric
kind: method
statement: Weight, distance, support, minimum distance d of C ≠ 0 as least weight of a non-zero word, relative distance, covering radius, words of minimum weight; MDS, perfect.
as-functor: Isometry invariants.
why: finite code: minima exist; minimum distance is undefined for the zero code
origin: native
compute: Brouwer–Zimmermann; enumeration of cosets
engines: Sage: sage.coding.linear_code AbstractLinearCode.{minimum_distance, relative_distance, covering_radius, divisor} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code.html); GAP GUAVA: MinimumDistance (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeops.gd), CoveringRadius (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codecr.gd), IsPerfectCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/bounds.gd), IsMDSCode, MinimumWeightWords; Macaulay2: minimumWeight (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2)
formal: mathlib hammingDist, hammingNorm, Hamming ; new for the invariants of a code
needs: linear-codes.linear-code
test: the [7,4] Hamming code has distance 3; not: d ≤ k for every code.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.guava * coding.databases *

### linear-codes.duality
kind: functor
statement: C^⊥ for the standard form Σx_iy_i (Hermitian and other forms by twisting), parity check matrix, hull C∩C^⊥, self-orthogonal and self-dual codes, enumeration of self-dual binary codes, information sets of the dual.
as-functor: Order reversing involution on subspaces; equivariant for monomial maps with inverse scaling.
why: finite length for C^⊥⊥ = C
origin: native
compute: kernel of the generator matrix
engines: Sage: sage.coding.linear_code_no_metric AbstractLinearCodeNoMetric.{dual_code, parity_check_matrix, is_self_dual, is_self_orthogonal} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code_no_metric.html), sage.coding.self_dual_codes self_dual_binary_codes (https://doc.sagemath.org/html/en/reference/coding/sage/coding/self_dual_codes.html); GAP GUAVA: DualCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeman.gd), HullCode, IsSelfDualCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeops.gd); Macaulay2: dualCode (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2)
formal: mathlib Submodule.dualAnnihilator | new coordinate dual code
needs: linear-codes.linear-code 025.dual
test: the extended binary Golay code is self-dual; not: C ∩ C^⊥ = 0 for every code.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.self_dual_codes *

### linear-codes.weight-enumerator
kind: method
statement: W_C(x,y) = Σ x^{n−wt}y^{wt}, distribution, MacWilliams identity with the dual, binomial moments, zeta polynomial of Duursma, Assmus–Mattson designs, genus of a code, characteristic and Chinen polynomials.
as-functor: Isometry invariant; multiplicative on direct sums.
why: F finite with a non-trivial additive character for MacWilliams
origin: native
compute: enumeration with Gray codes, MacWilliams transform
engines: Sage: sage.coding.linear_code AbstractLinearCode.{weight_enumerator, weight_distribution, zeta_polynomial, zeta_function, binomial_moment, assmus_mattson_designs, characteristic_polynomial, genus} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code.html); GAP GUAVA: CodeWeightEnumerator (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codemisc.gd), CodeMacWilliamsTransform, WeightDistribution (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeops.gd)
formal: new
needs: linear-codes.duality 022.polynomial-ring incidence-structures.t-designs
test: W_{C^⊥}(x,y) = |C|^{-1}W_C(x+(q−1)y, x−y); not: equal weight enumerators imply equivalent codes.
from: cap:recon-coding.documented-source-families

### linear-codes.equivalence
kind: decision
statement: Permutation, monomial and semilinear equivalence, automorphism groups, canonical generator matrix, orbit classification of codes extending a given one; permutation automorphism test.
as-functor: Groupoid of codes with monomial semilinear isometries.
why: finite group acts on a finite set of codes
origin: native
compute: partition refinement on codewords or matroid columns
engines: Sage: sage.coding.linear_code AbstractLinearCode.{canonical_representative, automorphism_group_gens, is_permutation_equivalent, permutation_automorphism_group} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code.html), sage.coding.codecan.autgroup_can_label LinearCodeAutGroupCanLabel (https://doc.sagemath.org/html/en/reference/coding/sage/coding/codecan/autgroup_can_label.html), sage.coding.binary_code BinaryCodeClassifier (https://doc.sagemath.org/html/en/reference/coding/sage/coding/binary_code.html); GAP GUAVA: IsEquivalent (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeops.gd), CodeIsomorphism, PermutationAutomorphismGroup
formal: new
needs: linear-codes.linear-code permutations.group-action
test: the binary Golay code of length 24 has automorphism group M_24; not: permutation and monomial equivalence agree over F_3.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.codecan.* * coding.binary_code *

### linear-codes.operations
kind: functor
statement: Direct sum, puncturing, shortening, extension by a parity symbol, (u|u+v), juxtaposition, tensor product, construction X, subfield subcode, Galois closure and trace code, concatenation; duality exchanges puncturing and shortening.
as-functor: Pullbacks and images along coordinate maps F^I → F^J.
why: finite length
origin: native
compute: matrix operations
engines: Sage: sage.coding.punctured_code PuncturedCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/punctured_code.html), sage.coding.extended_code ExtendedCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/extended_code.html), sage.coding.subfield_subcode SubfieldSubcode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/subfield_subcode.html), sage.coding.linear_code AbstractLinearCode.{direct_sum, shortened, product_code, u_u_plus_v_code, construction_x, juxtapose, galois_closure, is_galois_closed} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code.html); GAP GUAVA: PuncturedCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeman.gd), ShortenedCode, DirectSumCode, UUVCode, ConcatenationCode, ExtendedCode
formal: new
needs: linear-codes.duality 025.tensor
test: (punctured C)^⊥ = shortened C^⊥ at the same position; not: puncturing preserves the dimension of every code.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.punctured_code * coding.extended_code * coding.subfield_subcode *

### linear-codes.bounds
kind: method
statement: A_q(n,d) bounds: Singleton, Hamming, Plotkin, Griesmer, Elias, Gilbert–Varshamov, Delsarte linear programming with Krawtchouk polynomials (also constant weight by Eberlein), asymptotic forms with q-ary entropy, MRRW.
as-functor: Monotone functions of (n,q,d).
why: finite q and n; asymptotic versions are limits
origin: native
compute: closed formulas; exact linear program
engines: Sage: sage.coding.code_bounds {codesize_upper_bound, dimension_upper_bound, gilbert_lower_bound, griesmer_upper_bound, plotkin_upper_bound, elias_upper_bound, hamming_upper_bound, singleton_upper_bound, entropy} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/code_bounds.html), sage.coding.delsarte_bounds {delsarte_bound_hamming_space, krawtchouk, eberlein} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/delsarte_bounds.html); GAP GUAVA: UpperBound (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/bounds.gd), LowerBoundGilbertVarshamov, Krawtchouk (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/util.gd)
formal: new
needs: linear-codes.hamming-metric
test: Singleton: k ≤ n − d + 1; not: every set of parameters allowed by the Hamming bound is realized.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.code_bounds * coding.delsarte_bounds *

### linear-codes.classical-families
kind: constructor
statement: Hamming, simplex, repetition, parity check, Golay, Reed–Muller over F_q, Walsh–Hadamard, Kasami, quadratic residue and duadic, quasi-quadratic residue codes, with known parameters.
as-functor: Reed–Muller codes are functorial for affine maps of the domain.
why: finite field evaluation
origin: native
compute: evaluation matrices, cyclotomic data
engines: Sage: sage.coding.hamming_code HammingCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/hamming_code.html), sage.coding.golay_code GolayCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/golay_code.html), sage.coding.reed_muller_code {ReedMullerCode, BinaryReedMullerCode, QAryReedMullerCode} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/reed_muller_code.html), sage.coding.parity_check_code ParityCheckCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/parity_check_code.html), sage.coding.kasami_codes KasamiCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/kasami_codes.html), sage.coding.code_constructions {WalshCode, QuadraticResidueCode, ExtendedQuadraticResidueCode, DuadicCodeEvenPair} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/code_constructions.html); GAP GUAVA: HammingCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codegen.gd), ReedMullerCode, QRCode; Macaulay2: reedMullerCode (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2), hammingCode
formal: new
needs: linear-codes.encoder
test: RM(r,m)^⊥ = RM(m−r−1,m) over F_2; not: all Hamming codes are self-orthogonal.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.hamming_code * coding.golay_code * coding.reed_muller_code * coding.parity_check_code * coding.kasami_codes *

### linear-codes.reed-solomon
kind: constructor
statement: Generalized Reed–Solomon GRS_k(α,v) = {(v_if(α_i)): deg f < k} for distinct α_i and non-zero v_i, 1 ≤ k ≤ n: MDS, dual again GRS for the same α_i; alternant and Goppa codes as subfield subcodes; toric and general evaluation codes.
as-functor: Functor from (points, multipliers) with affine or projective substitutions.
why: n ≤ |F| distinct evaluation points
origin: native
compute: interpolation
engines: Sage: sage.coding.grs_code {GeneralizedReedSolomonCode, ReedSolomonCode} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/grs_code.html), sage.coding.grs_code GeneralizedReedSolomonCode.{dual_code, evaluation_points, column_multipliers, weight_distribution}, sage.coding.goppa_code GoppaCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/goppa_code.html), sage.coding.code_constructions ToricCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/code_constructions.html); GAP GUAVA: GeneralizedReedSolomonCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codegen.gd), GoppaCode, AlternantCode; Macaulay2: evaluationCode (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2)
formal: mathlib Lagrange.interpolate | new GRS code
needs: linear-codes.encoder
test: d = n − k + 1; not: Goppa codes attain the Singleton bound over the small field in general.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.goppa_code * coding.grs_code GRSEvaluation* coding.grs_code {ReedSolomonCode, GeneralizedReedSolomonCode.*}

### linear-codes.cyclic-codes
kind: constructor
statement: Ideals of F[x]/(x^n − 1): generator and check polynomial, defining set, BCH bound, BCH codes with designed distance, relation to subfield subcodes of Reed–Solomon codes; repeated-root case when char | n.
as-functor: Ideals of the group algebra of Z/n; functorial for multipliers i ↦ ai with a unit.
why: principal since F[x] is a PID; defining set requires gcd(n,q) = 1
origin: native
compute: factor x^n − 1
engines: Sage: sage.coding.cyclic_code {CyclicCode, bch_bound, find_generator_polynomial} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/cyclic_code.html), sage.coding.cyclic_code CyclicCode.{generator_polynomial, check_polynomial, defining_set, surrounding_bch_code}, sage.coding.bch_code BCHCode (https://doc.sagemath.org/html/en/reference/coding/sage/coding/bch_code.html); GAP GUAVA: GeneratorPolCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codegen.gd), BCHCode, CyclicCodes, RootsCode; Macaulay2: cyclicCode (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2)
formal: new
needs: linear-codes.linear-code 047.ideal 022.quotient
test: binary cyclic codes of length 7 correspond to the 8 divisors of x^7−1; not: the BCH bound is always the minimum distance.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.cyclic_code * coding.bch_code *

### linear-codes.algebraic-geometry-codes
kind: constructor
statement: Evaluation codes C_L(D,G) and differential codes C_Ω(D,G) on a smooth projective geometrically irreducible curve over the finite field F, with D a sum of distinct rational points and G a divisor with support disjoint from D; parameters by Riemann–Roch; duality by residues; Cartier codes.
as-functor: From curves with divisor data and isomorphisms to codes.
why: finitely many rational places
origin: native
compute: Riemann–Roch space basis, evaluation
engines: Sage: sage.coding.ag_code {EvaluationAGCode, DifferentialAGCode, CartierCode} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/ag_code.html), sage.coding.ag_code EvaluationAGCode.{basis_functions, designed_distance}; GAP GUAVA: OnePointAGCode (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codegen.gd)
formal: new
needs: linear-codes.encoder
test: d ≥ n − deg G; not: C_L has dimension l(G) even when deg G ≥ n.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.ag_code *

### linear-codes.decoding
kind: method
statement: Nearest codeword, syndrome and coset leaders, bounded distance ⌊(d−1)/2⌋, erasures; Berlekamp–Welch, Gao, key equation, error-erasure for GRS; list decoding by Guruswami–Sudan up to the Johnson radius; information set decoding; AG unique decoding; decoding radius as part of the contract.
as-functor: Partial left inverse of the inclusion C → F^n equivariant for C translations.
why: finite code; uniqueness only within half the distance
origin: native
compute: algorithm by code family
engines: Sage: sage.coding.decoder Decoder (https://doc.sagemath.org/html/en/reference/coding/sage/coding/decoder.html), sage.coding.decoder Decoder.{decode_to_code, decode_to_message, decoding_radius}, sage.coding.linear_code {LinearCodeSyndromeDecoder, LinearCodeNearestNeighborDecoder} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_code.html), sage.coding.grs_code {GRSBerlekampWelchDecoder, GRSGaoDecoder, GRSErrorErasureDecoder, GRSKeyEquationSyndromeDecoder} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/grs_code.html), sage.coding.guruswami_sudan.gs_decoder GRSGuruswamiSudanDecoder (https://doc.sagemath.org/html/en/reference/coding/sage/coding/guruswami_sudan/gs_decoder.html), sage.coding.information_set_decoder LinearCodeInformationSetDecoder (https://doc.sagemath.org/html/en/reference/coding/sage/coding/information_set_decoder.html), sage.coding.ag_code_decoders EvaluationAGCodeUniqueDecoder (https://doc.sagemath.org/html/en/reference/coding/sage/coding/ag_code_decoders.html); GAP GUAVA: Decodeword (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/decoders.gd), SyndromeTable (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/codeops.gd), GeneralizedReedSolomonListDecoder; Macaulay2: syndromeDecode (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/CodingTheory.m2)
formal: new
needs: linear-codes.hamming-metric linear-codes.reed-solomon
test: with at most ⌊(d−1)/2⌋ errors nearest-codeword decoding is right; not: list decoding always returns one word.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.decoder * coding.grs_code * coding.guruswami_sudan.* * coding.information_set_decoder * coding.ag_code_decoders *

### linear-codes.channels
kind: constructor
statement: Error channels as Markov kernels from input to output words: fixed number of errors, errors and erasures, q-ary symmetric with probability p; probability of exactly or at most t errors.
as-functor: Morphisms in the category of finite sets with stochastic kernels.
why: finite alphabet
origin: native
compute: sampling supports
engines: Sage: sage.coding.channel {StaticErrorRateChannel, ErrorErasureChannel, QarySymmetricChannel} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/channel.html), sage.coding.channel QarySymmetricChannel.{probability_of_exactly_t_errors, probability_of_at_most_t_errors}
formal: mathlib ProbabilityTheory.Kernel ; new for the channels
needs: linear-codes.linear-code probability.random-variable
test: P(t errors) = C(n,t)p^t(1−p)^{n−t}; not: the static error channel is memoryless.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.channel *

### linear-codes.source-coding
kind: constructor
statement: Prefix codes for a finite alphabet with weights: Huffman tree minimizing expected length, encoding and decoding, Kraft inequality, entropy bound H ≤ L < H+1 for base 2.
as-functor: Trees with leaves labelled by the alphabet.
why: finite alphabet with at least two letters
origin: native
compute: merge two least weights
engines: Sage: sage.coding.source_coding.huffman {Huffman, frequency_table} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/source_coding/huffman.html), sage.coding.source_coding.huffman Huffman.{encode, decode, tree, encoding_table}
formal: mathlib InformationTheory.IsUniquelyDecodable.finsetSum_one_div_card_pow_length_le_one | new Huffman code
needs: none
test: weights (1,1,2) give lengths 2,2,1; not: the Huffman tree is unique.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.source_coding.huffman *

### linear-codes.binary-codes-as-lattices
kind: functor
statement: Construction A for C ⊆ F_p^n of dimension k: L_C = {x ∈ Z^n : x mod p ∈ C}/√p, a lattice of determinant p^{n−2k}; integral iff C ⊆ C^⊥, unimodular iff C = C^⊥, and for p = 2 even iff C is doubly even. For p = 2 its theta series is W_C(θ_3(2τ), θ_2(2τ)) with W_C the weight enumerator; for odd p the complete enumerator is needed.
as-functor: From self-orthogonal codes with signed permutation isometries to integral lattices with isometries.
why: finite length for finite rank; p prime
origin: native
compute: Hermite form of the generator matrix with pZ^n
engines: none
formal: new
needs: linear-codes.duality linear-codes.weight-enumerator
test: the extended [8,4,4] code gives E_8; not: every even unimodular lattice of rank 24 is L_C for a code C (the Leech lattice is not).
from: none

### linear-codes.column-matroid
kind: functor
statement: M(C) = matroid on the n positions of the columns of any generator matrix of C ⊆ F^n; independent of the generator matrix; M(C^⊥) = M(C)^*; the minimal supports of words of C are the cocircuits. Greene, |F| = q, dim C = k: W_C(x,y) = (x−y)^k y^{n−k} T_{M(C)}((x+(q−1)y)/(x−y), x/y).
as-functor: Functor on monomial equivalences of codes to matroid isomorphisms; puncturing is deletion and shortening is contraction.
why: F finite: only for the weight enumerator
origin: derived linear-codes.encoder matroids.represented
compute: Gaussian elimination
engines: Sage: sage.matroids.constructor Matroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/constructor.html)
formal: new
needs: linear-codes.encoder linear-codes.duality linear-codes.weight-enumerator matroids.represented matroids.duality matroids.tutte-polynomial
test: the [7,4] Hamming code has the dual of the Fano matroid; not: codes with isomorphic matroids are monomially equivalent.
from: none
