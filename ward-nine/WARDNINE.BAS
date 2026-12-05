10 REM THE LAST SHIFT AT WARD NINE
20 REM FOR GRANT SEARLE Z80 BASIC 4.7B (32K)
30 CLEAR800
40 DIMX(10,6),R$(10),DK(10),O(12),O$(12),K$(12),F(20),EX(30)
50 DIMVK$(60),VN(60),SR(55),SK$(55),SH(55),AM$(8),RO$(45),RS(7)
60 FORI=1 TO10:READR$(I),DK(I)
65 FORJ=1 TO6:READX(I,J):NEXTJ:NEXTI
70 FORI=1 TO12:READO$(I),K$(I),O(I):NEXTI
75 VC=0
80 READA$,A:IFA$="*"THEN90
85 VC=VC+1:VK$(VC)=A$:VN(VC)=A:GOTO80
90 NS=0
95 READA,A$,B:IFA<0 THEN105
100 NS=NS+1:SR(NS)=A:SK$(NS)=A$:SH(NS)=B:GOTO95
105 FORI=1 TO8:READAM$(I):NEXTI
107 FORI=1 TO7:READRS(I):NEXTI
108 FORI=1 TORS(7)-1:READRO$(I):NEXTI
110 BR$="":DT$="":SP$="":B2$=" +"
115 FORI=1 TO20:BR$=BR$+"#":DT$=DT$+".":NEXTI
120 FORI=1 TO38:SP$=SP$+" ":B2$=B2$+"-":NEXTI:B2$=B2$+"+"
125 R=1:S=85:Q=10:G=50:L=0:T=134:M=0:P=0:AP=0
130 GOSUB1902:GOSUB602
205 PRINT:GOSUB2202
210 I$="":PRINT"WHAT NOW";:INPUTI$
220 GOSUB2302:IFB$=""THEN210
230 GOSUB2342:GOSUB2462
240 IFVB=0 THENPRINT"The words won't come. (Try HELP.)":GOTO205
250 TF=1:IFVB=7 ANDN$<>""ANDW$<>"ARO"THENVB=10
255 IFVB=7 ORVB=8 ORVB=18 ORVB=20 THENTF=0
260 IFVB<7 THEND=VB:GOSUB502:GOTO290
270 ONVB-6 GOSUB602,702,802,902,1002,1102,1152,1202,1252,1302
280 IFVB>16 THENONVB-16 GOSUB1402,1602,1702,1752,1802
290 IFTF=1 THENGOSUB402
300 IFS<1 THENGOSUB2002
310 GOTO205
402 T=T+1:Q=Q+2:IFR=9 ORR=10 THENQ=Q+3
405 IFL=1 THENG=G-1:IFG<1 THENG=0:L=0:GOSUB460
410 IFDK(R)=1 ANDL=0 THENS=S-6:GOSUB465
415 IFDK(R)=1 ANDL=1 THENS=S-1
420 IFQ>99 THENQ=15:S=S-20:GOSUB470
425 IFAP=1 THENGOSUB480
430 IFAP=0 AND(R=2 ORR=3)ANDRND(1)<.12 THENAP=1:GOSUB495
435 IFAP=0 ANDRND(1)<.18 THENPRINTAM$(INT(RND(1)*8)+1)
440 IFS>100 THENS=100
445 RETURN
460 PRINT"Your lamp gutters, spits, and dies.":RETURN
465 PRINT"Blind. Something in the dark keeps pace with you.":RETURN
470 PRINT"CRACK! The static in you discharges through the meter."
472 PRINT"Your jaw locks; the world flares white. (GROUND at rods.)"
474 RETURN
480 AP=0:IFR=2 ORR=3 THEN484
482 PRINT"Beyond the door, hobnailed footsteps pass.":RETURN
484 IFL=1 THEN490
486 PRINT"In the dark the orderly passes within arm's length,"
488 PRINT"smelling of carbolic and pipe smoke. He doesn't see you."
489 RETURN
490 S=S-12:PRINT"His lantern finds you. A broad man in a canvas apron"
491 PRINT"looks you over, as one looks over furniture. He licks"
492 PRINT"his pencil, ticks his book, mutters a number you don't"
493 PRINT"catch, and walks on.":RETURN
495 PRINT"Hobnails on stone. A lantern bobs at the corridor's end:"
497 PRINT"an orderly on his rounds.":RETURN
502 IFX(R,D)=0 THENPRINT"There is no way through there.":RETURN
505 IFR=1 ANDD=3 ANDF(1)=0 THEN540
510 IFR=1 ANDD=1 ANDF(3)=0 THEN545
515 IFR=2 ANDD=1 ANDF(2)=0 THEN560
520 IFR=10 ANDD=1 ANDF(4)=0 THEN565
525 R=X(R,D):IFR=9 ANDEX(29)=0 THENEX(29)=1:GOSUB570
530 GOSUB602:RETURN
540 PRINT"The AIRLOCK is sealed. Its ram is piped to the terminal."
542 RETURN
545 IFO(9)<>0 THEN555
550 F(3)=1:PRINT"You feed the keycard to the slot. Tumblers fall."
552 GOTO525
555 PRINT"A brass slot by the RECORDS door wants a keycard.":RETURN
560 PRINT"The lift cage is dead. No steam in its pistons.":RETURN
565 PRINT"A magnetic bolt holds the north door fast.":RETURN
570 PRINT"The cage sinks far longer than the building is tall. The"
572 PRINT"heat rises. The hum below becomes a roar.":RETURN
602 PRINT:PRINT"-- ";R$(R);" --"
605 IFDK(R)=1 ANDL=0 THEN650
610 ONRGOSUB3002,3102,3202,3302,3402,3502,3602,3702,3802,3902
615 FORJ=1 TO12:IFO(J)=RTHENPRINT"You see ";O$(J);"."
620 NEXTJ
625 E$="":FORJ=1 TO6:IFX(R,J)>0 THENE$=E$+" "+MID$("NSEWUD",J,1)
630 NEXTJ:PRINT"Exits:";E$:RETURN
650 PRINT"Blackness. Wet brick under your fingers. Something drips,"
655 PRINT"slow as a clock. (Your lamp is unlit.)":GOTO625
702 PRINT"You carry:"
710 FORJ=1 TO12:IFO(J)=0 THENPRINT"  ";O$(J)
720 NEXTJ:PRINT"  (and the galvanometric meter on your wrist)":RETURN
802 IFN$=""THENPRINT"Take what?":RETURN
805 IFDK(R)=1 ANDL=0 ANDW$<>"LAM"THEN880
810 IFR=4 ANDW$="CAR"ANDF(5)=0 THEN870
815 IFR=5 ANDW$="KEY"ANDF(7)=0 THEN875
820 TK=1:GOSUB2402:TK=0:IFOB=0 THEN850
825 IFO(OB)=0 THENPRINT"You already have it.":RETURN
830 IFO(OB)<>RTHEN850
835 O(OB)=0:PRINT"Taken: ";O$(OB);".":RETURN
850 Z=0:FORJ=1 TONS:IFSR(J)=RANDSK$(J)=W$THENZ=1
855 NEXTJ:IFZ=1 THENPRINT"That stays where it is.":RETURN
860 PRINT"There is no such thing here.":RETURN
870 PRINT"It is wedged fast in the pump's valve chest.":RETURN
875 PRINT"It is seated behind the specimen's eye.":RETURN
880 PRINT"You grope in the dark and find nothing.":RETURN
902 IFN$=""THENPRINT"Examine what?":RETURN
910 TK=0:GOSUB2402:HX=0
915 IFOB>0 AND(O(OB)=0 ORO(OB)=R)THEN950
920 FORJ=1 TONS:IFSR(J)<>RANDSR(J)<>0 THEN930
925 IFSK$(J)=W$THENHX=SH(J):J=99
930 NEXTJ
935 IFHX=0 THENPRINT"You see nothing like that here.":RETURN
940 IFHX>1 ANDDK(R)=1 ANDL=0 THEN955
945 IFHX<7 THENONHXGOSUB5002,5042,5082,5122,5162,5202:RETURN
946 IFHX<13 THENONHX-6 GOSUB5242,5282,5322,5362,5402,5442:RETURN
947 IFHX<19 THENONHX-12 GOSUB5482,5522,5562,5602,5642,5682:RETURN
948 IFHX<25 THENONHX-18 GOSUB5722,5762,5802,5842,5882,5922:RETURN
949 ONHX-24 GOSUB5962,6002,6042:RETURN
950 IFDK(R)=1 ANDL=0 THEN955
952 IFOB<7 THENONOBGOSUB4002,4042,4082,4122,4122,4122:RETURN
953 ONOB-6 GOSUB4122,4162,4202,4242,4242,4282:RETURN
955 PRINT"Too dark to make anything out.":RETURN
1002 GOSUB2502:IFC=0 THENPRINT"Which card? (e.g. INSERT 2)":RETURN
1010 IFO(C+3)<>0 THENPRINT"You have no such card.":RETURN
1020 IFR=1 THEN7002
1030 IFR=9 THEN7502
1040 PRINT"There is no card reader here.":RETURN
1102 IFR=2 ORR=3 ORR=9 THEN1108
1105 PRINT"There is no grounding rod here.":RETURN
1108 IFQ<10 THENS=S+5:PRINT"The cold copper steadies you.":RETURN
1110 PRINT"You grip the copper. A blue spark cracks from the meter"
1115 PRINT"to the rod. Your teeth ache - then calm floods back,"
1120 PRINT"cold as well water.":Q=0:S=S+15:IFS>100 THENS=100
1130 RETURN
1152 IFQ>60 THEN1170
1155 IFS>74 THENPRINT"You are as steady as this place allows.":RETURN
1160 S=S+4:PRINT"In for four. Hold for four. Out for four.":RETURN
1170 PRINT"The static in your blood keeps your heart galloping."
1175 PRINT"Breathing won't help. Find a copper rod.":RETURN
1202 IFO(2)<>0 THENPRINT"You have no lamp.":RETURN
1210 IFG<1 THENPRINT"Out of gas. REFILL LAMP first.":RETURN
1220 IFL=1 THENPRINT"It is already lit.":RETURN
1230 L=1:PRINT"The mantle catches with a pop and a sour yellow light."
1240 IFDK(R)=1 THENGOSUB602
1245 RETURN
1252 IFL=0 THENPRINT"The lamp is already dark.":RETURN
1260 L=0:PRINT"You turn the lamp down to nothing. The dark leans in."
1270 RETURN
1302 IFR=4 AND(W$="VAL"ORW$="COC")THEN1350
1305 IFR=10 THEN8502
1310 IFR=8 THEND=6:GOTO502
1315 PRINT"There is nothing here to turn or set.":RETURN
1350 IFF(6)=1 THENPRINT"The valve is already open.":RETURN
1355 F(6)=1:PRINT"You crank the bleed cock through your sleeve. Steam"
1360 PRINT"screams across the ward; the gauge falls out of the red."
1365 PRINT"The pump sags like a lung.":RETURN
1402 IFN$=""THENPRINT"Use what?":RETURN
1405 IFW$="CAN"ORW$="GAS"ORLEFT$(V$,3)="REF"THEN1460
1410 IFDK(R)=1 ANDL=0 THENPRINT"You fumble blindly.":RETURN
1415 IFR=4 AND(W$="SCA"ORW$="PUM")THEN1480
1416 IFR=4 ANDW$="CAR"ANDF(5)=0 THEN1480
1420 IFR=5 AND(W$="ORB"ORW$="SPE"ORW$="JAR")THEN8002
1422 IFR=5 AND(W$="KEY"ORW$="HEA")THEN8002
1425 IFR=4 AND(W$="VAL"ORW$="COC")THEN1350
1430 IFW$="ROD"THEN1102
1435 IFW$="LAM"THEN1202
1440 IFR=10 AND(W$="DIA"ORW$="ARR")THEN1455
1445 IFW$="TER"ORW$="REA"ORW$="CAR"THEN1457
1450 PRINT"Nothing comes of it.":RETURN
1455 PRINT"SET DIAL to a number of volts (e.g. SET DIAL 90).":RETURN
1457 PRINT"INSERT a card by number (e.g. INSERT 1).":RETURN
1460 IFO(2)<>0 THENPRINT"You have no lamp to fill.":RETURN
1462 IFR<>1 THEN1466
1464 G=99:PRINT"You couple the lamp to the wall main.":RETURN
1466 Z=0:IFO(10)=0 THENZ=10
1467 IFO(11)=0 THENZ=11
1468 IFZ=0 THENPRINT"No canister. (The main is in Reception.)":RETURN
1469 O(Z)=-2:G=G+40:IFG>99 THENG=99
1470 PRINT"You empty the canister into the lamp.":RETURN
1480 IFF(5)=1 THENPRINT"The valve chest is empty now.":RETURN
1482 IFO(3)<>0 THENPRINT"You need a blade for that.":RETURN
1484 IFF(6)=0 THEN1495
1486 F(5)=1:O(5)=4:S=S-4
1488 PRINT"The scalpel slides along the slackened seam. The card"
1490 PRINT"drops free, wet and faintly pink: PUNCH CARD #02.":RETURN
1495 S=S-15:PRINT"The pressure finds the gap before the blade does:"
1497 PRINT"scalding steam across your knuckles. The card stays"
1499 PRINT"wedged. The gauge shivers in the red.":RETURN
1602 PRINT:PRINT"N S E W U D move     LOOK       EXAMINE x (X x)"
1605 PRINT"TAKE x  DROP x  I    LIGHT / DOUSE / REFILL LAMP"
1610 PRINT"INSERT n (card #n)   USE x  OPEN x  TURN x  PULL x"
1615 PRINT"SET DIAL n           GROUND (at a copper rod)"
1620 PRINT"BREATHE   METER   QUIT"
1625 PRINT"Darkness erodes stability: light your lamp there. But a"
1630 PRINT"lit lamp can be seen, and the staff are about.":RETURN
1702 PRINT"Abandon your shift (Y/N)";:INPUTI$:TF=0
1705 IFLEFT$(I$,1)<>"Y"ANDLEFT$(I$,1)<>"y"THENRETURN
1710 PRINT"You walk toward the gate. The corridor is longer than it"
1715 PRINT"was. It is always longer than it was. The clock above"
1720 PRINT"the porter's desk reads 02:14.":END
1752 PRINT:PRINT"  GALVANOMETRIC METER  - SERIAL No. 0001 -"
1755 Z=INT(S/5):IFZ<0 THENZ=0
1760 PRINT"  STABILITY [";LEFT$(BR$,Z);LEFT$(DT$,20-Z);"]";S;"%"
1765 Z=INT(Q/5):IFZ>20 THENZ=20
1770 PRINT"  CHARGE    [";LEFT$(BR$,Z);LEFT$(DT$,20-Z);"]";Q;"%"
1775 PRINT"  SEDATIONS LOGGED:";M
1780 IFQ>69 THENPRINT"  Charge high. GROUND at a copper rod."
1785 IFS<35 THENPRINT"  Stability low. BREATHE, or GROUND."
1790 RETURN
1802 IFN$=""THENPRINT"Drop what?":RETURN
1810 TK=0:GOSUB2402:IFOB=0 THEN1840
1820 IFO(OB)<>0 THEN1840
1830 O(OB)=R:PRINT"Dropped.":IFOB=2 THENL=0
1835 RETURN
1840 PRINT"You aren't carrying that.":RETURN
1902 PRINT:PRINT"  ============================================"
1905 PRINT"       THE  LAST  SHIFT  AT  WARD  NINE"
1910 PRINT"  ============================================"
1915 PRINT"    St. Jude's Sanatorium  *  a night audit":PRINT
1930 PRINT"The porter's register lies open. Sign it, doctor."
1935 I$="":PRINT"Surname";:INPUTI$:GOSUB2302
1940 NM$=LEFT$(B$,12):IFNM$=""THENNM$="SMITH"
1945 Z=0:FORJ=1 TOLEN(NM$):Z=Z+ASC(MID$(NM$,J,1))*J:NEXTJ
1950 Z=RND(-Z):PRINT
1955 PRINT"Your carriage left you at the gate a little past two."
1960 PRINT"The driver would not take your fare, nor look at the"
1965 PRINT"building.":PRINT
1970 PRINT"You are Dr. ";NM$;", the new night resident. Your"
1972 PRINT"letter of appointment - you can't find it now - bids"
1974 PRINT"you audit Ward Nine's night protocols, and enter every"
1976 PRINT"irregularity in your ledger.":PRINT
1980 PRINT"The meter on your wrist measures somatic stability. At"
1982 PRINT"zero, you collapse. Copper rods in the corridors will"
1984 PRINT"GROUND the static that builds in you.":PRINT
1988 PRINT"(HELP lists commands. Press RETURN.)";
1990 I$="":INPUTI$:RETURN
2002 M=M+1:PRINT
2005 PRINT"The needle drops to zero. The floor tilts up to meet you."
2010 PRINT"Rough hands. Leather. A rubber tube forced past your"
2015 PRINT"teeth; salt water, pint after pint. A voice, bored:"
2020 PRINT"'Out again. Put it back.'"
2025 GOSUB2550:IFM>2 THEN7902
2030 PRINT:PRINT"You come to on the leather bench in Reception, the"
2035 PRINT"wrist strap just unbuckling itself. Your ledger lies open"
2040 PRINT"on your knee at the same page. The clock reads 02:14."
2050 R=1:S=60:Q=0:T=134:P=0:AP=0:GOSUB602:RETURN
2202 H=INT(T/60):MM=T-H*60:Z=INT(S/10):IFZ<0 THENZ=0
2210 T$=RIGHT$("0"+MID$(STR$(H),2),2)
2215 T$=T$+":"+RIGHT$("0"+MID$(STR$(MM),2),2)
2220 PRINT"[";T$;"] STAB ";LEFT$(BR$,Z);LEFT$(DT$,10-Z);
2225 PRINT" ";MID$(STR$(S),2);"%  CHG ";MID$(STR$(Q),2);"%";
2230 IFL=1 THENPRINT"  LAMP ";MID$(STR$(G),2)
2235 IFL=0 THENPRINT"  LAMP OFF"
2240 RETURN
2302 B$="":IFI$=""THENRETURN
2310 FORJ=1 TOLEN(I$):Z=ASC(MID$(I$,J,1))
2320 IFZ>96 ANDZ<123 THENZ=Z-32
2330 B$=B$+CHR$(Z):NEXTJ:RETURN
2342 V$=B$:N$="":P1=0
2350 FORJ=1 TOLEN(B$):IFMID$(B$,J,1)=" "THENP1=J:J=255
2360 NEXTJ:IFP1>0 THENV$=LEFT$(B$,P1-1):N$=MID$(B$,P1+1)
2370 IFV$="GO"ORV$="WALK"THENV$=N$:N$=""
2380 IFV$="PICK"THENV$="TAKE":IFLEFT$(N$,3)="UP "THENN$=MID$(N$,4)
2390 IFLEFT$(N$,3)="AT "THENN$=MID$(N$,4)
2395 IFLEFT$(N$,4)="THE "THENN$=MID$(N$,5)
2397 W$=LEFT$(N$,3):IFW$="LEU"ORW$="ICE"ORW$="SPI"THENW$="ORB"
2398 IFW$="BOO"THENW$="LED"
2399 RETURN
2402 OB=0:GOSUB2502
2410 IFW$="CAR"ANDC>0 THENOB=C+3:RETURN
2420 FORJ=1 TO12:IFK$(J)=W$ANDO(J)=RTHENOB=J:J=99
2430 NEXTJ:IFOB>0 ORTK=1 THENRETURN
2440 FORJ=1 TO12:IFK$(J)=W$ANDO(J)=0 THENOB=J:J=99
2450 NEXTJ:RETURN
2462 VB=0:U$=LEFT$(V$,3)
2470 FORJ=1 TOVC:IFVK$(J)=V$ORVK$(J)=U$THENVB=VN(J):J=99
2480 NEXTJ:RETURN
2502 C=0:IFN$=""THENRETURN
2510 FORJ=1 TOLEN(N$):Z=ASC(MID$(N$,J,1))
2520 IFZ>48 ANDZ<53 THENC=Z-48:J=99
2530 NEXTJ:RETURN
2550 FORDL=1 TO300:NEXTDL:RETURN
2600 IFEX(HX)=0 THENEX(HX)=1:S=S-HC
2610 RETURN
2652 PRINTB2$:FORK=RS(KB)TORS(KB+1)-1:PL$=RO$(K)
2655 IFRIGHT$(PL$,1)="@"THENPL$=LEFT$(PL$,LEN(PL$)-1)+NM$
2660 PRINT" | ";LEFT$(PL$+SP$,36);" |":NEXTK:PRINTB2$:RETURN
3002 PRINT"Soot-black brick. Gas mantles sputter jaundiced light over"
3005 PRINT"a porter's DESK and a BENCH fitted with wrist straps. Pipes"
3010 PRINT"sweat on the flagstones; the air stinks of carbolic. A"
3015 PRINT"brass TERMINAL is set in the desk. The clock above it"
3020 PRINT"reads 02:14. It has not moved since you arrived."
3025 PRINT"West: a corridor. East: an AIRLOCK. North: RECORDS."
3030 IFF(1)=1 THENPRINT"The airlock stands open, breathing steam."
3035 RETURN
3102 PRINT"Damp brick, a low ceiling, steam pipes knocking. A copper"
3105 PRINT"ROD is bolted through the floor, polished where hands grip"
3110 PRINT"it. Wooden PIGEONHOLES line a wall. North: a LIFT cage."
3115 PRINT"West: LAVAGE. East: Reception.":RETURN
3202 PRINT"The brick runs wet. Somewhere a patient counts aloud,"
3205 PRINT"loses count, begins again. A copper ROD rises from the"
3210 PRINT"stone. North: ELECTROTHERAPY. East: a reek of carbolic."
3215 PRINT"West: the airlock.":RETURN
3302 PRINT"Six iron COTS, a rubber stomach TUBE coiled on each pillow"
3305 PRINT"like a sleeping eel. A brass PUMP squats at the end, its"
3310 PRINT"gauge in the red, a bleed VALVE at its side. A patient's"
3315 PRINT"JOURNAL lies on a cot. Exit east."
3320 IFF(5)=0 THENPRINT"Something pale is wedged in the pump."
3325 RETURN
3402 PRINT"Tiled BATHS brim with cloudy carbolic; the fumes make your"
3405 PRINT"eyes stream. Shelves of jars: organs, a hand, and a tall"
3410 PRINT"JAR with a SPECIMEN you can't stop looking at. Exit west."
3415 RETURN
3502 PRINT"Mahogany and oilcloth. A desk heaped with CERTIFICATES, an"
3505 PRINT"instrument TRAY, a shaving MIRROR by the door. Tidy, the"
3510 PRINT"way only frightened people are tidy. South: electrotherapy."
3515 RETURN
3602 PRINT"Oak CABINETS climb into the dark, a drawer for every year;"
3605 PRINT"the lowest are labelled 1851. An admission FILE lies open"
3610 PRINT"on a lectern. A SCHEMATIC hangs crooked. South: Reception."
3615 RETURN
3702 PRINT"A brass cage on hissing pistons. Long scratches score the"
3705 PRINT"floor, as if someone was dragged in. Often. A LEVER reads"
3710 PRINT"DESCEND - WARD IX. Down, or south to the corridor.":RETURN
3802 PRINT"Ward Nine is not a ward. It is a cathedral of machinery:"
3805 PRINT"the GALVANIC ENGINE. Gears taller than a man, Leyden jars,"
3810 PRINT"violet valves, card hoppers chattering like teeth. Cables"
3815 PRINT"thick as arms run into a glass CRYPT. At the heart stands"
3820 PRINT"the card READER. A copper ROD juts from the floor. Up: the"
3825 PRINT"lift.":RETURN
3902 PRINT"Empty observers' benches climb into the dark. In the pit"
3905 PRINT"an oak CHAIR bristles with electrodes. Facing it: a brass"
3910 PRINT"ARRAY with a voltage DIAL, a Leyden GAUGE, a riveted PLATE."
3915 PRINT"North: a door held by a magnetic bolt. South: corridor."
3920 IFF(4)=1 THENPRINT"The north door hangs open."
3925 RETURN
4002 PRINT"Black calf. Protocol notes in your own careful hand. The"
4005 PRINT"earliest are dated 1851, the ink browned like old blood."
4010 PRINT"Odd: you were appointed this week. In the margin, signed"
4015 PRINT"'A.A.': 'Bolt release = twice the Leyden reading.'":RETURN
4042 PRINT"A brass gas lamp. Gas:";G:IFL=0 THENPRINT"(Unlit.)"
4045 RETURN
4082 PRINT"Sheffield steel, the ivory handle worn smooth by years of"
4085 PRINT"a thumb. Odd, for a graduation gift.":RETURN
4122 PRINT"Brass-edged, its holes worn ragged by thousands of"
4125 PRINT"feedings. Stamped: ";O$(OB):RETURN
4162 PRINT"A steel spike like an ice pick, graduated in centimetres,"
4165 PRINT"and a little mallet. The tip is not quite clean.":RETURN
4202 PRINT"Punched brass, slick with spirit. Engraved: ARCHIVE.":RETURN
4242 PRINT"Town gas. (REFILL LAMP)":RETURN
4282 PRINT"'SPECIMEN 1-B: ARCHIVE KEYCARD BEHIND LEFT ORBIT. Point"
4285 PRINT"UNDER THE UPPER LID, against the orbital roof. TWO taps"
4290 PRINT"of the mallet, no more. Sweep the handle TOWARD THE"
4295 PRINT"TEMPLE.' The signature is smudged past reading.":RETURN
5002 IFW$="MET"THEN1752
5005 PRINT"A resident's black coat, loose at the shoulder. Under the"
5010 PRINT"meter's strap a small brass ring is set into your wrist;"
5015 PRINT"another in the other wrist. Some fixture for the meter,"
5020 PRINT"you suppose. You don't recall the procedure."
5025 HC=3:GOTO2600
5042 PRINT"Tonight's roster. Orderlies: HALE, CROUCH, PYM. Night"
5045 PRINT"Resident: (scraped out so hard the paper is nearly"
5050 PRINT"through). But you are the night resident. A clerical"
5055 PRINT"error, surely.":HC=3:GOTO2600
5082 PRINT"A card slot, a paper tape. Its plate: 'FEED ONE CARD.'"
5085 PRINT"(INSERT 1, INSERT 2 ...)":RETURN
5122 PRINT"Cracked leather, wrist straps on both arms, the buckles"
5125 PRINT"worn bright. For agitated visitors. The left strap is"
5130 PRINT"still warm.":HC=2:GOTO2600
5162 PRINT"Copper, polished bright at hand height by many grips."
5165 PRINT"(GROUND here to bleed off static.)":RETURN
5202 PRINT"Post for HALE, CROUCH, PYM, MATRON, RESIDENT. The RESIDENT"
5205 PRINT"slot is furred with dust undisturbed for decades."
5210 HC=3:GOTO2600
5242 IFF(2)=1 THENPRINT"Pistons hiss, fat with steam.":RETURN
5245 PRINT"Its pressure gauge reads zero. Without steam it is only"
5250 PRINT"a cage.":RETURN
5282 PRINT"A crank, a reservoir of cloudy saline, a valve chest whose"
5285 PRINT"gauge shivers in the red. A bleed VALVE juts from its side."
5290 IFF(5)=0 THENPRINT"A card is wedged in its seam. A blade?"
5295 RETURN
5322 IFF(6)=1 THENPRINT"Open. The pump is slack.":RETURN
5325 PRINT"A brass bleed cock, scalding. TURN it to vent the pump."
5330 RETURN
5362 PRINT"The handwriting stops you: the long slant, the hooked G,"
5365 PRINT"the double underlining. It is very like yours."
5370 PRINT" 'They flush me at three. Salt water, four pints, the"
5375 PRINT"  tube past the teeth. I tell them I am expected upstairs,"
5380 PRINT"  that I have rounds. They write it down. They always do.'"
5385 HC=6:GOTO2600
5402 PRINT"Straps at wrist and ankle. The tubes are still wet. The"
5405 PRINT"cot nearest the pump holds the dent of a body, still warm."
5410 HC=3:GOTO2600
5442 PRINT"Acid baths, to 'cleanse' the agitated. The enamel is pitted"
5445 PRINT"brown. Nail scratches score one trough; some nails remain."
5450 HC=5:GOTO2600
5482 IFF(7)=1 THENPRINT"1-B drifts in its jar, mouth open.":RETURN
5485 PRINT"A shaved human head in yellowed spirit, the left eye sewn"
5490 PRINT"shut. Label: SPECIMEN 1-B. Behind the stitched lid, brass:"
5495 PRINT"a keycard seated in the bone. It wants a fine instrument."
5500 HC=8:GOTO2600
5522 PRINT"Scarred oak, electrodes at temples and wrists. The cuffs"
5525 PRINT"are adjustable. They are set exactly to your wrists."
5530 HC=4:GOTO2600
5562 PRINT"Coils and a voltage DIAL, 0-200, feeding the north door's"
5565 PRINT"magnetic bolt. (SET DIAL n)":RETURN
5602 PRINT"Leyden jars, glass and foil. The needle rests at 60.":RETURN
5642 PRINT"Corroded brass: 'MAGNETIC BOLT - RELEASE AT 1#0 VOLTS."
5645 PRINT"ANAESTHETIC RELAY ARMED ABOVE 140.' A digit is eaten away."
5650 RETURN
5682 PRINT"Your face, thinner than you remember. Under the left upper"
5685 PRINT"eyelid, a small, pale, puckered scar. You must have had it"
5690 PRINT"all your life.":PRINT"You must have.":HC=6:GOTO2600
5722 PRINT"Dozens of discharges stamped RECOVERED - RELEASED TO"
5725 PRINT"FAMILY, all signed by the night resident, Dr. ";NM$;"."
5730 PRINT"The signature is yours. The dates run from 1851 to this"
5735 PRINT"week. No file here names a family to release anyone to."
5740 HC=7:GOTO2600
5762 PRINT"Bone saws, a trephine, mouth gags, a stomach syringe."
5765 IFO(8)=6 THENPRINT"And an ORBITOCLAST, with its mallet."
5770 IFO(12)=6 THENPRINT"A NOTE is pinned beneath the tray."
5775 RETURN
5802 PRINT"A drawer marked RESIDENT PHYSICIANS is empty. Not emptied:"
5805 PRINT"no dust-shadow, no worn runner. Nothing was ever filed."
5810 HC=4:GOTO2600
5842 PRINT"ADMISSION, SUBJECT 0001. 14th February 1851, 02:14."
5845 PRINT"Name: (scraped away). Occupation: (blank). Remarks:"
5850 PRINT"'Arrives convinced of a medical appointment. Carries a"
5855 PRINT"ledger. Indulge it.' The photograph is cracked across the"
5860 PRINT"face. The coat collar is very like yours.":HC=8:GOTO2600
5882 PRINT"'SOMATIC ENGINE, after Mr. Babbage. Card notation by"
5885 PRINT"Lady A.' In the margin, same hand: 'Recollection may be"
5890 PRINT"supplied by card. The subject will not perceive the seam.'"
5895 HC=4:GOTO2600
5922 PRINT"Maker's plate: GALVANIC ENGINE, ST. JUDE'S, 1851."
5925 PRINT"SEDATION. LAVAGE. RECOLLECTION. AUTOMATIC."
5930 PRINT"It hums below hearing, in your teeth.":RETURN
5962 PRINT"A brass throat. Plate: 'FULL DIAGNOSTIC OVERRIDE - PRESENT"
5965 PRINT"CARDS IN ORDER OF TREATMENT.'"
5970 IFP>0 THENPRINT"Cards accepted so far:";P
5975 RETURN
6002 PRINT"Behind fogged glass a figure lies in a brass cradle, its"
6005 PRINT"face under a wire cowl, cables running from skull and"
6010 PRINT"wrists into the engine. Its chest rises and falls in time"
6015 PRINT"with yours. You hold your breath. So does it."
6020 HC=10:GOTO2600
6042 IFF(1)=1 THENPRINT"Open, and steaming.":RETURN
6045 PRINT"Riveted iron. Its ram is piped to the desk terminal."
6050 RETURN
7002 PRINT:PRINT"The terminal draws the card in. Relays clatter; tape"
7005 PRINT"chatters from the slot:":GOSUB2550:KB=C:GOSUB2652
7020 PRINT"The card is ejected, warm from the rollers."
7030 IFF(7+C)=1 THENRETURN
7035 F(7+C)=1:S=S-4:IFC=1 THENF(1)=1:GOSUB7310
7040 IFC=2 THENF(2)=1:GOSUB7320
7045 RETURN
7310 PRINT"Somewhere east a pneumatic ram heaves. The airlock"
7315 PRINT"unseals with a long exhalation of steam.":RETURN
7320 PRINT"Pipes bang as steam is rerouted. Far to the west"
7325 PRINT"something heavy - a lift - groans awake.":RETURN
7502 PRINT:PRINT"The great reader rattles and swallows the card."
7505 GOSUB2550:IFC<>P+1 THEN7560
7510 P=P+1:IFP=4 THEN7702
7515 ONPGOSUB7520,7530,7540:RETURN
7520 PRINT"OBSERVATION accepted. The valves burn brighter, as if"
7525 PRINT"the engine has looked up.":RETURN
7530 PRINT"GASTRIC FLUSH accepted. Above, a pump begins to labour."
7535 PRINT"You taste salt.":RETURN
7540 PRINT"LOBOTOMY accepted. In the crypt a brass clamp flexes,"
7545 PRINT"like a hand testing its grip.":S=S-5:RETURN
7560 S=S-20:P=0
7565 PRINT"*** SEQUENCE FAULT *** Alarm relays hammer. Vents cough"
7570 PRINT"sweet anaesthetic; your knees fold. The reader spits your"
7575 PRINT"cards back. Begin again.":RETURN
7702 PRINT"MASTER OVERRIDE taken for verification. Silence. Then"
7705 PRINT"every relay in the vault fires at once, a sound like a"
7710 PRINT"thousand teeth closing.":GOSUB2550:PRINT:KB=5:GOSUB2652
7715 GOSUB2550:PRINT
7720 PRINT"The reader spits back all four cards, freshly stamped"
7725 PRINT"in violet ink:":PRINT
7730 PRINT"     SUBJECT 0001 - ADMITTED 14.II.1851 - 02:14"
7735 GOSUB2550:PRINT:PRINT"The tape keeps coming.":KB=6:GOSUB2652
7740 GOSUB2550:PRINT
7745 PRINT"There is no night-shift doctor. There never was."
7750 PRINT:PRINT"The meter's strap has slipped. The brass rings in"
7755 PRINT"your wrists are not rings. They are sockets, and the"
7760 PRINT"engine's cables are seated in them. They always were."
7765 PRINT:PRINT"The crypt glass clears. In the brass cradle lies the"
7770 PRINT"figure under the wire cowl: wasted, grey, older than"
7775 PRINT"anyone should be. Brass sockets at its wrists. Under the"
7780 PRINT"left eyelid, a small pale puckered scar. You know the"
7785 PRINT"face. You have only ever seen it in a mirror."
7790 PRINT:PRINT"No college. No carriage. No letter. Only the crypt,"
7795 PRINT"the engine, and you, wound through both like thread."
7800 GOSUB2550:PRINT
7805 PRINT"The cranial clamps close with the sound of a gate. The"
7810 PRINT"last relays fall one by one, like a heart slowing."
7815 PRINT:PRINT"  STABILITY [";DT$;"] 0%":GOSUB2550
7820 PRINT:PRINT"                    . . .":PRINT
7825 PRINT"The clock above the porter's desk reads 02:14. A carriage"
7830 PRINT"draws up at the gate. You step down with your ledger and"
7835 PRINT"your instruments, a little nervous, eager to begin your"
7840 PRINT"first night shift."
7845 PRINT:PRINT"*** THE END ***          CYCLE 4118 BEGINS":END
7902 PRINT:PRINT"This time you do not wake on the bench. You are"
7905 PRINT"carried. Lantern light. A canvas apron. 'Third time"
7910 PRINT"tonight. Take it down.' The lift. The heat. The engine's"
7915 PRINT"hum, enormous, patient. A cold brass cowl lowered over"
7920 PRINT"your head. Something slides home in each wrist."
7925 GOSUB2550:PRINT
7930 PRINT"   CYCLE 4117 ABORTED. SUBJECT NON-COMPLIANT."
7935 PRINT"   RESEED ROUTINE 'RESIDENT'. RESUME AT 02:14."
7940 PRINT:PRINT"Somewhere above, a carriage draws up at the gate."
7945 PRINT:PRINT"*** THE END ***    (sedated three times)":END
8002 IFF(7)=1 THENPRINT"Nothing more to take from 1-B.":RETURN
8005 IFO(8)<>0 THEN8190
8010 PRINT"You lift the lid. Carbolic fumes sting. You cradle the"
8012 PRINT"cold head against the glass and raise the orbitoclast."
8020 PRINT"Set the point:  1) by the tear duct"
8022 PRINT"  2) through the centre of the eye"
8024 PRINT"  3) under the upper lid, against the orbital roof"
8028 GOSUB8200:IFA<>3 THEN8150
8030 PRINT"The point slides along the bone. Taps of the mallet"
8032 PRINT"(1-5)";:INPUTA:IFA<>2 THEN8150
8036 PRINT"Tap. Tap. Something gives, like a stick under wet leaves."
8038 PRINT"Sweep the handle:  1) to the temple  2) to the nose"
8040 PRINT"  3) straight down":GOSUB8200:IFA<>1 THEN8150
8050 F(7)=1:O(9)=0:S=S-8
8052 PRINT"Behind the sewn eye brass grinds on bone, and a punched"
8054 PRINT"brass keycard slides into your palm. The specimen's mouth"
8056 PRINT"has fallen open. You close it. You don't know why."
8060 PRINT"(Taken: a brass KEYCARD.)":RETURN
8150 S=S-10:PRINT"The point skates on bone. The head turns in the"
8152 PRINT"spirit, slow as a drowned man; its open eye finds you."
8154 PRINT"You withdraw, shaking. (Try again when steadier.)":RETURN
8190 PRINT"Your fingers can't reach. You need a fine instrument."
8192 RETURN
8200 A=0:PRINT"Choose";:INPUTA:RETURN
8502 IFF(4)=1 THENPRINT"The bolt is already released.":RETURN
8505 DV=-1:IFN$=""THEN8590
8510 FORJ=LEN(N$)TO1 STEP-1:IFMID$(N$,J,1)=" "THENDV=J:J=0
8515 NEXTJ:IFDV>0 THENDV=VAL(MID$(N$,DV+1))
8520 IFDV<0 THENDV=VAL(N$)
8525 IFDV<=0 THEN8590
8530 PRINT"You wind the dial to";DV;"volts. The coils whine."
8535 IFDV<115 THENPRINT"The needle twitches. The bolt holds.":RETURN
8540 IFDV<126 THEN8560
8545 IFDV<141 THEN8575
8550 S=S-25:PRINT"A relay trips. The ceiling vents cough ANAESTHETIC,"
8552 PRINT"sweet and cloying. You stagger out, retching."
8554 R=3:GOSUB602:RETURN
8560 F(4)=1:PRINT"With a sound like a dropped anvil the bolt lets go."
8565 PRINT"The north door swings ajar.":RETURN
8575 Q=Q+30:PRINT"The coils shriek. Static crawls over your scalp."
8580 PRINT"The bolt shudders, but holds.":RETURN
8590 PRINT"Set the dial to how many volts? (e.g. SET DIAL 90)":RETURN
9002 DATA"RECEPTION HALL",0,7,0,3,2,0,0
9004 DATA"WEST CORRIDOR",1,8,0,1,4,0,0
9006 DATA"EAST CORRIDOR",1,10,0,5,1,0,0
9008 DATA"GASTRIC LAVAGE WARD",0,0,0,2,0,0,0
9010 DATA"CARBOLIC BATHS",1,0,0,0,3,0,0
9012 DATA"SURGEON'S OFFICE",0,0,10,0,0,0,0
9014 DATA"RECORDS ARCHIVE",0,0,1,0,0,0,0
9016 DATA"LIFT CAGE",1,0,2,0,0,0,9
9018 DATA"WARD NINE: THE ENGINE VAULT",0,0,0,0,0,8,0
9020 DATA"ELECTROTHERAPY THEATRE",0,6,3,0,0,0,0
9052 DATA"your LEDGER","LED",0,"a brass gas LAMP","LAM",0
9054 DATA"a SCALPEL","SCA",0
9056 DATA"punch CARD #01 OBSERVATION","CAR",2
9058 DATA"punch CARD #02 GASTRIC FLUSH","CAR",-1
9060 DATA"punch CARD #03 LOBOTOMY","CAR",6
9062 DATA"punch CARD #04 MASTER OVERRIDE","CAR",7
9064 DATA"an ORBITOCLAST and mallet","ORB",6
9066 DATA"a brass KEYCARD","KEY",-1
9068 DATA"a gas CANISTER","CAN",4,"a gas CANISTER","CAN",7
9070 DATA"a surgeon's NOTE","NOT",6
9102 DATA"N",1,"NOR",1,"S",2,"SOU",2,"E",3,"EAS",3,"W",4
9104 DATA"WES",4,"U",5,"UP",5,"D",6,"DOW",6,"DES",6,"L",7
9106 DATA"LOO",7,"I",8,"INV",8,"TAK",9,"GET",9,"GRA",9,"X",10
9108 DATA"EXA",10,"REA",10,"SEA",10,"INS",11,"FEE",11,"PUN",11
9110 DATA"PUT",11,"GRO",12,"DIS",12,"BRE",13,"CAL",13,"WAI",13
9112 DATA"LIG",14,"DOU",15,"SET",16,"TUR",16,"DIA",16,"CRA",16
9114 DATA"PUL",16,"PUS",16,"USE",17,"OPE",17,"CUT",17,"PRY",17
9116 DATA"EXT",17,"REF",17,"FIL",17,"HEL",18,"?",18,"QUI",19
9118 DATA"MET",20,"STA",20,"DRO",21,"*",0
9202 DATA0,"MET",1,0,"WRI",1,0,"ME",1,0,"SEL",1,0,"COA",1
9204 DATA1,"ROS",2,1,"DES",2,1,"TER",3,1,"BEN",4,1,"STR",4
9206 DATA2,"ROD",5,3,"ROD",5,9,"ROD",5,2,"PIG",6,2,"LIF",7
9208 DATA8,"LIF",7,8,"LEV",7,4,"PUM",8,4,"CAR",8,4,"VAL",9
9210 DATA4,"JOU",10,4,"COT",11,4,"TUB",11,5,"BAT",12
9212 DATA5,"SPE",13,5,"JAR",13,5,"HEA",13,5,"KEY",13
9214 DATA10,"CHA",14,10,"ARR",15,10,"DIA",15,10,"GAU",16
9216 DATA10,"PLA",17,10,"DOO",17,6,"MIR",18,6,"CER",19
9218 DATA6,"TRA",20,7,"CAB",21,7,"DRA",21,7,"FIL",22
9220 DATA7,"SCH",23,9,"ENG",24,9,"REA",25,9,"CRY",26
9222 DATA9,"FIG",26,1,"AIR",27,3,"AIR",27,-1,"*",0
9302 DATA"A gas mantle gutters; for a moment the shadows lean."
9304 DATA"Somewhere above, a bedframe creaks in slow rhythm."
9306 DATA"The pipes knock three times, then once."
9308 DATA"Far off, a woman's voice recites a list of dosages."
9310 DATA"Your wrist itches under the meter's strap."
9312 DATA"You smell salt water, and something worse beneath it."
9314 DATA"Below the floor a vast engine hums, patient."
9316 DATA"You catch yourself mouthing a number. You stop."
9402 DATA1,8,13,19,23,30,41
9412 DATA"ST. JUDE'S - GALVANIC RECORD","CARD 01 : OBSERVATION"
9414 DATA"CYCLE 4117   WARD IX   02:14"
9415 DATA"SUBJ. AMBULATORY. AFFECT CALM,"
9416 DATA"PURPOSEFUL. CARRIES LEDGER."
9417 DATA"LEDGER PERMITTED. DO NOT CORRECT."
9418 DATA"ACTION: UNSEAL AIRLOCK EAST."
9422 DATA"CARD 02 : GASTRIC FLUSH","LAVAGE 03:00 NIGHTLY. SALINE 4 PT."
9424 DATA"SUBJ. RESISTS. ASKS FOR LEDGER."
9425 DATA"LEDGER GIVEN. SUBJ. SETTLES."
9426 DATA"ACTION: STEAM TO LIFT, WARD IX."
9432 DATA"CARD 03 : LOBOTOMY","TRANSORBITAL LEUCOTOMY, LEFT. X3."
9434 DATA"SAMPLE 1-B TO CARBOLIC STORE.","RECALL DEFICIT: TOTAL."
9436 DATA"RE-SEED FROM ROUTINE 'RESIDENT'.","ACTION: NONE."
9442 DATA"CARD 04 : MASTER OVERRIDE","AUTHORITY INSUFFICIENT HERE."
9444 DATA"PRESENT AT ENGINE READER,","WARD IX, SUB-LEVEL."
9452 DATA"GALVANIC ENGINE: DIAGNOSTIC OVERRIDE","REQUESTED BY: DR. @"
9454 DATA"CONSULTING DUTY ROSTER . . .","NO RESIDENT ON DUTY."
9456 DATA"NO RESIDENT HAS EVER BEEN ON DUTY.","STAFF FILE: NOT FOUND."
9458 DATA"OVERRIDE  *** REJECTED ***"
9462 DATA"SUBJECT 0001  'PATIENT ZERO'"
9463 DATA"LONGEST HELD. CYCLE 4117 ENDS."
9464 DATA"SELF-DESIGNATION: DR. @","STIMULUS ROUTINE: 'RESIDENT'"
9466 DATA" MEDICAL COLLEGE ......... SYNTH."
9468 DATA" LETTER OF APPOINTMENT ... SYNTH."
9470 DATA" CARRIAGE ARRIVAL 02:14 .. SYNTH."
9472 DATA" LEDGER, INSTRUMENTS ..... SYNTH."
9474 DATA" CLINICAL AUTHORITY ...... SYNTH."
9476 DATA"DELIVERY: CRANIAL + WRIST PORTS"
9478 DATA"ACTION: RECLAIM. CLOSE. RESEED."
