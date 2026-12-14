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
#staload // S1E =
"./../../../SATS/staexp1.sats"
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
#staload "./../SATS/xc1emit.sats"
//
(* ****** ****** *)
(* ****** ****** *)
#symload lctn with i1val_lctn$get
#symload dcst with t1imp_dcst$get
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
d2concc1
(*filr,dcon*) = d2concc0(*none*)
#implfun
d2cstcc1
(*filr,dcst*) = d2cstcc0(*none*)
#implfun
d2varcc1
(*filr,dvar*) = d2varcc0(*none*)
#implfun
dicstcc1
(*filr,dvar*) = dicstcc0(*none*)
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i0tmpfpr
(
filr: FILR,
i0f0: i0exp): void =
let
val loc0 = i0f0.lctn()
in//let
fprint_lctn1_as_stamp(filr,loc0)
end//let
//
fun
t3mpsfpr
(
filr: FILR,
tmps: d3explst): void =
(
fprint_t3mps_as_stamp(filr,tmps))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
xtrcdcc1
(filr, tknd) =
let
#impltmp
g_print$out<>() = filr
in//let
case+
tknd.node() of
//
|T_TRCD10(knd0) =>
(
prints("XATSTRCD(", knd0, ")"))
|T_TRCD20(knd0) =>
(
prints("XATSTRCD(", knd0, ")"))
//
|_(*otherwise*) =>
(
prints
("XATSTRCD(", "'", tknd, "'", ")"))
//
end(*let*)//end-of-[xtrcdcc1(filr,tknd)]
//
(* ****** ****** *)
//
#implfun
labelcc1
(filr, lab0) =
(
case+ lab0 of
|
LABint(int) => print(int)
|
LABsym(sym) =>
let
val nam =
symbl_get_name(sym) in//let
  prints("'", nam, "'") end//let
) where
{
//
#impltmp g_print$out<>((*0*)) = filr
//
}(*where*)//end-of-[labelcc1(filr,lab0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i1envcc1
(filr, ienv) =
(
prints
("env", enum+1)) where
{
//
#impltmp g_print$out<>() = filr
//
val enum = i1env_enum$get(ienv)
//
}(*where*)//endof[i1envcc1(filr,ienv)]
//
(* ****** ****** *)
//
#implfun
i1tnmcc1
(filr, itnm) =
(
prints
("ccx", "tnm", stmp)) where
{
//
#impltmp g_print$out<>() = filr
//
val stmp = i1tnm_stmp$get(itnm)
//
}(*where*)//endof[i1tnmcc1(filr,itnm)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0intcc1
(filr, tint) =
(
case-
tint.node() of
|T_INT01
(  rep  ) => prints
("XATSINT1(", rep, ")")
|T_INT02
(bas,rep) => prints
("XATSINT2(",bas,",",rep,")")
|T_INT03
(bas
,rep,sfx) => prints
("XATSINT3("
,bas, ",", rep, ",", sfx, ")")
) where
{
#impltmp g_print$out<>() = filr
}(*where*)//end-of-[i0intcc1(filr,tint)]
//
(* ****** ****** *)
//
#implfun
i0btfcc1
(filr, btf0) =
(
if
(btf0 = TRUE_symbl)
then print("XATSBOOL(true)")
else print("XATSBOOL(false)")
) where
{
#impltmp g_print$out<>() = filr
}(*where*)//end-of-[i0btfcc1(filr,btf0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0strcc1
(filr, tstr) =
let
//
#impltmp
g_print$out
<(*nil*)>((*void*)) = filr
//
in//let
//
case-
tstr.node() of
//
|T_STRN1_clsd
( rep1,len2 ) =>
( print("XATSSTRN(\"");
  f0_strn(rep1, len2-1); print("\")"))
|T_STRN2_ncls
( rep1,len2 ) =>
( print("XATSSTRN(\"");
  f0_strn(rep1, len2-0); print("\")"))
