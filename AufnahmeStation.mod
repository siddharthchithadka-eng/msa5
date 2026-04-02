MODULE AufnahmeStation
    CONST num psafeaufnahme:=-15.5;

    PROC Movetoaufnahme1(num target)
        VAR robtarget ptarget;
        VAR num pztiefe;
        SETDO do_handshake_1,0;
        MOVEL phomeaufnahme,vslow,z5,t_spritzkopf;
        ptarget:=mtp96(pstart_auf1,target);
        MOVEL offs(ptarget,0,0,25),vslow,z5,t_spritzkopf;
        MOVEL ptarget,vslow,fine,t_spritzkopf;
        !20.55 obere Kante von Substratplate
        pztiefe:=20.55-gi_tief;
        IF pztiefe>=psafeaufnahme THEN
            ptarget.trans.z:=pztiefe;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
        ELSE
            TPWrite "Crash gefahr";
            ptarget.trans.z:=20.5;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
            SendErrorState err_undefined_pos;
        ENDIF
    ENDPROC

    PROC Movetoaufnahme2(num target)
        VAR robtarget ptarget;
        VAR num pztiefe;
        MOVEL phomeaufnahme,vslow,z5,t_spritzkopf;
        ptarget:=mtp96(pstart_auf2,target);
        MOVEL offs(ptarget,0,0,25),vslow,z5,t_spritzkopf;
        MOVEL ptarget,vslow,fine,t_spritzkopf;
        !20.55 obere Kante von Substratplate
        pztiefe:=20.55-gi_tief;
        IF pztiefe>=psafeaufnahme THEN
            ptarget.trans.z:=pztiefe;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
        ELSE
            TPWrite "Crash gefahr";
            ptarget.trans.z:=20.5;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
            SendErrorState err_undefined_pos;
        ENDIF
    ENDPROC

    PROC Movetoaufnahme3(num target)
        VAR robtarget ptarget;
        VAR num pztiefe;
      !  MOVEL phomeaufnahme,vslow,z5,t_spritzkopf;
        MOVEL phome ,vslow,z5,t_spritzkopf;
        ptarget:=mtp96(pstart_auf3,target);
        MOVEL offs(ptarget,0,0,10),vslow,z5,t_spritzkopf;
        MOVEL ptarget,vslow,fine,t_spritzkopf;
        !20.55 obere Kante von Substratplate
        pztiefe:=20.55-gi_tief;
        IF pztiefe>=psafeaufnahme THEN
            ptarget.trans.z:=pztiefe;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
        ELSE
            TPWrite "Crash gefahr";
            ptarget.trans.z:=20.5;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
            SendErrorState err_undefined_pos;
        ENDIF
    ENDPROC

    PROC Movefromaufnahme()
        VAR robtarget ptarget;
        IF do_wz_aufnahme=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=75;
            MoveL ptarget,vslow,z5,t_spritzkopf;
            MoveL phomeaufnahme,vslow,z5,t_spritzkopf;
            MOVEJ phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSE
            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";
        ENDIF
    ENDPROC

    PROC Movetoaufnahmecode3()
         MoveL phome,vslow,z5,t_spritzkopf;
        MoveL paufnahmebarcode3,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        SETDO do_handshake_1,1;
    ENDPROC


    PROC Movetoaufnahmecode2()
        MoveL paufnahmebarcode3,vslow,z5,t_spritzkopf;
        MoveL paufnahmebarcode2,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        SETDO do_handshake_1,1;
    ENDPROC

    PROC Movetoaufnahmecode1()
      MoveL phomeaufnahme,vslow,z5,t_spritzkopf;
        MoveL paufnahmebarcode1,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        SETDO do_handshake_1,1;
    ENDPROC



    PROC Movefromaufnahmecode()
        SETDO do_handshake_1,0;
        MoveL paufnahmebarcode2,vslow,z5,t_spritzkopf;
        MOVEL phome,vslow,z5,t_spritzkopf;
    ENDPROC


    !!!!! substrat tanz pos 
    PROC Movetolowerpos()
        VAR robtarget ptarget;
        VAR num pztiefe;
        IF do_wz_aufnahme=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            !20.55 obere Kante von Substratplate
            pztiefe:=20.55-gi_tief;
            IF pztiefe>=psafeaufnahme THEN
                ptarget.trans.z:=pztiefe;
                MOVEL ptarget,vslow,fine,t_spritzkopf;
            ELSE
                TPWrite "Crash gefahr";
                ptarget.trans.z:=20.5;
                MOVEL ptarget,vslow,fine,t_spritzkopf;
                SendErrorState err_undefined_pos;
            ENDIF
        ENDIF
    ENDPROC

    !!!!! substrat tanz pos 
    PROC Movetoupperpos()
        VAR robtarget ptarget;
        VAR num pztiefe;
        IF do_wz_aufnahme=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            !20.55 obere Kante von Substratplate
            pztiefe:=20.55-gi_tief;
            IF pztiefe>=psafeaufnahme THEN
                ptarget.trans.z:=pztiefe;
                MOVEL ptarget,vslow,fine,t_spritzkopf;
            ELSE
                TPWrite "Crash gefahr";
                ptarget.trans.z:=20.5;
                MOVEL ptarget,vslow,fine,t_spritzkopf;
                SendErrorState err_undefined_pos;
            ENDIF
        ENDIF
    ENDPROC

ENDMODULE