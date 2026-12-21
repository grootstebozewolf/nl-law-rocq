(** * Cycle 16 (2026-12-21), GREEN: art. 10.6b lid 3 Wet IB 2001 cites
      "artikel 8.10, tweede lid", so the 108% rule sets the income
      threshold of the algemene heffingskorting.

    Proposed rule (suggested wetswijziging in
    docs/cycles/2026-12-21-ahk-drempel-8-10.md):
      In artikel 10.6b, derde lid, van de Wet inkomstenbelasting 2001
      wordt «artikel 8,10, tweede lid» vervangen door
      «artikel 8.10, tweede lid».

    Lid 1 and lid 2 already cite "artikel 8.10, tweede lid".  The
    amendment makes lid 3 cite the same lid.  The formula itself is not
    rewritten, and no rounding is added.

    The QEX of the Red file is resolved: lid 3 now denotes art. 8.10
    lid 2, and the threshold it sets is 108% x 12 x the minimum monthly
    wage.  NOT claimed: that this figure equals the printed € 29.736
    (it is € 29.735,424), or that the 2026 heffingskorting changes for
    a taxpayer whose threshold is the printed amount.  Art. 8.10 is not
    amended.  Lid 1 and lid 2 are not amended. *)

From Stdlib Require Import ZArith List String Bool PeanoNat Lia.
Import ListNotations.
From NLLaw Require Import Params2026 Kortingen AhkDrempelVerwijzing.
Local Open Scope Z_scope.

(** Lid 3, amended: the token is "8.10". *)
Definition ad_lid3_nieuw : AdCitaat := mkAdCitaat "8.10"%string 2%nat.

(** The threshold under the amended lid 3, times 100. *)
Definition ad_drempel_nieuw (wml gedrukt : Z) : Z :=
  ad_drempel_van ad_lid3_nieuw wml gedrukt.

(** ** The amended citation denotes art. 8.10 lid 2. *)

Theorem ad_nieuw_lid3_punt : ad_art ad_lid3_nieuw = "8.10"%string.
Proof. reflexivity. Qed.

Theorem ad_nieuw_lid3_duidt : ad_duidt_810 ad_lid3_nieuw = true.
Proof. reflexivity. Qed.

Theorem ad_nieuw_lid3_in : ad_in (ad_art ad_lid3_nieuw) ad_artikelen = true.
Proof. apply ad_810_in. Qed.

(** ** The QEX is resolved: the formula now sets the threshold. *)

Lemma ad_drempel_nieuw_schema : forall wml gedrukt,
  ad_drempel_nieuw wml gedrukt
  = ad_drempel_schema "8.10" ad_lid3_nieuw wml gedrukt.
Proof. intros. unfold ad_drempel_nieuw. apply ad_drempel_van_schema. Qed.

Theorem ad_nieuw_drempel_is_formule :
  ad_drempel_nieuw ad_wml_2026 ahk_thr = ad_bedrag_108 ad_wml_2026.
Proof.
  rewrite ad_drempel_nieuw_schema. apply ad_schema_stelt. reflexivity.
Qed.

Theorem ad_nieuw_drempel_waarde :
  ad_drempel_nieuw ad_wml_2026 ahk_thr = 297354240.
Proof. vm_compute. reflexivity. Qed.

(** The formula still is not the printed € 29.736.  The amendment
    changes the citation, not the figure. *)
Theorem ad_nieuw_niet_gedrukt :
  ad_drempel_nieuw ad_wml_2026 ahk_thr <> 100 * ahk_thr.
Proof. vm_compute. discriminate. Qed.

(** ** Lid 1 and lid 2 are the printed citations, unchanged. *)

Theorem ad_nieuw_lid1_gelijk : ad_lid1 = mkAdCitaat "8.10"%string 2%nat.
Proof. reflexivity. Qed.

Theorem ad_nieuw_lid2_gelijk : ad_lid2 = mkAdCitaat "8.10"%string 2%nat.
Proof. reflexivity. Qed.

Theorem ad_nieuw_zelfde_als_lid1 :
  ad_art ad_lid3_nieuw = ad_art ad_lid1 /\
  ad_lid ad_lid3_nieuw = ad_lid ad_lid1.
Proof. split; reflexivity. Qed.

(** ** Art. 8.10 is not amended: at the printed threshold the
    heffingskorting is still the full € 3.115. *)

Theorem ad_nieuw_ahk_vol : ahk ahk_thr = sc ahk_max.
Proof. apply ad_qex_ahk_vol. Qed.

(** For every wage, the amended lid 3 sets the threshold to the
    formula, not to the printed amount. *)
Theorem ad_nieuw_altijd_formule : forall wml gedrukt,
  ad_drempel_nieuw wml gedrukt = ad_bedrag_108 wml.
Proof.
  intros wml gedrukt. rewrite ad_drempel_nieuw_schema.
  apply ad_schema_stelt. reflexivity.
Qed.
