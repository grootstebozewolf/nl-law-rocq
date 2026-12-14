(** * Cycle 6 (2026-12-11), RED: art. 8.16a lid 1 with art. 8.17 lid 1 and 2,
      Wet IB 2001: "tenzij voor hem de ouderenkorting geldt" switches the
      jonggehandicaptenkorting off for everybody who has reached the AOW age,
      also where the ouderenkorting is smaller than the jonggehandicaptenkorting
      or nil.

    Statute (official consolidated XML in sources/, BWBR0011353, 2026-01-01_1;
    also 2026-02-21_0):
      art. 8.16a lid 1: "De jonggehandicaptenkorting geldt voor de
        belastingplichtige die in het kalenderjaar op grond van de Wet
        arbeidsongeschiktheidsvoorziening jonggehandicapten recht heeft op
        toekenning van een uitkering of op arbeidsondersteuning, tenzij voor
        hem de ouderenkorting geldt."
      art. 8.16a lid 2: "De jonggehandicaptenkorting bedraagt € 923."
      art. 8.17 lid 1: "De ouderenkorting geldt voor de belastingplichtige die
        bij het einde van het kalenderjaar, of indien de belastingplicht in de
        loop van het jaar is geëindigd, bij het einde van de belastingplicht,
        de pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid,
        van de Algemene Ouderdomswet, heeft bereikt."
      art. 8.17 lid 2: "De ouderenkorting bedraagt € 2.067, verminderd, doch
        niet verder dan tot nihil, met 15% van het verzamelinkomen voor zover
        dat meer bedraagt dan € 46.002."

    The defect.  Lid 1 of art. 8.17 makes the ouderenkorting "gelden" by age
    alone.  Lid 2 then lets the AMOUNT fall, with the verzamelinkomen, to
    nihil (from € 59.782).  Art. 8.16a lid 1 asks only whether the
    ouderenkorting "geldt", not what it comes to.  So a belastingplichtige at
    the AOW age with a right to a Wajong benefit and a high verzamelinkomen
    has an ouderenkorting of nihil AND no jonggehandicaptenkorting: the
    reduction to nihil takes the € 923 away as well.  From a verzamelinkomen of
    € 53.628,67 the ouderenkorting is already below the € 923 that it
    replaces.  Until 2012 art. 8.17 lid 1 itself contained the income test
    ("en die een verzamelinkomen heeft van niet meer dan € 35 450"), so the
    ouderenkorting did not "gelden" above the limit and the Wajong credit
    stayed; the income test moved to lid 2 (Stb. 2011, 288) and "geldt" in
    8.16a kept its old text.

    Faithful encoding: [ouderenkorting_bedrag] is lid 2 of art. 8.17 (the
    max with nihil is "doch niet verder dan tot nihil"); [ouderen_geldt] is
    lid 1 (the age is an INPUT, [aow_leeftijd], because it is decided by
    art. 7a AOW, which is not modelled); [jongg_geldt_huidig] is lid 1 of
    art. 8.16a (the right to Wajong benefit or arbeidsondersteuning is an
    INPUT, [wajong_recht]).  Amounts in scaled units as in [Kortingen].
    Not modelled: how the credits are set off against the tax (art. 8.1 to
    8.3), the loonheffing (Wet LB 1964 art. 22aa, 22b), the other
    heffingskortingen, and whether a Wajong right exists at the AOW age in
    practice (Wajong generally ends at the AOW age; the year of reaching it,
    in which the right existed during part of the year, is the case). *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026.
Open Scope Z_scope.

Record Persoon := {
  aow_leeftijd : bool;    (* art. 8.17 lid 1: AOW age reached at the end of the year *)
  wajong_recht : bool;    (* art. 8.16a lid 1: right to Wajong benefit / arbeidsondersteuning *)
  verzamelinkomen : Z     (* cents *)
}.

(** Art. 8.17 lid 2, 2026. *)
Definition ouderen_max : Z := euro 2067.
Definition ouderen_thr : Z := euro 46002.
Definition ouderen_rate : Z := 15000.   (* 15% per 100 000 *)

Definition ouderenkorting_bedrag (v : Z) : Z :=
  Z.max 0 (sc ouderen_max - ouderen_rate * Z.max 0 (v - ouderen_thr)).

(** Art. 8.16a lid 2, 2026. *)
Definition jongg_bedrag : Z := sc (euro 923).

(** Art. 8.17 lid 1: by age alone. *)
Definition ouderen_geldt (p : Persoon) : bool := aow_leeftijd p.

(** Art. 8.16a lid 1 as printed. *)
Definition jongg_geldt_huidig (p : Persoon) : bool :=
  wajong_recht p && negb (ouderen_geldt p).

Definition ouderen_toegekend (p : Persoon) : Z :=
  if ouderen_geldt p then ouderenkorting_bedrag (verzamelinkomen p) else 0.

Definition jongg_toegekend_huidig (p : Persoon) : Z :=
  if jongg_geldt_huidig p then jongg_bedrag else 0.

(** Both credits together, for any rule [j] for the jonggehandicaptenkorting
    (the current text and the amended rule of
    [JonggehandicaptenOuderenkortingWijziging] are instances). *)
Definition totaal_met (j : Persoon -> Z) (p : Persoon) : Z :=
  ouderen_toegekend p + j p.

(** Both credits together, current text. *)
Definition totaal_huidig (p : Persoon) : Z :=
  totaal_met jongg_toegekend_huidig p.

(** A rule that gives at least as much jonggehandicaptenkorting everywhere
    gives at least as much credit together. *)
Lemma totaal_met_mono : forall (j1 j2 : Persoon -> Z) p,
  j1 p <= j2 p -> totaal_met j1 p <= totaal_met j2 p.
Proof. intros j1 j2 p H. unfold totaal_met. lia. Qed.

(** ** The QEX: Wanda, verzamelinkomen € 60.000, reaches the AOW age in the
    year in which she still had a Wajong right. *)
Definition wanda : Persoon :=
  {| aow_leeftijd := true; wajong_recht := true; verzamelinkomen := euro 60000 |}.

(** The same person one year before the AOW age. *)
Definition wanda_vorig_jaar : Persoon :=
  {| aow_leeftijd := false; wajong_recht := true; verzamelinkomen := euro 60000 |}.

Theorem qex_ouderenkorting_nihil : ouderenkorting_bedrag (euro 60000) = 0.
Proof. vm_compute. reflexivity. Qed.

(** Both credits are nihil: reaching the AOW age took the € 923 away and gave
    nothing for it. *)
Theorem qex_wanda_totaal_nihil : totaal_huidig wanda = 0.
Proof. vm_compute. reflexivity. Qed.

Theorem qex_wanda_vorig_jaar_krijgt_923 : totaal_huidig wanda_vorig_jaar = jongg_bedrag.
Proof. vm_compute. reflexivity. Qed.

Theorem qex_ouder_worden_kost_923 :
  totaal_huidig wanda < totaal_huidig wanda_vorig_jaar.
Proof. vm_compute. reflexivity. Qed.

(** ** General: where exactly the ouderenkorting is smaller than the credit
    it replaces. *)

(** Up to € 53.628,66 the ouderenkorting is at least the € 923 ... *)
Theorem ouderen_ten_minste_jongg_tot : forall v,
  v <= euro 53628 + 66 -> jongg_bedrag <= ouderenkorting_bedrag v.
Proof.
  intros v H. unfold ouderenkorting_bedrag, jongg_bedrag, ouderen_max, ouderen_thr,
    ouderen_rate, sc, S, euro in *. lia.
Qed.

(** ... from € 53.628,67 it is below it. *)
Theorem ouderen_minder_dan_jongg_vanaf : forall v,
  euro 53628 + 67 <= v -> ouderenkorting_bedrag v < jongg_bedrag.
Proof.
  intros v H. unfold ouderenkorting_bedrag, jongg_bedrag, ouderen_max, ouderen_thr,
    ouderen_rate, sc, S, euro in *. lia.
Qed.

(** From € 59.782 on it is nihil (46.002 + 2.067 / 15% = 46.002 + 13.780),
    and below that it is positive. *)
Theorem ouderen_nihil_vanaf : forall v,
  euro 59782 <= v -> ouderenkorting_bedrag v = 0.
Proof.
  intros v H. unfold ouderenkorting_bedrag, ouderen_max, ouderen_thr,
    ouderen_rate, sc, S, euro in *. lia.
Qed.

Theorem ouderen_positief_tot : forall v,
  v < euro 59782 -> 0 < ouderenkorting_bedrag v.
Proof.
  intros v H. unfold ouderenkorting_bedrag, ouderen_max, ouderen_thr,
    ouderen_rate, sc, S, euro in *. lia.
Qed.

(** The defect, general: at the AOW age with a Wajong right and a
    verzamelinkomen from € 53.628,67, the two credits together are LESS than
    the jonggehandicaptenkorting alone would be (and the person is worse off
    than the year before, same income and right). *)
Theorem huidig_minder_dan_jongg_alleen : forall p,
  aow_leeftijd p = true -> wajong_recht p = true ->
  euro 53628 + 67 <= verzamelinkomen p ->
  totaal_huidig p < jongg_bedrag.
Proof.
  intros p Ha Hw Hv. unfold totaal_huidig, totaal_met, ouderen_toegekend, jongg_toegekend_huidig,
    jongg_geldt_huidig, ouderen_geldt. rewrite Ha, Hw. simpl.
  pose proof (ouderen_minder_dan_jongg_vanaf _ Hv). lia.
Qed.

(** From € 59.782 on the reading of "geldt" as an age test makes the
    jonggehandicaptenkorting disappear for nothing: both credits are nihil. *)
Theorem huidig_nihil_vanaf : forall p,
  aow_leeftijd p = true -> wajong_recht p = true ->
  euro 59782 <= verzamelinkomen p -> totaal_huidig p = 0.
Proof.
  intros p Ha Hw Hv. unfold totaal_huidig, totaal_met, ouderen_toegekend, jongg_toegekend_huidig,
    jongg_geldt_huidig, ouderen_geldt. rewrite Ha, Hw. simpl.
  rewrite (ouderen_nihil_vanaf _ Hv). reflexivity.
Qed.
