(** * Cycle 18 (2026-12-23), RED: art. 3.76 lid 4 with lid 2 Wet IB 2001.
      For an entrepreneur who has reached the AOW age, the
      zelfstandigenaftrek is "50% van het bedrag van de zelfstandigenaftrek
      volgens het tweede en derde lid", but lid 2 states an amount only for
      an entrepreneur who has NOT reached that age.

    Statute (official consolidated XML in sources/, BWBR0011353 2026-01-01_1;
    version history in sources/IB2001_art3.76_zelfstandigenaftrek_aow_2002-2026.txt):

      lid 1: "De zelfstandigenaftrek geldt voor de ondernemer die aan het
        urencriterium voldoet."
      lid 2: "Indien de ondernemer bij het begin van het kalenderjaar de
        pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van
        de Algemene Ouderdomswet, nog niet heeft bereikt, bedraagt de
        zelfstandigenaftrek € 1.200."
      lid 3: starters (one or more of the five preceding years no
        entrepreneur, at most twice applied, not art. 14c Vpb):
        "wordt de zelfstandigenaftrek verhoogd met € 2123".
      lid 4: "Indien de ondernemer bij het begin van het kalenderjaar de
        pensioengerechtigde leeftijd, [...] heeft bereikt, bedraagt de
        zelfstandigenaftrek 50% van het bedrag van de zelfstandigenaftrek
        volgens het tweede en derde lid."
      lid 5, first and second sentence: not more than the winst, except for
        an entrepreneur who qualifies for the lid 3 verhoging.

    The defect.  Lid 4 applies exactly when lid 2's condition fails.  Read
    as written, lid 2 fixes the zelfstandigenaftrek at € 1.200 only for an
    entrepreneur below the AOW age; for the entrepreneur of lid 4 lid 2
    fixes no amount, so "the amount of the zelfstandigenaftrek according to
    lid 2" has no referent and lid 4 has nothing to halve.  Lid 1 says the
    deduction "geldt"; no lid gives it an amount (strict reading).  The
    wide reading takes "het bedrag volgens het tweede lid" as the € 1.200
    printed there, regardless of its condition, and gives € 600 (plus half
    of € 2123 for a starter).  Both readings are encoded; the text does not
    choose between them.  The conditional lid 2 and lid 4 were inserted
    together (BWB bron Stb. 2006, 682, in werking 2007-01-01).

    Abstractions.  Urencriterium, the AOW-age test and the lid 3 starter
    test (incl. the art. 14c Vpb exception) are input booleans.  Winst
    (lid 10) is cents.  50% truncates on cents; the amounts used are even.
    Lid 5's cap is modelled; the niet-gerealiseerde zelfstandigenaftrek
    (lid 5 third/fourth sentence, lid 6-9) is not. *)

From Stdlib Require Import ZArith Bool Lia.
From NLLaw Require Import Params2026.
Local Open Scope Z_scope.

Record Zelfst : Type := mkZelfst {
  zsa_urencrit : bool;   (* lid 1 *)
  zsa_aow : bool;        (* lid 2 / lid 4: AOW age reached at start of year *)
  zsa_starter : bool;    (* lid 3 conditions, art. 14c Vpb exception folded in *)
  zsa_winst : Z          (* lid 10, cents *)
}.

Definition zsa_bedrag2 : Z := euro 1200.
Definition zsa_verhoging : Z := euro 2123.

(** Lid 2 as written: an amount only below the AOW age. *)
Definition zsa_lid2 (z : Zelfst) : option Z :=
  if zsa_aow z then None else Some zsa_bedrag2.

(** Lid 3. *)
Definition zsa_lid3 (z : Zelfst) : Z :=
  if zsa_starter z then zsa_verhoging else 0.

(** "het bedrag van de zelfstandigenaftrek volgens het tweede en derde lid". *)
Definition zsa_volgens_2_3 (z : Zelfst) : option Z :=
  match zsa_lid2 z with Some b => Some (b + zsa_lid3 z) | None => None end.

(** Lid 5, first two sentences: capped at the winst unless lid 3 applies. *)
Definition zsa_lid5 (z : Zelfst) (b : Z) : Z :=
  if zsa_starter z then b else Z.min b (Z.max 0 (zsa_winst z)).

(** The amount under lid 2-5, given what "volgens het tweede en derde lid"
    means for lid 4 ([v]). *)
Definition zsa_aftrek_met (v : Zelfst -> option Z) (z : Zelfst) : option Z :=
  if negb (zsa_urencrit z) then Some 0
  else if zsa_aow z then
    match v z with Some b => Some (zsa_lid5 z (b / 2)) | None => None end
  else
    match zsa_lid2 z with
    | Some b => Some (zsa_lid5 z (b + zsa_lid3 z))
    | None => None
    end.

