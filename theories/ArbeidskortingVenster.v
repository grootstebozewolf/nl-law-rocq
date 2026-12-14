(** * Cycle 4 (2026-12-09), RED: art. 8.11 lid 2 onderdelen a and b with
      art. 10.7 lid 2 and the rounding lid of art. 10.7, Wet IB 2001: the
      arbeidskorting maximum of onderdeel a is never reached where
      onderdeel b starts, and in the gap one more cent of income gives less
      tax.

    Statute (official consolidated XML in sources/, BWBR0011353, version
    2026-01-01_1), art. 8.11 lid 2, eerste volzin:
      "a. 8,324% van het arbeidsinkomen met een maximum van € 996,
       vermeerderd met:
       b. 31,009% van het arbeidsinkomen voor zover dat meer bedraagt dan
       € 11.965, waarbij de som van de bedragen berekend op de voet van de
       onderdelen a en b niet meer bedraagt dan € 5.300, [...]"
    Art. 10.7 lid 2: "Het percentage in artikel 8.11, tweede lid, eerste
      volzin, onderdeel a, wordt berekend door het in dat onderdeel genoemde
      bedrag na toepassing van artikel 10.1 te delen door het volgens het
      vierde lid berekende bedrag."  (the amount of onderdeel a, € 996,
      divided by the amount of art. 10.7 lid 4, which becomes the € 11.965
      of onderdeel b.)
    Art. 10.7 lid 8: "De volgens het tweede, derde en vijfde lid berekende
      percentages worden rekenkundig afgerond op drie decimalen."

    The defect.  By lid 2 the percentage is meant to be the one at which
    onderdeel a reaches its maximum exactly where onderdeel b starts:
    996 / 11.965 = 8,32428...%.  Lid 8 rounds it arithmetically to 8,324%,
    which is BELOW the quotient.  So 8,324% x 11.965 = 995,9666 < 996: at
    the start of onderdeel b the maximum of onderdeel a is not yet reached,
    and for the next 40 cent of income (until 11.965,40) both a (8,324%) and
    b (31,009%) run: the arbeidskorting rises 39,333% of the extra income,
    more than the 35,75% combined rate (8,10% + premies) of box 1, so the
    net amount payable FALLS.

    Faithful encoding: [Kortingen.ak] is the clause-by-clause transcription
    of art. 8.11 lid 2 (existing, unchanged); [Combined.net] is the
    existing model person (wages only; AHK and arbeidskorting).  The
    arithmetic rounding of lid 8 is modelled by [afgerond_rekenkundig] on
    the percentage in units of 1/1000 percent.  Not modelled: the second
    sentence of art. 8.11 lid 2 (floor = loonbelasting arbeidskorting, only
    relevant with art. 22a Wet LB 1964), and whether the final assessment is
    rounded to whole euros (which would hide the gap for whole-euro
    incomes; NOT checked). *)

From Stdlib Require Import ZArith Lia List.
From NLLaw Require Import Params2026 Box1 Kortingen Combined.
Import ListNotations.
Open Scope Z_scope.

(** "Rekenkundig afgerond": to the nearest integer, a half going up.  [n]
    and [d] are naturals with [0 < d]. *)
Definition afgerond_rekenkundig (n d : Z) : Z := (2 * n + d) / (2 * d).

(** ** Art. 10.7 lid 2 and lid 8 give the figure printed in art. 8.11:
    [ak_a] (8,324% = 8324 per 100 000) is the rounded quotient of the
    maximum of onderdeel a and the threshold of onderdeel b. *)
Theorem ak_a_is_10_7_lid_2_afgerond :
  ak_a = afgerond_rekenkundig (ak_a_max * S) ak_b_thr.
Proof. vm_compute. reflexivity. Qed.

(** ... and that rounding went DOWN: the quotient is 8324,279 per 100 000. *)
Theorem ak_a_onder_quotient : ak_a * ak_b_thr < ak_a_max * S.
Proof. vm_compute. reflexivity. Qed.

(** So at the threshold of onderdeel b the maximum of onderdeel a is not yet
    reached, and only from € 11.965,41 on. *)
Theorem ak_a_nog_niet_maximaal_bij_drempel :
  forall w, ak_b_thr <= w <= ak_b_thr + 40 -> ak_part_a w < sc ak_a_max.
Proof. intros; unfold_kort; lia. Qed.

Theorem ak_a_maximaal_vanaf_41_cent :
  forall w, ak_b_thr + 41 <= w -> ak_part_a w = sc ak_a_max.
Proof. intros; unfold_kort; lia. Qed.

(** ** QEX.  Esther earns (arbeidsinkomen = only income) € 11.965,20 a
    year, Fenna € 11.965,21.  Fenna owes less box-1 tax and premie, after
    both credits (art. 8.8 cap not binding there). *)
Definition inkomen_esther : Z := euro 11965 + 20.
Definition inkomen_fenna  : Z := euro 11965 + 21.

Theorem qex_fenna_betaalt_minder : net inkomen_fenna < net inkomen_esther.
Proof. vm_compute. reflexivity. Qed.

Example qex_verschil :
  net inkomen_esther - net inkomen_fenna = 3583.  (* 0,03583 cent *)
Proof. vm_compute. reflexivity. Qed.