//
end where
{
//
fun
f0_strn
( rep1: strn
, len2: sint): void =
let
//
val n0 = len2
(*
val n0 =
strn_length(rep1)
*)
//
fnx
loop1
(i0: nint): void =
if
(i0 >= n0)
then ((*0*)) else
let
//
  val c0 = rep1[i0]
//
in//let
//
if // if1
(c0 = '\\')
then//then1
(
loop2(i0+1)
) else//if1
(
if // if2
(c0 = '\n')
then//then2
(
strn_fprint
("\\n\\\n", filr); loop1(i0+1)
) else//if2
(
char_fprint(c0, filr); loop1(i0+1)))
end//let//end-of-[loop1(i0)]
//
and
loop2
(i1: nint): void =
if // if
(i1 >= n0)
then//then
(
char_fprint
('\0', filr)) else
let
  val c1 = rep1[i1]
in (*let*)
if // if
(c1 = '\n')
then//then
(
  loop1(i1+1)) else
(
char_fprint
('\\', filr);char_fprint(c1, filr);loop1(i1+1))
end//let//end-of-[loop2(i1)]
//
in//let
//
let
(*
HX: skip the first char
*)
val i0 = 1 in loop1(i0) end//let
//
end(*let*)//end-of-(f0_strn(rep))
//
}(* where *)//end-of-[i0strcc1(filr,tstr)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i1valcc1
(filr, ival) =
let
//
(*
val () =
prerrsln
("i1valcc1: ival = ", ival)
*)
//
in//let
//
case+
ival.node() of
(* ****** ****** *)
(* ****** ****** *)
|I1V000
((*0*)) => prints("XATSVOID")
(* ****** ****** *)
(* ****** ****** *)
|I1Vint
( tint ) => i0intcc1(filr,tint)
(* ****** ****** *)
|I1Vbtf
( btf0 ) => i0btfcc1(filr,btf0)
(* ****** ****** *)
|I1Vchr
( tchr ) => i0chrcc1(filr,tchr)
(* ****** ****** *)
|I1Vflt
( tflt ) => i0fltcc1(filr,tflt)
(* ****** ****** *)
|I1Vstr
( tstr ) => i0strcc1(filr,tstr)
(* ****** ****** *)
(* ****** ****** *)
//
|I1Vi00
( int0 ) => i0i00cc1(filr,int0)
|I1Vb00
( btf0 ) => i0b00cc1(filr,btf0)
|I1Vc00
( chr0 ) => i0c00cc1(filr,chr0)
|I1Vf00
( flt0 ) => i0f00cc1(filr,flt0)
|I1Vs00
( str0 ) => i0s00cc1(filr,str0)
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Vtop
( sym0 ) => print( "XATSTOP0" )
//
|I1Venv
( ienv ) => i1envcc1(filr,ienv)
//
(* ****** ****** *)
(* ****** ****** *)
|I1Vtnm
( itnm ) => i1tnmcc1(filr,itnm)
(* ****** ****** *)
|I1Vcon
( dcon ) => d2concc1(filr,dcon)
(* ****** ****** *)
|I1Vcst
( dcst ) => d2cstcc1(filr,dcst)
(* ****** ****** *)
|I1Vfid
( dvar ) => d2varcc1(filr,dvar)
(* ****** ****** *)
(* ****** ****** *)
//
|I1Vtimp
(i0f0
,timp, tmps) =>
let
//
val loc0 = ival.lctn()
val dcst = timp.dcst()
//
in//let
//
(
d2cstcc1(
filr, dcst);strnfpr(filr, "_");
i0tmpfpr(
filr, i0f0);t3mpsfpr(filr, tmps)
)
//
end(*let*)//end-of-[I1Vtimp(...)]
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Vaddr
(   i1v1   ) =>
(
  prints("XATSADDR(", i1v1, ")") )
