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
(*
Tue Nov 10 01:01:20 AM EST 2026
*)
Authoremail: gmhwxiATgmailDOTcom
*)
//
(* ****** ****** *)
(* ****** ****** *)
//
#include
"./../../..\
/HATS/xatsopt_sats.hats"
#include
"./../../..\
/HATS/xatsopt_dpre.hats"
//
(* ****** ****** *)
#include
"./../HATS/mytmplib00.hats"
(* ****** ****** *)
(* ****** ****** *)
//
#staload // LAB =
"./../../../SATS/xlabel0.sats"
#staload // SYM =
"./../../../SATS/xsymbol.sats"
//
#staload // LOC =
"./../../../SATS/locinfo.sats"
//
#staload // LEX =
"./../../../SATS/lexing0.sats"
//
(* ****** ****** *)
//
#staload // D2E =
"./../../../SATS/dynexp2.sats"
//
(* ****** ****** *)
//
#staload // GLO =
"./../../../SATS/xglobal.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#staload "./../SATS/intrep0.sats"
#staload "./../SATS/intrep1.sats"
#staload "./../SATS/xats2xc.sats"
//
#staload "./../SATS/xc0emit.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#symload
sint_fprint
with gint_fprint$sint
//
fun
sintfpr
(filr:FILR
,sint:sint):void =
(
sint_fprint(sint, filr))
//
(* ****** ****** *)
//
fun
strnfpr
(filr:FILR
,strn:strn):void =
(
strn_fprint(strn, filr))
//
(* ****** ****** *)
//
fun
endlnfpr
(filr: FILR): void =
(
strn_fprint("\n", filr))//endfun
fun
smclnfpr
(filr: FILR): void =
(
strn_fprint(";\n", filr))//endfun
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
fias1cc0
(filr
,nind, fias) =
let
//
#impltmp
g_print$out<>() = filr
//
fnx
loop1
(i0: sint
,fias: fiarglst): void =
(
case+ fias of
|
list_nil
((*void*)) => ((*0*))
|
list_cons
(fia1, fias) =>
(
  loop2(i0, fia1, fias))
)
//
and
loop2
(i0: sint
,fia1: fiarg
,fias: fiarglst): void =
(
case+
fia1.node() of
|FIARGdapp
(npf1, i0ps) =>
(
loop3
(i0, npf1, i0ps, fias)))
//
and
loop3
(i0: sint
,npf1: sint
,i0ps: i0patlst
,fias: fiarglst): void =
(
case+ i0ps of
|
list_nil
( (*void*) ) =>
(
  loop1(i0, fias))
|
list_cons
(i0p1, i0ps) =>
if // if
(npf1 >= 1)
then // then
(
loop3(i0,
  npf1-1, i0ps, fias))
else // else
(
if
(i0 >= 2)
then print(",\n");
f0_i0ipat(i0, i0p1);
loop3(i0+1,
  0(*npf1*), i0ps, fias))
)(*case+*)//end-of-[loop3(...)]
//
and
f0_i0ipat
(i0: sint
,ipat: i0pat): void =
(
strnfpr(
filr," arg");sintfpr(filr,i0)
) where
{
val (  ) = nindfpr(filr, nind)
val (  ) =
i0typcc0(filr, i0pat_ityp$get(ipat))
}(*where*)//end-of-[f0_i0pat(i0,ipat)]
//
in//let
//
print("(\n");loop1(1(*i0*),fias);print(")")
//
end(*let*)//end-of-[fias1cc0(filr,nind,fias)]
//
(* ****** ****** *)
//
#implfun
fias2cc0
(filr
,nind
,fias, i0ws) =
let
//
#impltmp
g_print$out<>() = filr
//
fnx
loop1
(i0: sint
,fias: fiarglst): void =
(
case+ fias of
|list_nil
((*void*)) =>
(
loop4(
  i0-1, 1(*j0*), i0ws))
|list_cons
(fia1, fias) =>
(
  loop2(i0, fia1, fias))
)(*case+*)//end-of-[loop1()]
//
and
loop2
(i0: sint
,fia1: fiarg
,fias: fiarglst): void =
(
case+
fia1.node() of
|FIARGdapp
(npf1, i0ps) =>
(
loop3
(i0, npf1, i0ps, fias))
)(*case+*)//end-of-[loop2()]
//
and
loop3
(i0: sint
,npf1: sint
,i0ps: i0patlst
,fias: fiarglst): void =
(
case+ i0ps of
|
list_nil
( (*void*) ) =>
(
  loop1(i0, fias))
|
list_cons
(i0p1, i0ps) =>
if // if
(npf1 >= 1)
then
(
loop3(i0,
  npf1-1, i0ps, fias))
else
(
if
(i0 >= 2)
then print(",\n");
f0_i0ipat(i0, i0p1);
loop3(i0+1,
  0(*npf1*), i0ps, fias))
)(*case+*)//end-of-[loop3(...)]
//
and
loop4
(
i0: sint,
j0: sint,
i0ws: i0varlst): void =
(
case+ i0ws of
|list_nil
( (*void*) ) => ()
|list_cons
(i0w1, i0ws) =>
(
if
(i0+j0>=2)
then print(",\n");
f0_j0ivar(j0, i0w1);
loop4(
  i0, j0+1, i0ws(*envs*)))
)(*case+*)//end-of-[loop4(...)]
//
and
f0_i0ipat
(i0: sint
,ipat: i0pat): void =
(
strnfpr(
filr," arg");sintfpr(filr,i0)
) where
{
val (  ) = nindfpr(filr, nind)
val (  ) =
i0typcc0(filr, i0pat_ityp$get(ipat))
}(*where*)//end-of-[f0_i0pat(i0,ipat)]
//
and
f0_j0ivar
(i0: sint
,ivar: i0var): void =
let
//
val ityp =
i0var_ityp$get(ivar)
//
in//let
//
(
strnfpr(
filr," env");sintfpr(filr,i0)
) where
{
val (  ) = nindfpr(filr,nind)
val (  ) = i0typcc0(filr,ityp)}
//
end(*let*)//end-of-[f0_i0var(i0,ivar)]
//
in//
//
nindfpr(filr, nind);
print("(\n");loop1(1(*i0*),fias);print(")")
//
end(*let*)//end-of-[fias2cc0(filr,nind,fias,i0ws)]
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3-XANADU/srcgen2/xats2xc/srcgen1/DATS/xc0emit_utils0.dats] *)
(***********************************************************************)
(***********************************************************************)
