(***********************************************************************)
(*                                                                     *)
(*                         Applied Type System                         *)
(*                                                                     *)
(***********************************************************************)

(*
** ATS/Xanadu - Unleashing the Potential of Types!
** Copyright (C) 2026 Hongwei Xi, ATS Trustful Software, Inc.
** All rights reserved
**
** ATS is free software;  you can  redistribute it and/or modify it under
** the terms of  the GNU GENERAL PUBLIC LICENSE (GPL) as published by the
** Free Software Foundation; either version 3, or (at  your  option)  any
** later version.
** 
** ATS is distributed in the hope that it will be useful, but WITHOUT ANY
** WARRANTY; without  even  the  implied  warranty  of MERCHANTABILITY or
** FITNESS FOR A PARTICULAR PURPOSE.  See the  GNU General Public License
** for more details.
** 
** You  should  have  received  a  copy of the GNU General Public License
** along  with  ATS;  see the  file COPYING.  If not, please write to the
** Free Software Foundation,  51 Franklin Street, Fifth Floor, Boston, MA
** 02110-1301, USA.
*)

(* ****** ****** *)
(* ****** ****** *)
//
(*
Author: Hongwei Xi
//
Sat Mar  7 09:25:22 AM EST 2026
//
Authoremail: gmhwxiATgmailDOTcom
*)
//
(* ****** ****** *)
(* ****** ****** *)
#include
"./../../..\
/HATS/xatsopt_sats.hats"
(* ****** ****** *)
(* ****** ****** *)
//
#staload "./intrep0.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i0parsed_of_trxd3i0
( dpar : d3parsed ): i0parsed
//
(* ****** ****** *)
(* ****** ****** *)
#absvtbx envstk_vtbx // ptr
#vwtpdef envstk = envstk_vtbx
(* ****** ****** *)
#absvtbx trxstk_vtbx // ptr
#vwtpdef trxstk = trxstk_vtbx
(* ****** ****** *)
#absvtbx envd3i0_vtbx // p0tr
#vwtpdef envd3i0 = envd3i0_vtbx
(* ****** ****** *)
(* ****** ****** *)
//
fun
trxstk_getlvl0
  ( stk0: !trxstk ): sint
//
fun
trxstk_getbvk0
  ( stk0: !trxstk ): sint
//
fun
trxstk_getical
  ( stk0: !trxstk ): i0cal
//
(* ****** ****** *)
//
fun
trxstk_free_nil
  ( env0: !trxstk ): void
//
(* ****** ****** *)
//
fun
trxstk_fprint1
( stk0:
! trxstk, out0: FILR): void
//
(* ****** ****** *)
//
fun
trxstk_pshlam0
( stk0: &trxstk >> _ ): void
fun
trxstk_pshlet0
( stk0: &trxstk >> _ ): void
//
fun
trxstk_poplam0
( stk0: &trxstk >> _ ): void
fun
trxstk_poplet0
( stk0: &trxstk >> _ ): void
//
(* ****** ****** *)
//
fun
trxstk_lamenv$get
( stk0: !trxstk ): i0varlst
fun
trxstk_letenv$get
( stk0: !trxstk ): i0varlst
//
(* ****** ****** *)
//
fun
trxstk_ical$insert
( stk0:
& trxstk >> _, ical: i0cal ): void
//
fun
trxstk_denv$insert
( stk0:
& trxstk >> _, ivar: i0var ): void
//
fun
trxstk_i0vs$insert
( stk0:
& trxstk >> _, i0vs: i0varlst): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
envd3i0_make_nil
  ( (*void*) ): envd3i0
fun
envd3i0_free_nil
  ( env0: !envd3i0 ): void
//
(* ****** ****** *)
//
fun
envd3i0_getlvl0
  ( env0: !envd3i0 ): sint
//
fun
envd3i0_getbvk0
  ( env0: !envd3i0 ): sint
//
fun
envd3i0_getical
  ( env0: !envd3i0 ): i0cal
