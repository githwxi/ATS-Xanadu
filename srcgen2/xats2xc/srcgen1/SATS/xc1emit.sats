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
(*
Sun Aug 16 10:23:50 AM EDT 2026
*)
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
#staload "./intrep1.sats"
#staload "./xats2xc.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#vwtpdef
envxcc1 = envx2cc_vtbx
//
(*
#absvwtp
  envxcc1_vtbx // p0tr
#vwtpdef
  envxcc1 = envxcc1_vtbx
*)
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
envxcc1_topq
(env0: !envxcc1): (bool)
fun
envxcc1_lamq
(env0: !envxcc1): (bool)
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
envxcc1_filr$get
(env0: !envxcc1): FILEref
fun
envxcc1_nind$get
(env0: !envxcc1): ( sint )
//
#symload
filr with envxcc1_filr$get
#symload
nind with envxcc1_nind$get
//
(* ****** ****** *)
//
fun
envxcc1_make_out
(  out: FILR   ): envxcc1
fun
envxcc1_free_nil
( env0: ~envxcc1 ): void//fun
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
envxcc1_incnind
( env0:
! envxcc1, ninc: sint): void
fun
envxcc1_decnind
( env0:
! envxcc1, ndec: sint): void
//
(* ****** ****** *)
//
fun
envxcc1_pshlam0
(env0: !envxcc1): void
fun
envxcc1_pshlet0
(env0: !envxcc1): void
//
fun
envxcc1_poplam0
(env0: !envxcc1): void
fun
envxcc1_poplet0
(env0: !envxcc1): void
//
(* ****** ****** *)
//
fun
envxcc1_xcifn$pop
(env0: !envxcc1): xcifnlst
//
fun
envxcc1_xcifn$add
(env0:
!envxcc1, xcfn: xcifn): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d2concc1
(
filr:FILR,dcon:d2con): void
fun
d2cstcc1
(
filr:FILR,dcst:d2cst): void
fun
d2varcc1
(
filr:FILR,dvar:d2var): void
fun
dicstcc1
(
filr:FILR,dimp:dimpl): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
xtrcdcc1
(
filr:FILR,tknd:token): void
//
fun
labelcc1
(
filr:FILR,lab0:label): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i0i00cc1
(filr:FILR,int0:sint): void
fun
i0b00cc1
(filr:FILR,btf0:bool): void
fun
i0c00cc1
(filr:FILR,chr0:char): void
fun
i0f00cc1
(filr:FILR,flt0:dflt): void
fun
i0s00cc1
(filr:FILR,str0:strn): void
//
(* ****** ****** *)
//
fun
i0intcc1
(filr:FILR,tint:token): void
fun
i0btfcc1
(filr:FILR,btf0:sym_t): void
fun
i0chrcc1
(filr:FILR,tchr:token): void
fun
i0fltcc1
(filr:FILR,tflt:token): void
fun
i0strcc1
(filr:FILR,tstr:token): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1envcc1
(filr:FILR,ienv:i1env): void
//
fun
i1tnmcc1
(filr:FILR,itnm:i1tnm): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i0pcncc1
(filr:FILR,ipat:i0pat): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
fjas1cc1
( filr
: FILR
, nind
: sint, fjas:fjarglst): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1valcc1
(filr:FILR,ival:i1val): void
fun
l1i1vcc1
(filr:FILR,liv0:l1i1v): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
fjas2cc1
(
filr: FILR,
nind: sint,
fjas:
fjarglst, i0ws:i0varlst): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
<x0:t0>
list_xc1emit_fnp
(
xs: list(x0),
e1: !envxcc1,
fopr: (x0, !envxcc1)->void): void
fun
<x0:t0>
optn_xc1emit_fnp
(
xs: optn(x0),
e1: !envxcc1,
fopr: (x0, !envxcc1)->void): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1parsed_xc1emit(
ipar: i1parsed, filr: FILR): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1let_xc1emit
(ilet: i1let, env0: !envxcc1): void
//
(* ****** ****** *)
//
fun
i1bnd_xc1emit
(ibnd: i1bnd, env0: !envxcc1): void
//
fun
i1cmp_xc1emit
(icmp: i1cmp, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1dcl_xc1e0mt
(dcl0: i1dcl, env0: !envxcc1): void
fun
i1dcl_xc1e1mt
(dcl0: i1dcl, env0: !envxcc1): void
//
fun
i1dcl_xc1emit
(dcl0: i1dcl, env0: !envxcc1): void
//
fun
i1dcl_timp$xc1emit(
  idcl: i1dcl
, iins: i1ins, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
xcifn_xc1emit(
  ifn0: xcifn, env0: !envxcc1): void
fun
t1imp_xc1emit(
  iins: i1ins, env0: !envxcc1): void
//  
fun
xcifnlst_beg$xc1emit(!envxcc1): void
fun
xcifnlst_end$xc1emit(!envxcc1): void
fun
xcifnlst_xc1emit(
  ifns: xcifnlst, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1letlst_xc1emit(
  i1vs: i1letlst, env0: !envxcc1): void
//
fun
i1cmplst_xc1emit(
  i1fs: i1cmplst, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
fjarglst_xc1emit(
  fjas: fjarglst, env0: !envxcc1): void
  //
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1dclenv_xc1emit(
  dcl0: i1dcl,
  i0ws: i0varlst, env0: !envxcc1): void
//
fun
i1dclenv_timp$xc1emit(
  idcl: i1dcl
, iins: i1ins
, i0ws: i0varlst, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1dclist_xc1e0mt(
  dcls: i1dclist, env0: !envxcc1): void
fun
i1dclist_xc1e1mt(
  dcls: i1dclist, env0: !envxcc1): void
//
fun
i1dclist_xc1emit(
  dcls: i1dclist, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1valdcl_xc1e0mt(
  ival: i1valdcl, env0: !envxcc1): void
fun
i1valdcl_xc1e1mt(
  ival: i1valdcl, env0: !envxcc1): void
fun
i1valdcl_xc1emit(
  ival: i1valdcl, env0: !envxcc1): void
//
(* ****** ****** *)
//
fun
i1vardcl_xc1e0mt(
  ivar: i1vardcl, env0: !envxcc1): void
fun
i1vardcl_xc1e1mt(
  ivar: i1vardcl, env0: !envxcc1): void
fun
i1vardcl_xc1emit(
  ivar: i1vardcl, env0: !envxcc1): void
//
(* ****** ****** *)
//
fun
i1fundcl_xc1emit(
  ifun: i1fundcl, env0: !envxcc1): void
fun
i1tfndcl_xc1emit(
  ifun: i1fundcl, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1valdclist_xc1e0mt(
  i1vs: i1valdclist, env0: !envxcc1): void
fun
i1valdclist_xc1e1mt(
  i1vs: i1valdclist, env0: !envxcc1): void
fun
i1valdclist_xc1emit(
  i1vs: i1valdclist, env0: !envxcc1): void
//
fun
i1vardclist_xc1e0mt(
  i1vs: i1vardclist, env0: !envxcc1): void
fun
i1vardclist_xc1e1mt(
  i1vs: i1vardclist, env0: !envxcc1): void
fun
i1vardclist_xc1emit(
  i1vs: i1vardclist, env0: !envxcc1): void
//
(* ****** ****** *)
//
fun
i1fundclist_xc1emit(
  i1fs: i1fundclist, env0: !envxcc1): void
fun
i1tfndclist_xc1emit(
  i1fs: i1fundclist, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1dclistopt_xc1e0mt(
  dopt: i1dclistopt, env0: !envxcc1): void
fun
i1dclistopt_xc1e1mt(
  dopt: i1dclistopt, env0: !envxcc1): void
fun
i1dclistopt_xc1emit(
  dopt: i1dclistopt, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1fundcl_i0ws$xc1emit
(ifun
:i1fundcl, i0ws: i0varlst, env0: !envxcc1): void
fun
i1tfndcl_i0ws$xc1emit
(ifun
:i1fundcl, i0ws: i0varlst, env0: !envxcc1): void
//
(* ****** ****** *)
//
fun
i1fundclist_i0ws$xc1emit
(i1fs
:i1fundclist, i0ws: i0varlst, env0: !envxcc1): void
//
fun
i1tfndclist_i0ws$xc1emit
(i1fs
:i1fundclist, i0ws: i0varlst, env0: !envxcc1): void
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen1_xats2xc_srcgen1_SATS_xc1emit.sats] *)
(***********************************************************************)
(***********************************************************************)
