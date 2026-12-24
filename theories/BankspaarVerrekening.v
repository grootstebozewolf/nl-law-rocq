(** * Cycle 19 (2026-12-24), RED: art. 10bis.1 lid 4 and art. 10bis.2 lid 6
      Wet IB 2001 condition each other.

    Statute (official consolidated XML in sources/, BWBR0011353 2026-01-01_1;
    same wording in 2026-02-21_0; version history in
    sources/IB2001_art10bis.1_lid4_10bis.2_lid6_bankspaar_2013-2026.txt):

      art. 10bis.1 lid 4: "Indien na een verrekening op grond van artikel
        3:265d van de Wet op het financieel toezicht van een spaarrekening
        eigen woning met een eigenwoningschuld, uiterlijk het kalenderjaar
        volgend op het jaar waarin de verrekening heeft plaatsgevonden
        opnieuw een schuld wordt aangegaan, wordt deze opnieuw aangegane
        schuld tot het beloop van die verrekening geacht te zijn aangegaan
        in verband met een eigen woning. De eerste zin vindt alleen
        toepassing voor zover in samenhang met de opnieuw aangegane schuld
        weer een spaarrekening eigen woning wordt geopend als bedoeld in
        artikel 10bis.2, zesde lid."
      art. 10bis.2 lid 6: "In geval van verrekening op grond van artikel
        3:265d van de Wet op het financieel toezicht van een spaarrekening
        eigen woning met een eigenwoningschuld wordt, indien uiterlijk het
        kalenderjaar volgend op het jaar waarin de verrekening heeft
        plaatsgevonden een vervangende spaarrekening wordt aangegaan, deze
        nieuwe spaarrekening tot het beloop van die verrekening aangemerkt
        als voortzetting van de voorgaande spaarrekening eigen woning, mits
        in samenhang met die spaarrekening weer een schuld wordt aangegaan
        als bedoeld in artikel 10bis.1, vierde lid."
      art. 10bis.9 lid 3: "... opnieuw een schuld is aangegaan als bedoeld
        in artikel 10bis.1, vierde lid, wordt in de tussenliggende periode
        voor de toepassing van artikel 3.119aa tot het beloop van de
        verrekening geacht geen sprake te zijn van een vervreemding."

    The defect.  Lid 4 applies only if the replacement spaarrekening is one
    "als bedoeld in artikel 10bis.2, zesde lid", i.e. one that lid 6 treats
    as a continuation.  Lid 6 does so only "mits ... een schuld wordt
    aangegaan als bedoeld in artikel 10bis.1, vierde lid", i.e. a debt that
    lid 4 treats as incurred for an eigen woning.  Each provision's
    condition is the other's result.  As with BW 3:105/3:125 (cycle
    2026-12-07), the text is encoded as a consistency condition on a
    candidate outcome (does lid 4 apply, does lid 6 apply).  When the
    factual conditions of both (verrekening, new debt and replacement
    account in time, in samenhang) hold, both "yes, yes" and "no, no" are
    consistent: the text does not decide whether the restored debt is an
    eigenwoningschuld under the transitional regime.  Lid 3 of art. 10bis.9
    inherits the question.

    Reading note.  "als bedoeld in" can also be read as pointing at the
    situation described in the other provision (verrekening, timing,
    samenhang) rather than at its legal consequence.  Under that reading
    both apply.  The text does not say which reading is meant; the
    memorie van toelichting (Kamerstukken II 2013/14, 33 756, nr. 3, art.
    3.3 onderdelen A and B) describes the condition as factual: a
    replacement spaarrekening eigen woning must have been opened in time.

    Abstractions.  The verrekening under art. 3:265d Wft, the new debt and
    the replacement account within the statutory period, and "in
    samenhang" are input booleans.  Amounts ("tot het beloop van die
    verrekening") are not modelled: the question is whether the provisions
    apply at all.  Art. 10bis.9 lid 3 is not modelled separately. *)

From Stdlib Require Import Bool.

Record Herstel : Type := mkHerstel {
  bs_verrekening : bool;   (* set-off of the SEW against the eigenwoningschuld, art. 3:265d Wft *)
  bs_schuld : bool;        (* a new debt incurred within the statutory period *)
  bs_rekening : bool;      (* a replacement spaarrekening opened within the statutory period *)
  bs_samenhang : bool      (* debt and account opened in samenhang with each other *)
}.

(** The factual conditions of the first sentence of lid 4 and of lid 6. *)
Definition bs_feiten (h : Herstel) : bool :=
  bs_verrekening h && bs_schuld h && bs_rekening h && bs_samenhang h.

(** A candidate outcome: does lid 4 apply, does lid 6 apply. *)
Record BsUitkomst : Type := mkBsUitkomst { bs_lid4 : bool; bs_lid6 : bool }.