//
|I1Vaexp
(   i0e1   ) =>
(
  prints("XATSAEXP(", i0e1, ")") )
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Vp0rj
(itup, pind) =>
(
prints
("XATSP0RJ(",itup,"[",pind,"]", ")"))
//
(* ****** ****** *)
//
|I1Vp1cn
(ipat
,icon, pind) =>
(
print("XATSP1CN(");
prints(
ipat, ", ", icon, "[",pind,"+1]", ")")
) where
{
#impltmp
g_print<i0pat>(x0) = i0pcncc1(filr, x0)
}
//
(* ****** ****** *)
//
|I1Vp1rj
(trcd
,itup, pind) =>
(
print("XATSP1RJ(");
prints(
trcd, ", ", itup, "[", pind, "]", ")")
) where
{
#impltmp
g_print<token>(x0) = xtrcdcc1(filr, x0)
}
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Vlpcn
(plab, itup) =>
( prints
  ("XATSLPCN(", plab, ", ", itup, ")")
) where
{
#impltmp
g_print<label>(x0) = labelcc1(filr, x0)
}
//
|I1Vlpft
(plab, itup) =>
( prints
  ("XATSLPFT(", plab, ", ", itup, ")")
) where
{
#impltmp
g_print<label>(x0) = labelcc1(filr, x0)
}
//
|I1Vlpbx
(plab, itup) =>
( prints
  ("XATSLPBX(", plab, ", ", itup, ")")
) where
{
#impltmp
g_print<label>(x0) = labelcc1(filr, x0)
}
//
(* ****** ****** *)
(* ****** ****** *)
|
_(*otherwise*) => i1val_fprint(ival,filr)
(* ****** ****** *)
(* ****** ****** *)
//
end where
{
//
  #impltmp g_print$out<>() = filr
//
  #impltmp
  g_print<i1val>(x0) = i1valcc1(filr, x0)
//
}(*where*)//end-of-[i1valcc1( filr,ival )]
//
(* ****** ****** *)
//
#implfun
l1i1vcc1
(filr, liv0) =
let
val+
I1LAB(lab1, i1v2) = liv0
in//let
(
prints(lab1, ": ", i1v2)) where
{
#impltmp
g_print<label>(x0) = labelcc1(filr, x0)
#impltmp
g_print<i1val>(x0) = i1valcc1(filr, x0)
}
//
end(*end*)//end-of-[l1i1vcc1( filr,ival )]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
fjas1cc1
(filr
,nind, fjas) =
let
//
#impltmp
g_print$out<>() = filr
//
fnx
loop1
(i0: sint
,fjas: fjarglst): void =
(
case+ fjas of
|
list_nil
((*void*)) => ((*0*))
|
list_cons
(fja1, fjas) =>
(
  loop2(i0, fja1, fjas))
)
//
and
loop2
(i0: sint
,fja1: fjarg
,fjas: fjarglst): void =
(
case+
fja1.node() of
|FJARGdarg(i1bs) =>
(
  loop3(i0, i1bs, fjas))
)
//
and
loop3
(i0: sint
,i1bs: i1bndlst
,fjas: fjarglst): void =
(
case+ i1bs of
|
list_nil
( (*void*) ) =>
(
  loop1(i0, fjas))
|
list_cons
(i1b1, i1bs) =>
( if
  (i0 >= 2)
  then print(",\n")
; f0_i0ibnd(i0, i1b1)
; loop3(i0+1, i1bs, fjas))
)
//
and
f0_i0ibnd
(i0: sint
,ibnd: i1bnd): void =
let
//
val ityp =
i1bnd_ityp$get(ibnd)
//
in//let
//
nindfpr(filr,nind);
i0typcc0(filr,ityp);endlnfpr(filr)
;nindfpr(filr,nind)
;strnfpr(filr,"arg");sintfpr(filr,i0)
//
end(*let*)//end-of-[f0_i1bnd(i0,ibnd)]
//
in//let
//
nindfpr(filr, nind);
print("(\n");loop1(1(*i0*),fjas);print(")")
//
end(*let*)//end-of-[fjas1cc1(filr,nind,fjas)]
//
(* ****** ****** *)
//
#implfun
fjas2cc1
(filr
,nind
,fjas, i0ws) =
let
//
#impltmp
g_print$out<>() = filr
//
fnx
loop1
(i0: sint
,fjas: fjarglst): void =
(
case+ fjas of
|list_nil
((*void*)) =>
(
loop4(
  i0-1, 1(*j0*), i0ws))
|list_cons
(fja1, fjas) =>
(
  loop2(i0, fja1, fjas))
)(*case+*)//end-of-[loop1()]
//
and
loop2
(i0: sint
,fja1: fjarg
,fjas: fjarglst): void =
(
case+
fja1.node() of
|FJARGdarg(i1bs) =>
(
  loop3(i0, i1bs, fjas))
)(*case+*)//end-of-[loop2()]
//
and
loop3
(i0: sint
,i1bs: i1bndlst
,fjas: fjarglst): void =
(
case+ i1bs of
|
list_nil
( (*void*) ) =>
(
  loop1(i0, fjas))
|
list_cons
(i1b1, i1bs) =>
(
if
(i0 >= 2)
then print(",\n");
f0_i0ibnd(i0, i1b1);
loop3(i0+1, i1bs, fjas))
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
f0_i0ibnd
(i0: sint
,ibnd: i1bnd): void =
let
//
val ityp =
i1bnd_ityp$get(ibnd)
//
in//let
//
nindfpr(filr,nind);
i0typcc0(filr,ityp);endlnfpr(filr)
;nindfpr(filr,nind)
;strnfpr(filr,"arg");sintfpr(filr,i0)
//
end(*let*)//end-of-[f0_i1bnd(i0,ibnd)]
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
nindfpr(filr,nind);
i0typcc0(filr,ityp);endlnfpr(filr)
;nindfpr(filr,nind)
;strnfpr(filr,"env");sintfpr(filr,i0)
//
end(*let*)//end-of-[f0_i0var(i0,ivar)]
//
in//
//
nindfpr(filr, nind);
print("(\n");loop1(1(*i0*),fjas);print(")")
//
end(*let*)//end-of-[fjas2cc1(filr,nind,fjas,i0ws)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
xcifnlst_beg$xc1emit
  (   env0   ) =
let
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
in//let
//  
nindfpr(filr, nind);
strnfpr(filr, "\
//00//00//00//00//00//00//00//00//00//00//00//00//00//00//00//00//00//00\n")
//
end(*let*)//end-of-[xcifnlst_beg$xc1emit(env0)]
//
#implfun
xcifnlst_end$xc1emit
  (   env0   ) =
let
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
in//let
//  
nindfpr(filr, nind);
strnfpr(filr, "\
//11//11//11//11//11//11//11//11//11//11//11//11//11//11//11//11//11//11\n")
//
end(*let*)//end-of-[xcifnlst_end$xc1emit(env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3-XANADU/srcgen2/xats2xc/srcgen1/DATS/xc1emit_utils0.dats] *)
(***********************************************************************)
(***********************************************************************)
