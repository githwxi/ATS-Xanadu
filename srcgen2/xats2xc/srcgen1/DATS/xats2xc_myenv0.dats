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
//
(*
Author: Hongwei Xi
//
Fri Sep 25 11:43:17 AM EDT 2026
//
Authoremail: gmhwxiATgmailDOTcom
*)
//
(* ****** ****** *)
(*
#define
XATSOPT "./../../.."
*)
(* ****** ****** *)
#include
"./../../..\
/HATS/xatsopt_sats.hats"
#include
"./../../..\
/HATS/xatsopt_dpre.hats"
(* ****** ****** *)
#include
"./../HATS/mytmplib00.hats"
(* ****** ****** *)
(* ****** ****** *)
//
#staload "./../SATS/intrep0.sats"
#staload "./../SATS/intrep1.sats"
#staload "./../SATS/xats2xc.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datavwtp
envx2cc =
ENVX2CC of
( FILR(*output*)
, sint(*indent*)
, list_vt(xcifn))
//
#absimpl envx2cc_vtbx = envx2cc
//
(* ****** ****** *)
in//local
(* ****** ****** *)
//
#implfun
envx2cc_filr$get
  ( env0 ) =
let
val+
ENVX2CC
(filr
,nind, ifns) = env0 in filr end
//
#implfun
envx2cc_nind$get
  ( env0 ) =
let
val+
ENVX2CC
(filr
,nind, ifns) = env0 in nind end
//
(* ****** ****** *)
//
#implfun
envx2cc_make_out
  (out: FILR) =
(
  ENVX2CC(out, 0, list_vt_nil()))
//
(* ****** ****** *)
//
#implfun
envx2cc_free_nil
  (  env0  ) =
(
case+ env0 of
| ~
ENVX2CC
(filr
,nind, ifns) =>
(case- ifns of ~list_vt_nil() => ())
)(*case+*)//endof(envx2cc_free_nil(env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
envx2cc_incnind
(  env0, ninc  ) = let
//
val+
@ENVX2CC
(filr, !nind, ifns) = env0
//
in//let
//
(
  nind :=
  (nind + ninc); $fold(env0))
//
end(*let*)//end-of-(envx2cc_incnind(env0))
//
(* ****** ****** *)
//
#implfun
envx2cc_decnind
(  env0, ndec  ) = let
//
val+
@ENVX2CC
(filr, !nind, ifns) = env0
//
in//let
//
(
  nind :=
  (nind - ndec); $fold(env0))
//
end(*let*)//end-of-(envx2cc_decnind(env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
envx2cc_pshlam0
(     env0     ) = let
//
val+
@ENVX2CC
(filr, !nind, ifns) = env0
//
val () =
(
case-
ifns of list_vt_nil() => ())
//
in//let
//
(
  nind := nind + 2; $fold(env0))
//
end(*let*)//end-of-(envx2cc_pshlam0(env0))
//
(* ****** ****** *)
//
#implfun
envx2cc_poplam0
(     env0     ) = let
//
val+
@ENVX2CC
(filr, !nind, ifns) = env0
//
val () =
(
case-
ifns of list_vt_nil() => ())
//
in//let
//
(
  nind := nind - 2; $fold(env0))
//
end(*let*)//end-of-(envx2cc_poplam0(env0))
//
(* ****** ****** *)
//
#implfun
envx2cc_pshlet0
(     env0     ) = let
//
val+
@ENVX2CC
(filr, !nind, ifns) = env0
//
in//let
//
(
  nind := nind + 2; $fold(env0))
//
end(*let*)//end-of-(envx2cc_pshlet0(env0))
//
(* ****** ****** *)
//
#implfun
envx2cc_poplet0
(     env0     ) = let
//
val+
@ENVX2CC
(filr, !nind, ifns) = env0
//
in//let
//
(
  nind := nind - 2; $fold(env0))
//
end(*let*)//end-of-(envx2cc_poplet0(env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
envx2cc_xcifn$add
(  env0, ifn0  ) = let
//
val+
@ENVX2CC
(filr, nind, !ifns) = env0
//
in//let
//
(
ifns :=
list_vt_cons(ifn0, ifns); $fold(env0))
//
end(*let*)//endof(envx2cc_xcifn$add(env0))
//
(* ****** ****** *)
//
#implfun
envx2cc_xcifn$pop
(     env0     ) = let
//
val+
@ENVX2CC
(filr, nind, !ifns) = env0
//
val res0 = list_vt_reverse0(ifns)
//
in//let
//
(
list_vt2t(res0)) where
{
val () =
(
ifns := list_vt_nil(*0*); $fold(env0))
}
//
end(*let*)//endof(envx2cc_xcifn$pop(env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
end(*local*)//end-of-[local(envx2cc_vtbx)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
xcifn_fprint
(xcfn, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
in//let
//
case+ xcfn of
|XCIFNtimp(iins) =>
(
prints("XCIFNtimp(", iins, ")"))
|XCIFNdclenv(idcl) =>
(
prints("XCIFNdclenv(", idcl, ")"))
|XCIFNfundclst(idcl) =>
(
prints("XCIFNfundclst(", idcl, ")"))
|XCIFNimplmnt0(idcl) =>
(
prints("XCIFNimplmnt0(", idcl, ")"))
//
end(*let*)//end-of-[xcifn_fprint(xcfn,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen2_xats2xc_srcgen1_DATS_xats2xc_myenv0.dats] *)
(***********************************************************************)
(***********************************************************************)