(** Strict reading: lid 4 halves what lid 2 and lid 3 actually give. *)
Definition zsa_aftrek (z : Zelfst) : option Z := zsa_aftrek_met zsa_volgens_2_3 z.

(** Wide reading: lid 4 halves the printed € 1.200 plus the verhoging. *)
Definition zsa_volgens_ruim (z : Zelfst) : option Z :=
  Some (zsa_bedrag2 + zsa_lid3 z).

Definition zsa_aftrek_ruim (z : Zelfst) : option Z := zsa_aftrek_met zsa_volgens_ruim z.

(** ** Reading-independent facts about [zsa_aftrek_met].  Lid 4's reading
    [v] matters only at AOW age with the urencriterium. *)
Lemma zsa_aftrek_met_onder_aow : forall v w z,
  zsa_aow z = false -> zsa_aftrek_met v z = zsa_aftrek_met w z.
Proof. intros v w z Ha. unfold zsa_aftrek_met. rewrite Ha. reflexivity. Qed.

Lemma zsa_aftrek_met_zonder_urencrit : forall v w z,
  zsa_urencrit z = false -> zsa_aftrek_met v z = zsa_aftrek_met w z.
Proof. intros v w z Hu. unfold zsa_aftrek_met. rewrite Hu. reflexivity. Qed.

Lemma zsa_aftrek_met_totaal : forall v z,
  (zsa_aow z = true -> exists b, v z = Some b) ->
  exists n, zsa_aftrek_met v z = Some n.
Proof.
  intros v z Hv. unfold zsa_aftrek_met, zsa_lid2.
  destruct (negb (zsa_urencrit z)); [eexists; reflexivity|].
  destruct (zsa_aow z).
  - destruct (Hv eq_refl) as [b Hb]. rewrite Hb. eexists; reflexivity.
  - eexists; reflexivity.
Qed.

(** ** Lid 2 and lid 4 have disjoint conditions. *)
Theorem zsa_lid2_geen_bij_aow : forall z, zsa_aow z = true -> zsa_lid2 z = None.
Proof. intros z H. unfold zsa_lid2. rewrite H. reflexivity. Qed.

(** ** QEX.  Gerrit, 2026: AOW age reached before 1 January, 1300 hours
    (urencriterium), not a starter, winst € 30.000. *)
Definition gerrit : Zelfst := mkZelfst true true false (euro 30000).

(** Gerrit one year younger: below the AOW age, same facts. *)
Definition gerrit_jonger : Zelfst := mkZelfst true false false (euro 30000).

(** A starter who has reached the AOW age, winst € 30.000. *)
Definition gerrit_starter : Zelfst := mkZelfst true true true (euro 30000).

Theorem zsa_qex_strikt : zsa_aftrek gerrit = None.
Proof. vm_compute. reflexivity. Qed.

Theorem zsa_qex_starter_strikt : zsa_aftrek gerrit_starter = None.
Proof. vm_compute. reflexivity. Qed.

Theorem zsa_qex_ruim :
  zsa_aftrek_ruim gerrit = Some (euro 600) /\
  zsa_aftrek_ruim gerrit_starter = Some 166150.
Proof. vm_compute. split; reflexivity. Qed.

Theorem zsa_qex_jonger : zsa_aftrek gerrit_jonger = Some (euro 1200).
Proof. vm_compute. reflexivity. Qed.

(** The readings disagree on Gerrit: no amount against € 600. *)
Theorem zsa_qex_lezingen : zsa_aftrek gerrit <> zsa_aftrek_ruim gerrit.
Proof. vm_compute. discriminate. Qed.

(** ** General: under the strict reading every entrepreneur who meets the
    urencriterium and has reached the AOW age gets no amount. *)
Theorem zsa_gap : forall z,
  zsa_urencrit z = true -> zsa_aow z = true -> zsa_aftrek z = None.
Proof.
  intros z Hu Ha. unfold zsa_aftrek, zsa_aftrek_met, zsa_volgens_2_3.
  rewrite Hu, Ha, (zsa_lid2_geen_bij_aow z Ha). reflexivity.
Qed.

(** Below the AOW age the two readings agree. *)
Theorem zsa_lezingen_eens_onder_aow : forall z,
  zsa_aow z = false -> zsa_aftrek z = zsa_aftrek_ruim z.
Proof. intros z Ha. apply zsa_aftrek_met_onder_aow, Ha. Qed.