(** Current text, literal reading: lid 4 applies iff the facts hold and the
    account is one "als bedoeld in artikel 10bis.2, zesde lid" (lid 6
    applies); lid 6 applies iff the facts hold and the debt is one "als
    bedoeld in artikel 10bis.1, vierde lid" (lid 4 applies). *)
Definition bs_lid4_huidig (h : Herstel) (u : BsUitkomst) : bool :=
  bs_feiten h && bs_lid6 u.

Definition bs_lid6_huidig (h : Herstel) (u : BsUitkomst) : bool :=
  bs_feiten h && bs_lid4 u.

Definition bs_consistent_huidig (h : Herstel) (u : BsUitkomst) : Prop :=
  bs_lid4 u = bs_lid4_huidig h u /\ bs_lid6 u = bs_lid6_huidig h u.

(** Descriptive reading of "als bedoeld in": the other provision's factual
    situation, not its consequence. *)
Definition bs_beschrijvend (h : Herstel) : BsUitkomst :=
  mkBsUitkomst (bs_feiten h) (bs_feiten h).

(** ** One consistency predicate for both texts.  [kruis] = true: lid 4
    requires lid 6 to apply (current text); [kruis] = false: lid 4 depends
    on the facts only (the proposed text).  Lid 6 is the same in both. *)
Definition bs_lid4_met (kruis : bool) (h : Herstel) (u : BsUitkomst) : bool :=
  bs_feiten h && (if kruis then bs_lid6 u else true).

Definition bs_lid6_met (h : Herstel) (u : BsUitkomst) : bool :=
  bs_feiten h && bs_lid4 u.

Definition bs_consistent_met (kruis : bool) (h : Herstel) (u : BsUitkomst) : Prop :=
  bs_lid4 u = bs_lid4_met kruis h u /\ bs_lid6 u = bs_lid6_met h u.

Lemma bs_consistent_huidig_met : forall h u,
  bs_consistent_huidig h u <-> bs_consistent_met true h u.
Proof. intros h u. split; intros H; exact H. Qed.

(** ** QEX: Noor restores her bankspaarrekening eigen woning *)

(** Noor's bank fails in March 2025.  Under art. 3:265d Wft her
    spaarrekening eigen woning (EUR 40.000) is set off against her
    eigenwoningschuld.  In September 2025 she opens a replacement
    spaarrekening eigen woning and takes out a new debt of EUR 40.000 in
    connection with it, both within the statutory period and in samenhang. *)
Definition bs_noor : Herstel := mkHerstel true true true true.

(** The same facts, but no replacement account is opened. *)
Definition noor_zonder_rekening : Herstel := mkHerstel true true false true.

(** Both (lid 4 applies, lid 6 applies) and (neither applies) satisfy the
    current text for Noor. *)
Theorem qex_10bis_twee_uitkomsten :
  bs_consistent_huidig bs_noor (mkBsUitkomst true true)
  /\ bs_consistent_huidig bs_noor (mkBsUitkomst false false)
  /\ mkBsUitkomst true true <> mkBsUitkomst false false.
Proof.
  split; [split; reflexivity|]. split; [split; reflexivity|]. discriminate.
Qed.

(** No mixed outcome is consistent, and nothing else either. *)
Theorem qex_10bis_precies_twee : forall u,
  bs_consistent_huidig bs_noor u ->
  u = mkBsUitkomst true true \/ u = mkBsUitkomst false false.
Proof.
  intros [a b] [Ha Hb]; simpl in Ha, Hb.
  destruct a, b; simpl in *; try discriminate.
  - left; reflexivity.
  - right; reflexivity.
Qed.

(** The descriptive reading gives Noor the restoration. *)
Theorem qex_10bis_beschrijvend :
  bs_beschrijvend bs_noor = mkBsUitkomst true true.
Proof. reflexivity. Qed.

(** So the current text does not determine one outcome for every case. *)
Theorem bs_huidig_niet_eenduidig :
  ~ (forall h u1 u2, bs_consistent_huidig h u1 -> bs_consistent_huidig h u2 -> u1 = u2).
Proof.
  intros H. destruct qex_10bis_twee_uitkomsten as [H1 [H2 Hne]].
  apply Hne. exact (H bs_noor _ _ H1 H2).
Qed.

(** General: whenever the facts hold, both outcomes are consistent. *)
Theorem bs_twee_uitkomsten_bij_feiten : forall h,
  bs_feiten h = true ->
  bs_consistent_huidig h (mkBsUitkomst true true)
  /\ bs_consistent_huidig h (mkBsUitkomst false false).
Proof.
  intros h Hf. split; split; unfold bs_lid4_huidig, bs_lid6_huidig; simpl; rewrite Hf; reflexivity.
Qed.

(** Where a factual condition fails, the text does decide: neither applies. *)
Theorem bs_geen_feiten_eenduidig : forall h u,
  bs_feiten h = false -> bs_consistent_huidig h u ->
  u = mkBsUitkomst false false.
Proof.
  intros h [a b] Hf [Ha Hb].
  unfold bs_lid4_huidig in Ha; unfold bs_lid6_huidig in Hb; simpl in Ha, Hb.
  rewrite Hf in Ha, Hb; simpl in Ha, Hb.
  subst a b; reflexivity.
Qed.

Theorem qex_10bis_zonder_rekening : forall u,
  bs_consistent_huidig noor_zonder_rekening u -> u = mkBsUitkomst false false.
Proof. intros u Hu. apply (bs_geen_feiten_eenduidig noor_zonder_rekening u); [reflexivity | exact Hu]. Qed.
