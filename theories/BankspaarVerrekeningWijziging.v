(** * Cycle 19 (2026-12-24), GREEN: proposed art. 10bis.1 lid 4 Wet IB 2001.

    Proposed wording (lid 4, second sentence): the words "als bedoeld in
    artikel 10bis.2, zesde lid" are deleted, so the sentence reads "De eerste
    zin vindt alleen toepassing voor zover in samenhang met de opnieuw
    aangegane schuld weer een spaarrekening eigen woning wordt geopend."

    Lid 4 then depends only on the facts (a replacement spaarrekening eigen
    woning opened in samenhang with the new debt), not on lid 6 applying.
    Lid 6 is unchanged; its "schuld ... als bedoeld in artikel 10bis.1,
    vierde lid" now refers to a lid 4 that is decided by the facts. *)

From Stdlib Require Import Bool.
From NLLaw Require Import BankspaarVerrekening.

(** Amended lid 4: facts only. *)
Definition bs_lid4_nieuw (h : Herstel) (_ : BsUitkomst) : bool := bs_feiten h.

(** Lid 6 unchanged: facts and a debt "als bedoeld in" lid 4. *)
Definition bs_lid6_nieuw (h : Herstel) (u : BsUitkomst) : bool := bs_lid6_met h u.

Definition bs_consistent_nieuw (h : Herstel) (u : BsUitkomst) : Prop :=
  bs_consistent_met false h u.

(** The outcome the amended text gives. *)
Definition bs_nieuw (h : Herstel) : BsUitkomst := mkBsUitkomst (bs_feiten h) (bs_feiten h).

(** The QEX is resolved: for Noor both provisions apply. *)
Theorem bs_nieuw_qex :
  bs_nieuw bs_noor = mkBsUitkomst true true
  /\ bs_consistent_nieuw bs_noor (mkBsUitkomst true true)
  /\ ~ bs_consistent_nieuw bs_noor (mkBsUitkomst false false).
Proof.
  split; [reflexivity|]. split; [split; reflexivity|].
  intros [H _]. discriminate H.
Qed.

(** The amended text gives exactly one outcome in every case. *)
Theorem bs_nieuw_eenduidig : forall h u,
  bs_consistent_nieuw h u -> u = bs_nieuw h.
Proof.
  intros h [a b] [Ha Hb]. unfold bs_consistent_met, bs_lid4_met, bs_lid6_met in Ha, Hb. simpl in Ha, Hb.
  rewrite andb_true_r in Ha. rewrite Ha in Hb. rewrite andb_diag in Hb. rewrite Ha, Hb. reflexivity.
Qed.

(** That outcome is consistent. *)
Theorem bs_nieuw_consistent : forall h, bs_consistent_nieuw h (bs_nieuw h).
Proof.
  intros h. unfold bs_consistent_nieuw, bs_consistent_met, bs_lid4_met, bs_lid6_met; simpl.
  split; [symmetry; apply andb_true_r | symmetry; apply andb_diag].
Qed.

(** Where the current text already decides (a factual condition fails),
    the amended text gives the same outcome. *)
Theorem bs_nieuw_gelijk_geen_feiten : forall h u,
  bs_feiten h = false -> bs_consistent_huidig h u -> u = bs_nieuw h.
Proof.
  intros h u Hf Hu. rewrite (bs_geen_feiten_eenduidig h u Hf Hu).
  unfold bs_nieuw. rewrite Hf. reflexivity.
Qed.

(** The amended text gives, everywhere, what the descriptive reading of
    the current text gives. *)
Theorem bs_nieuw_gelijk_beschrijvend : forall h, bs_nieuw h = bs_beschrijvend h.
Proof. reflexivity. Qed.

(** And it is always one of the outcomes consistent with the current text. *)
Theorem bs_nieuw_consistent_huidig : forall h, bs_consistent_huidig h (bs_nieuw h).
Proof.
  intros h. split; unfold bs_lid4_huidig, bs_lid6_huidig; simpl; symmetry; apply andb_diag.
Qed.

(** Without a replacement account nothing applies, as before. *)
Theorem bs_nieuw_qex_zonder_rekening :
  bs_nieuw noor_zonder_rekening = mkBsUitkomst false false.
Proof. reflexivity. Qed.
