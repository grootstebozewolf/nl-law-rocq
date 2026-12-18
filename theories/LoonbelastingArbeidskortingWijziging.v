(** * Cycle 9 (2026-12-14), GREEN: proposed amendment of art. 22a lid 2
      onderdeel c Wet op de loonbelasting 1964: the base of onderdeel c
      becomes the same as that of onderdelen b and d.

    Proposed wetswijziging (text in docs/cycles/2026-12-14-lb-22a-arbeidsinkomen.md):
      In artikel 22a, tweede lid, onderdeel c, van de Wet op de loonbelasting
      1964 wordt "van het arbeidsinkomen voor zover dat meer bedraagt dan"
      vervangen door "van dat loon voorzover dit bij een tijdvakloon op
      jaarbasis meer bedraagt dan".

    Amended rule: the amount compared with the threshold of onderdeel c is
    the loon on annual basis, i.e. [lb_ak_met w w].  Nothing else changes:
    the amounts and percentages, the caps, onderdelen a, b and d, and art.
    22d stay as they are.  No open notion is left in the rule: the loon on
    annual basis is the same input that onderdelen a, b and d already use.

    What is proved (and what is not).
    - The QEX of [LoonbelastingArbeidskorting] is resolved: the amended
      credit depends on the loon on annual basis only, not on the loon of the
      tijdvak and not on other income ([nieuw_qex_onafhankelijk]), and equals
      the current reading R1 for Esther.
    - Existing behaviour: the amended credit equals reading R1 (by
      definition, [nieuw_is_lezing_jaarbasis]); under the presumption that
      the werknemer's arbeidsinkomen in the sense of the Wet IB 2001 is his
      loon it equals the credit of art. 8.11 Wet IB ([nieuw_gelijk_ak_als_arbeidsinkomen_is_loon]);
      wherever onderdeel c cannot add anything (loon up to € 25.845) it equals
      the credit for every base up to € 25.845 ([nieuw_gelijk_zolang_c_niet_telt]);
      and it lies between the readings with a base not above, and a base not
      below, the annual loon ([nieuw_tussen_lezingen]).
    Not proved: that the amended text equals what the Belastingdienst
    withholds today; the withholding tables (art. 25 Wet LB), art. 22a lid 3,
    and the second sentence of art. 8.11 lid 2 Wet IB are not modelled. *)
From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 Box1 Kortingen LoonbelastingArbeidskorting.
Open Scope Z_scope.

(** The amended credit, for loon on annual basis [w]. *)
Definition lb_ak_nieuw (w : Z) : Z := lb_ak_met w w.

Definition arbeidskorting_nieuw (x : werknemer) : Z := lb_ak_nieuw (loon_jaarbasis x).

(** It is the reading R1 of the current text. *)
Theorem nieuw_is_lezing_jaarbasis :
  forall x, arbeidskorting_nieuw x = lezing_jaarbasis x.
Proof. intros x. reflexivity. Qed.

(** ** The QEX is resolved. *)
Theorem nieuw_qex_onafhankelijk :
  forall x y, loon_jaarbasis x = loon_jaarbasis y ->
    arbeidskorting_nieuw x = arbeidskorting_nieuw y.
Proof. intros x y H. unfold arbeidskorting_nieuw. rewrite H. reflexivity. Qed.

Theorem nieuw_qex_esther :
  arbeidskorting_nieuw esther1 = arbeidskorting_nieuw esther2 /\
  arbeidskorting_nieuw esther1 = 55760225000.
Proof. split; vm_compute; reflexivity. Qed.

(** ** Existing behaviour kept. *)

(** Presumption: if the arbeidsinkomen of the Wet IB 2001 is the annual
    loon (a werknemer without profit), the amended credit is the credit of
    art. 8.11 lid 2 first sentence. *)
Theorem nieuw_gelijk_ak_als_arbeidsinkomen_is_loon :
  forall x, arbeidsinkomen_ib x = loon_jaarbasis x ->
    arbeidskorting_nieuw x = ak (arbeidsinkomen_ib x).
Proof.
  intros x H. rewrite H. unfold arbeidskorting_nieuw, lb_ak_nieuw.
  exact (lezing_jaarbasis_is_ak x).
Qed.

(** Up to a loon of € 25.845 onderdeel c adds nothing in the amended text,
    and neither does it in any reading whose base is not above € 25.845. *)
Theorem nieuw_gelijk_zolang_c_niet_telt :
  forall gc w, gc <= ak_c_thr -> w <= ak_c_thr ->
    lb_ak_nieuw w = lb_ak_met gc w.
Proof. intros; unfold lb_ak_nieuw; unfold_lb; lia. Qed.

(** The amended credit lies between the readings with a base not above and a
    base not below the annual loon (the credit is monotone in the base of
    onderdeel c). *)
Theorem nieuw_tussen_lezingen :
  forall gc1 gc2 w, gc1 <= w -> w <= gc2 ->
    lb_ak_met gc1 w <= lb_ak_nieuw w <= lb_ak_met gc2 w.
Proof.
  intros gc1 gc2 w H1 H2. unfold lb_ak_nieuw. split;
    apply lb_ak_mono_grondslag; assumption.
Qed.

(** Bounds of the amended credit: not negative, at most € 5.685. *)
Theorem nieuw_grenzen : forall w, 0 <= lb_ak_nieuw w <= sc ak_abc_max.
Proof. intros; unfold lb_ak_nieuw; unfold_lb; lia. Qed.