(** The credit grows faster than the levy on the whole gap: each extra cent
    gives 0,39333 cent of arbeidskorting and 0,3575 cent of levy. *)
Theorem ak_stijgt_sneller_dan_heffing_in_venster :
  forall d, 0 <= d <= 40 ->
  ak (ak_b_thr + d) = ak (ak_b_thr) + (ak_a + ak_b) * d /\
  levy (ak_b_thr + d) = levy ak_b_thr + r_comb * d.
Proof.
  intros d Hd. split.
  - rewrite (ak_band_ab (ak_b_thr + d)) by (unfold ak_b_thr, euro in *; lia).
    rewrite (ak_band_ab ak_b_thr) by (unfold ak_b_thr, euro in *; lia).
    unfold ak_a, ak_b, ak_b_thr, euro in *; lia.
  - rewrite (levy_r1 (ak_b_thr + d)) by (unfold ak_b_thr, b1, euro in *; lia).
    rewrite (levy_r1 ak_b_thr) by (unfold ak_b_thr, b1, euro in *; lia).
    unfold r_comb, r_ib1, r_prem, r_aow, r_anw, r_wlz; lia.
Qed.

(** Closed form of the net amount in the gap (the cap of art. 8.8 does not
    bind there: levy 35,75% x 11.965 = 4.277 against credits of 3.115 +
    995,97). *)
Lemma net_in_venster : forall y, ak_b_thr <= y <= ak_b_thr + 40 ->
  net y = r_comb * y - (sc ahk_max + ak_a * y + ak_b * (y - ak_b_thr)).
Proof.
  intros y Hy.
  assert (E1 : levy y = r_comb * y)
    by (apply levy_r1; unfold ak_b_thr, b1, euro in *; lia).
  assert (E2 : ahk y = sc ahk_max)
    by (apply ahk_full; unfold ak_b_thr, ahk_thr, euro in *; lia).
  assert (E3 : ak y = ak_a * y + ak_b * (y - ak_b_thr))
    by (apply ak_band_ab; unfold ak_b_thr, euro in *; lia).
  assert (Hs : kort y <= levy y).
  { unfold kort. rewrite E1, E2, E3.
    unfold r_comb, r_ib1, r_prem, r_aow, r_anw, r_wlz, ak_a, ak_b, ak_b_thr,
      ahk_max, sc, S, euro in *; lia. }
  rewrite (net_slack y Hs). unfold kort. rewrite E1, E2, E3. lia.
Qed.

(** The whole gap: for every extra amount of 1 to 40 cent the net amount
    is LOWER than at € 11.965,00, by 0,03583 cent per cent. *)
Theorem huidig_net_daling_in_venster :
  forall d, 0 < d <= 40 ->
  net (ak_b_thr + d) = net ak_b_thr - 3583 * d.
Proof.
  intros d Hd.
  rewrite (net_in_venster (ak_b_thr + d)) by (unfold ak_b_thr, euro in *; lia).
  rewrite (net_in_venster ak_b_thr) by (unfold ak_b_thr, euro in *; lia).
  unfold r_comb, r_ib1, r_prem, r_aow, r_anw, r_wlz, ak_a, ak_b; lia.
Qed.

(** The net amount is therefore not monotone in the gap. *)
Theorem net_niet_monotoon_in_venster :
  exists y1 y2, y1 < y2 /\ y2 <= euro 11965 + 40 /\ net y2 < net y1.
Proof.
  exists inkomen_esther, inkomen_fenna.
  refine (conj _ (conj _ qex_fenna_betaalt_minder)).
  - unfold inkomen_esther, inkomen_fenna; lia.
  - unfold inkomen_fenna, euro; lia.
Qed.

(** ** Not only 2026.  The printed figures of the first version of each year
    (sources/IB2001_art8.11_10.7_arbeidskorting_2003-2026.txt): percentage
    of onderdeel a (per 100 000), its maximum and the threshold of
    onderdeel b (whole euros).  The gap exists iff [p * threshold < max *
    100 000].  The figures are reading; the verdict per year is computed. *)
Definition heeft_venster (p mx thr : Z) : bool := p * thr <? mx * S.

Definition jaren_8_11 : list (Z * (Z * Z * Z)) :=
  [ (2014, (1807, 161, 8913)); (2015, (1810, 163, 9010));
    (2016, (1793, 164, 9147)); (2017, (1772, 165, 9309));
    (2018, (1764, 167, 9468)); (2019, (1754, 170, 9694));
    (2020, (2812, 279, 9921)); (2021, (4581, 463, 10108));
    (2022, (4541, 470, 10350)); (2023, (8231, 884, 10740));
    (2024, (8425, 968, 11490)); (2025, (8053, 980, 12169));
    (2026, (8324, 996, 11965)) ].

Definition jaren_met_venster : list Z :=
  map fst (filter (fun '(_, (p, (mx, thr))) => heeft_venster p mx thr)
                  (map (fun '(j, (p, mx, thr)) => (j, (p, (mx, thr)))) jaren_8_11)).

Theorem venster_in_vijf_van_dertien_jaren :
  jaren_met_venster = [2017; 2020; 2022; 2025; 2026].
Proof. vm_compute. reflexivity. Qed.