//
(* ****** ****** *)
//
fun
envd3i0_pshlam0
  ( env0: !envd3i0 ): (void)
fun
envd3i0_poplam0
  ( env0: !envd3i0 ): (void)
//
fun
envd3i0_pshlet0
  ( env0: !envd3i0 ): (void)
fun
envd3i0_poplet0
  ( env0: !envd3i0 ): (void)
//
(* ****** ****** *)
//
fun
envd3i0_lamenv$get
  ( env0: !envd3i0 ): i0varlst
fun
envd3i0_letenv$get
  ( env0: !envd3i0 ): i0varlst
//
(* ****** ****** *)
//
fun
envd3i0_timp$pop
  ( env0: !envd3i0 ): (void)
fun
envd3i0_timp$psh
( env0:
! envd3i0, t3mp: d3exp): void
//
fun
envd3i0_tmpsnilq
  ( env0: !envd3i0 ): (bool)
fun
envd3i0_tmps$get
  ( env0: !envd3i0 ): d3explst
//
(* ****** ****** *)
//
fun
envd3i0_ical$insert
( env0:
! envd3i0, ical: i0cal): void
//
fun
envd3i0_i0vs$insert
( env0:
! envd3i0, i0vs: i0varlst): void
//
(* ****** ****** *)
//
fun
envd3i0_dvar$search
( env0:
! envd3i0, dvar: d2var): i0var
//
(* ****** ****** *)
//
fun
envd3i0_denv$insert
( env0:
! envd3i0, ivar: i0var): (void)
//
(* ****** ****** *)
//
fun
envd3i0_dvar$insert
( env0:
! envd3i0
, dvar: d2var, ivar: i0var): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
<x0:t0>
<y0:t0>
list_trxd3i0_fnp
(
xs: list(x0),
e1: !envd3i0,
fopr: (x0, !envd3i0)->y0): list(y0)
fun
<x0:t0>
<y0:t0>
optn_trxd3i0_fnp
(
xs: optn(x0),
e1: !envd3i0,
fopr: (x0, !envd3i0)->y0): optn(y0)
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
s2typ_fpprnt
(styp: s2typ, out0: FILR): void
#symload fpprnt with s2typ_fpprnt
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
s2exp_trxd3i0
(sexp: s2exp, env0: !envd3i0): i0typ
fun
l2s2e_trxd3i0
(ls2e: l2s2e, env0: !envd3i0): l0i0t
//
fun
s2typ_trxd3i0
(styp: s2typ, env0: !envd3i0): i0typ
fun
l2t2p_trxd3i0
(lt2p: l2t2p, env0: !envd3i0): l0i0t
//
(* ****** ****** *)
//
fun
t2jag_trxd3i0
(tjag: t2jag, env0: !envd3i0): i0jag
//
(* ****** ****** *)
//
fun
d2arg_trxd3i0
(darg: d2arg, env0: !envd3i0): diarg
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d2var_trxd3i0
(dvar: d2var, env0: !envd3i0): i0var
fun
d2fix_trxd3i0
(dvar: d2var, env0: !envd3i0): i0var
//
(* ****** ****** *)
//
fun
d3pat_trxd3i0
(d3p0: d3pat, env0: !envd3i0): i0pat
fun
l3d3p_trxd3i0
(ld3p: l3d3p, env0: !envd3i0): l0i0p
//
(* ****** ****** *)
//
fun
d3exp_trxd3i0
(d3e0: d3exp, env0: !envd3i0): i0exp
//
(*
HX-2026-04-04:
For marking up tail-calls
Sat Apr  4 11:00:40 AM EDT 2026
*)
fun
d3rex_trxd3i0
(d3e0: d3exp, env0: !envd3i0): i0exp
//
fun
l3d3e_trxd3i0
(ld3e: l3d3e, env0: !envd3i0): l0i0e
//
(* ****** ****** *)
//
fun
f3arg_trxd3i0
(farg: f3arg, env0: !envd3i0): fiarg
//
(* ****** ****** *)
//
fun
d3gua_trxd3i0
(dgua: d3gua, env0: !envd3i0): i0gua
fun
d3gpt_trxd3i0
(dgpt: d3gpt, env0: !envd3i0): i0gpt
fun
d3cls_trxd3i0
(dcls: d3cls, env0: !envd3i0): i0cls
//
fun
d3rcl_trxd3i0
(dcls: d3cls, env0: !envd3i0): i0cls
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
timpl_trxd3i0
(timp: timpl, env0: !envd3i0): t0imp
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d3ecl_trxd3i0
(d3cl: d3ecl, env0: !envd3i0): i0dcl
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
s2typlst_trxd3i0
(t2ps: s2typlst, env0: !envd3i0): i0typlst
//
fun
l2t2plst_trxd3i0
(ltps: l2t2plst, env0: !envd3i0): l0i0tlst
//
(* ****** ****** *)
//
fun
t2jaglst_trxd3i0
(tjgs: t2jaglst, env0: !envd3i0): i0jaglst
//
(* ****** ****** *)
//
fun
d2arglst_trxd3i0
(dags: d2arglst, env0: !envd3i0): diarglst
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d3patlst_trxd3i0
(d3ps: d3patlst, env0: !envd3i0): i0patlst
fun
l3d3plst_trxd3i0
(ldps: l3d3plst, env0: !envd3i0): l0i0plst
//
(* ****** ****** *)
//
fun
d3explst_trxd3i0
(d3es: d3explst, env0: !envd3i0): i0explst
//
fun
d3expopt_trxd3i0
(dopt: d3expopt, env0: !envd3i0): i0expopt
(*
fun
d3rexopt_trxd3i0
(dopt: d3expopt, env0: !envd3i0): i0expopt
*)
//
fun
l3d3elst_trxd3i0
(ldes: l3d3elst, env0: !envd3i0): l0i0elst
//
(* ****** ****** *)
//
fun
f3arglst_trxd3i0
(f3as: f3arglst, env0: !envd3i0): fiarglst
//
(* ****** ****** *)
//
fun
d3gualst_trxd3i0
(d3gs: d3gualst, env0: !envd3i0): i0gualst
fun
d3clslst_trxd3i0
(dcls: d3clslst, env0: !envd3i0): i0clslst
//
fun
d3rclist_trxd3i0
(dcls: d3clslst, env0: !envd3i0): i0clslst
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d3eclist_trxd3i0
(dcls: d3eclist, env0: !envd3i0): i0dclist
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
teqd3exp_trxd3i0
(tdxp: teqd3exp, env0: !envd3i0): teqi0exp
fun
teqd3rex_trxd3i0
(tdxp: teqd3exp, env0: !envd3i0): teqi0exp
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d2cstdcl_trxd3i0
(dcst: d2cstdcl, env0: !envd3i0): dicstdcl
//
(* ****** ****** *)
//
fun
d3valdcl_trxd3i0
(dval: d3valdcl, env0: !envd3i0): i0valdcl
fun
d3vardcl_trxd3i0
(dvar: d3vardcl, env0: !envd3i0): i0vardcl
//
fun
d3fundcl_trxd3i0
(dfun: d3fundcl, env0: !envd3i0): i0fundcl
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d2cstdclist_trxd3i0
(d2cs: d2cstdclist, env0: !envd3i0): dicstdclist
//
fun
d3valdclist_trxd3i0
(d3vs: d3valdclist, env0: !envd3i0): i0valdclist
fun
d3vardclist_trxd3i0
(d3vs: d3vardclist, env0: !envd3i0): i0vardclist
//
fun
d3fundclist_trxd3i0
(d3fs: d3fundclist, env0: !envd3i0): i0fundclist
//
(* ****** ****** *)
//
fun
d3eclistopt_trxd3i0
(dcls: d3eclistopt, env0: !envd3i0): i0dclistopt
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen2_xats2xc_srcgen1_SATS_trxd3i0.sats] *)
(***********************************************************************)
(***********************************************************************)
