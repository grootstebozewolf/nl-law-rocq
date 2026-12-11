(** * Cycle 6 (2026-12-11), GREEN: art. 8.16a Wet IB 2001, the
      jonggehandicaptenkorting is reduced by the ouderenkorting instead of
      being switched off by it.

    Proposed rule (suggested wetswijziging in docs/cycles/2026-12-11-*.md):
      lid 1: ", tenzij voor hem de ouderenkorting geldt" is deleted;
      lid 2: "De jonggehandicaptenkorting bedraagt € 923." gets a second
      sentence: "Indien voor de belastingplichtige de ouderenkorting geldt,
      wordt de jonggehandicaptenkorting verminderd met de ouderenkorting,
      doch niet verder dan tot nihil."
    Art. 8.17 is not touched.  Effect: a person at the AOW age with a Wajong
    right has the larger of the two amounts, as the current text does while
    the ouderenkorting is the larger one.

    Open-textured notions stay inputs: the AOW age (art. 7a AOW) and the
    Wajong right are the booleans of [Persoon].  NOT claimed: anything about
    the set-off of the credits against the tax (art. 8.1 to 8.3), the
    loonheffing (art. 22aa and 22b Wet LB 1964, where neither credit excludes
    the other), or whether the right to Wajong benefit exists at the AOW age. *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 JonggehandicaptenOuderenkorting.
Open Scope Z_scope.

(** Lid 1, amended: no exception for the ouderenkorting. *)
Definition jongg_geldt_nieuw (p : Persoon) : bool := wajong_recht p.

(** Lid 2, amended: the amount, reduced by the ouderenkorting where that
    "geldt", not below nihil. *)
Definition jongg_bedrag_nieuw (p : Persoon) : Z :=
  if ouderen_geldt p
  then Z.max 0 (jongg_bedrag - ouderenkorting_bedrag (verzamelinkomen p))
  else jongg_bedrag.

Definition jongg_toegekend_nieuw (p : Persoon) : Z :=
  if jongg_geldt_nieuw p then jongg_bedrag_nieuw p else 0.

Definition totaal_nieuw (p : Persoon) : Z :=
  totaal_met jongg_toegekend_nieuw p.

(** ** The QEX case is resolved: Wanda keeps the € 923. *)
Theorem nieuw_wanda : totaal_nieuw wanda = jongg_bedrag.
Proof. vm_compute. reflexivity. Qed.

Theorem nieuw_wanda_niet_slechter_dan_vorig_jaar :
  totaal_nieuw wanda_vorig_jaar <= totaal_nieuw wanda.
Proof. vm_compute. discriminate. Qed.

(** ** What the amended rule gives: with a Wajong right at the AOW age, the
    larger of the ouderenkorting and the jonggehandicaptenkorting, not their
    sum. *)
Theorem nieuw_is_het_grootste : forall p,
  aow_leeftijd p = true -> wajong_recht p = true ->
  totaal_nieuw p = Z.max (ouderenkorting_bedrag (verzamelinkomen p)) jongg_bedrag.
Proof.
  intros p Ha Hw. unfold totaal_nieuw, totaal_met, ouderen_toegekend, jongg_toegekend_nieuw,
    jongg_geldt_nieuw, jongg_bedrag_nieuw, ouderen_geldt. rewrite Ha, Hw. cbn [andb negb]; cbv iota beta.
  lia.
Qed.

(** ** Existing behaviour elsewhere is kept. *)

(** Not at the AOW age: unchanged. *)
Theorem behoud_zonder_aow_leeftijd : forall p,
  aow_leeftijd p = false -> totaal_nieuw p = totaal_huidig p.
Proof.
  intros p Ha. unfold totaal_nieuw, totaal_huidig, totaal_met, ouderen_toegekend,
    jongg_toegekend_nieuw, jongg_toegekend_huidig, jongg_geldt_nieuw,
    jongg_geldt_huidig, jongg_bedrag_nieuw, ouderen_geldt. rewrite Ha. cbn [andb negb]; cbv iota beta.
  destruct (wajong_recht p); reflexivity.
Qed.

(** Without a Wajong right: unchanged (nothing to reduce). *)
Theorem behoud_zonder_wajong_recht : forall p,
  wajong_recht p = false -> totaal_nieuw p = totaal_huidig p.
Proof.
  intros p Hw. unfold totaal_nieuw, totaal_huidig, totaal_met, jongg_toegekend_nieuw,
    jongg_toegekend_huidig, jongg_geldt_nieuw, jongg_geldt_huidig. rewrite Hw.
  cbn [andb negb]; cbv iota beta. destruct (ouderen_geldt p); reflexivity.
Qed.

(** At the AOW age with a Wajong right, as long as the ouderenkorting is at
    least the jonggehandicaptenkorting (verzamelinkomen up to € 53.628,66):
    unchanged. *)
Theorem behoud_zolang_ouderenkorting_ten_minste : forall p,
  jongg_bedrag <= ouderenkorting_bedrag (verzamelinkomen p) ->
  totaal_nieuw p = totaal_huidig p.
Proof.
  intros p H. destruct (aow_leeftijd p) eqn:Ha.
  - destruct (wajong_recht p) eqn:Hw.
    + rewrite nieuw_is_het_grootste by assumption.
      unfold totaal_huidig, totaal_met, ouderen_toegekend, jongg_toegekend_huidig,
        jongg_geldt_huidig, ouderen_geldt. rewrite Ha, Hw. cbn [andb negb]; cbv iota beta. lia.
    + apply behoud_zonder_wajong_recht; assumption.
  - apply behoud_zonder_aow_leeftijd; assumption.
Qed.

Theorem behoud_tot_53628_66 : forall p,
  verzamelinkomen p <= euro 53628 + 66 -> totaal_nieuw p = totaal_huidig p.
Proof.
  intros p H. apply behoud_zolang_ouderenkorting_ten_minste.
  apply ouderen_ten_minste_jongg_tot; exact H.
Qed.

(** The amendment never gives less ... *)
Theorem nieuw_nooit_minder : forall p, totaal_huidig p <= totaal_nieuw p.
Proof.
  intros p. apply totaal_met_mono. unfold jongg_toegekend_huidig,
    jongg_toegekend_nieuw, jongg_geldt_huidig, jongg_geldt_nieuw,
    jongg_bedrag_nieuw, ouderen_geldt.
  destruct (aow_leeftijd p); destruct (wajong_recht p); cbn [andb negb]; cbv iota beta; lia.
Qed.

(** ... and differs from the current text only at the AOW age, with a
    Wajong right, where the ouderenkorting is below the jonggehandicaptenkorting. *)
Theorem verschil_alleen_waar_ouderenkorting_lager : forall p,
  totaal_nieuw p <> totaal_huidig p ->
  aow_leeftijd p = true /\ wajong_recht p = true /\
  ouderenkorting_bedrag (verzamelinkomen p) < jongg_bedrag.
Proof.
  intros p H.
  destruct (aow_leeftijd p) eqn:Ha; [|exfalso; apply H; apply behoud_zonder_aow_leeftijd; exact Ha].
  destruct (wajong_recht p) eqn:Hw; [|exfalso; apply H; apply behoud_zonder_wajong_recht; exact Hw].
  repeat split; auto.
  destruct (Z_lt_ge_dec (ouderenkorting_bedrag (verzamelinkomen p)) jongg_bedrag) as [L|G];
    [exact L|exfalso; apply H; apply behoud_zolang_ouderenkorting_ten_minste; lia].
Qed.

(** The two credits together never exceed the larger of the two amounts
    (for every person, not only at the AOW age with a Wajong right). *)
Theorem nieuw_hoogstens_het_grootste : forall p,
  totaal_nieuw p <= Z.max (ouderenkorting_bedrag (verzamelinkomen p)) jongg_bedrag.
Proof.
  intros p. assert (0 <= jongg_bedrag) by (vm_compute; discriminate).
  unfold totaal_nieuw, totaal_met, ouderen_toegekend, jongg_toegekend_nieuw,
    jongg_geldt_nieuw, jongg_bedrag_nieuw, ouderen_geldt.
  destruct (aow_leeftijd p); destruct (wajong_recht p); cbn [andb negb]; cbv iota beta; lia.
Qed.

(** More verzamelinkomen never gives more credit (as under the current
    text for the ouderenkorting alone). *)
Theorem nieuw_antitoon : forall p v1 v2,
  v1 <= v2 ->
  totaal_nieuw {| aow_leeftijd := aow_leeftijd p; wajong_recht := wajong_recht p; verzamelinkomen := v2 |}
  <= totaal_nieuw {| aow_leeftijd := aow_leeftijd p; wajong_recht := wajong_recht p; verzamelinkomen := v1 |}.
Proof.
  intros p v1 v2 H. unfold totaal_nieuw, totaal_met, ouderen_toegekend, jongg_toegekend_nieuw,
    jongg_geldt_nieuw, jongg_bedrag_nieuw, ouderen_geldt, ouderenkorting_bedrag,
    ouderen_max, ouderen_thr, ouderen_rate; cbn [aow_leeftijd wajong_recht verzamelinkomen].
  destruct (aow_leeftijd p); destruct (wajong_recht p); cbn [andb negb]; cbv iota beta; lia.
Qed.
