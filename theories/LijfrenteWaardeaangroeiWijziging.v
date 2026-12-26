(** * Cycle 21 (2026-12-26), GREEN: proposed art. 3.127 lid 6 Wet IB 2001,
      the delegation names the vermindering that lid 4 determines.

    Proposed wetswijziging (linted against the official BWB XML, see the
    cycle write-up):

      In artikel 3.127, zesde lid, van de Wet inkomstenbelasting 2001
      wordt "waardeaangroei van pensioenaanspraken" vervangen door
      "vermindering in verband met de opbouw van pensioenaanspraken".

    Lid 6 then reads: "Bij algemene maatregel van bestuur worden regels
    gesteld met betrekking tot de bepaling van de in het vierde lid,
    bedoelde vermindering in verband met de opbouw van pensioenaanspraken
    en de verstrekking van informatie daaromtrent."

    Lid 4 opens with "wordt de vermindering in verband met de opbouw van
    pensioenaanspraken gesteld op", so the quantity lid 6 calls "in het
    vierde lid, bedoelde" is named by lid 4.  Lid 4 itself is not
    amended, so the vermindering stays the same for every taxpayer.

    The stray comma in "het vierde lid, bedoelde" is left as it is. *)

From Stdlib Require Import ZArith List String Bool.
From NLLaw Require Import LijfrenteWaardeaangroei.
Import ListNotations.
Open Scope string_scope.

(** The quantity that the proposed lid 6 calls "in het vierde lid,
    bedoeld". *)
Definition lw_lid6_object_nieuw : string :=
  "vermindering in verband met de opbouw van pensioenaanspraken".

(** The proposed object is the vermindering, which lid 4 names in its
    own words; the older word "aangroei" is not needed for it.  The test
    is the shared [lw_noemt] of the Red file. *)
Definition lw_object_nieuw_in (lid4 : list string) : bool :=
  lw_noemt lid4 lw_lid6_object_nieuw.

(** ** The QEX is resolved: the proposed lid 6 has its object in lid 4. *)

Theorem lw_nieuw_lid6_object_in_lid4 : lw_object_nieuw_in lw_lid4 = true.
Proof. reflexivity. Qed.

(** The current lid 6 does not. *)
Theorem lw_huidig_lid6_object_niet_in_lid4 : lw_object_in lw_lid4 = false.
Proof. apply lw_qex_lid6_zonder_object. Qed.

(** ** Lid 4 is not amended: Sanne's vermindering is unchanged. *)

Theorem lw_nieuw_sanne_vermindering :
  lw_vermindering lw_sanne_premies lw_sanne_netto = 400000%Z.
Proof. apply lw_qex_sanne_vermindering. Qed.

Theorem lw_nieuw_vermindering_ongewijzigd : forall premies netto,
  lw_vermindering premies netto = (premies + netto)%Z.
Proof. intros. reflexivity. Qed.

(** ** The transitional cases of art. 10a.25 keep the old lid 6, which
    already had its object in the old lid 4.  The amendment does not
    touch that text. *)
Theorem lw_overgang_lid6_object_in_lid4_2023 :
  lw_object_in lw_lid4_2023 = true.
Proof. apply lw_lid6_object_in_lid4_2023. Qed.
