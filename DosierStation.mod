MODULE DosierStation
    !Distanz vom MTP1/MTP2  Unterkante
    CONST num psafeabstand:=180;

    PROC Movetomtp1_24(num target)
        VAR robtarget ptarget;
        VAR robtarget pactual;
        VAR num pzhohe;
        VAR num pztiefe;

        MoveL pmtp1barcode,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        !        !reached the pos signal
        !        SETDO do_handshake_1,1;
        WaitDI di_handshake_1,1;
        IF target<=6 THEN
            MoveL phomemtp1,vslow,fine,t_spritzkopf;
            ptarget:=GetRackPosition(target,2,3,px1mtp1_24,px2mtp1_24,py1mtp1_24);
            MoveL ptarget,vslow,fine,t_spritzkopf;
            pztiefe:=196.5-gi_tief;
            !go deep with the needle
            IF (pztiefe>psafeabstand) THEN
                ptarget.trans.z:=pztiefe;
                MoveL ptarget,vslow,fine,t_spritzkopf;
                pactual:=CRobT(\Tool:=t_spritzkopf);
                TPWrite ""\Pos:=pactual.trans;
            ELSE
                TPWrite "Crash gefahr";
                ptarget.trans.z:=275;
                MoveL ptarget,vslow,z5,t_spritzkopf;
                MoveL phomemtp1,vslow,z5,t_spritzkopf;
                SendErrorState err_undefined_pos;
            ENDIF


        ELSE
            SendErrorState err_undefined_pos;
        ENDIF
    ENDPROC

    PROC Movetomtp2_24(num target)
        VAR robtarget ptarget;
        VAR robtarget pactual;
        VAR num pzhohe;
        VAR num pztiefe;

        MoveL pmtp2barcode,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        !        !reached the pos signal
        !        SETDO do_handshake_1,1;
        WaitDI di_handshake_1,1;
        IF target<=6 THEN
            !!!!If format = 24 or 96 format !96 format is complicated to run
            MoveL phomemtp2,vslow,fine,t_spritzkopf;
            ptarget:=GetRackPosition(target,2,3,px1mtp2_24,px2mtp2_24,py1mtp2_24);
            MoveL ptarget,vslow,fine,t_spritzkopf;
            !hohere Kante ist immer bisschen anders in mtp1 und mtp 2
            pztiefe:=199-gi_tief;
            !go deep with the needle
            IF (pztiefe>psafeabstand) THEN
                ptarget.trans.z:=pztiefe;
                MoveL ptarget,vslow,fine,t_spritzkopf;
                pactual:=CRobT(\Tool:=t_spritzkopf);
                TPWrite ""\Pos:=pactual.trans;
            ELSE
                TPWrite "Crash gefahr";
                ptarget.trans.z:=275;
                MoveL ptarget,vslow,z5,t_spritzkopf;
                MoveL phomemtp1,vslow,z5,t_spritzkopf;
                SendErrorState err_undefined_pos;
            ENDIF

        ELSE
            SendErrorState err_undefined_pos;
        ENDIF
    ENDPROC

    PROC Movetomtp1_96(num target)
        VAR robtarget ptarget;
        VAR robtarget pactual;
        VAR num pzhohe;
        VAR num pztiefe;

        MoveL pmtp1barcode,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        !        !reached the pos signal
        !        SETDO do_handshake_1,1;
        WaitDI di_handshake_1,1;
        IF target<25 THEN
            MoveL phomemtp1,vslow,z5,t_spritzkopf;
            ptarget:=mtp96(pstartmtp1_96,target);
            MoveL Offs(ptarget,0,0,5),vslow,z0,t_spritzkopf;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
            !calculate the height of the mtp casette   
            !!!!191.4 oberekante von mtp 96 format
            pztiefe:=191.4-gi_tief;
            !go deep with the needle
            IF (pztiefe>psafeabstand) THEN
                ptarget.trans.z:=pztiefe;
                MoveL ptarget,vslow,fine,t_spritzkopf;
                pactual:=CRobT(\Tool:=t_spritzkopf);
                TPWrite ""\Pos:=pactual.trans;
            ELSE
                TPWrite "Crash gefahr";
                ptarget.trans.z:=275;
                MoveL ptarget,vslow,z5,t_spritzkopf;
                MoveL phomemtp1,vslow,z5,t_spritzkopf;
                SendErrorState err_undefined_pos;
            ENDIF
        ELSE
            SendErrorState err_undefined_pos;
        ENDIF
    ENDPROC

    PROC Movetomtp2_96(num target)
        VAR robtarget ptarget;
        VAR robtarget pactual;
        VAR num pzhohe;
        VAR num pztiefe;

        MoveL pmtp2barcode,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        !        !reached the pos signal
        !        SETDO do_handshake_1,1;
        WaitDI di_handshake_1,1;
        IF target<25 THEN
            MoveL phomemtp2,vslow,z5,t_spritzkopf;
            ptarget:=mtp96(pstartmtp2_96,target);
             MoveL Offs(ptarget,0,0,5),vslow,z0,t_spritzkopf;
            MOVEL ptarget,vslow,fine,t_spritzkopf;

            !!!!191.4 oberekante von mtp 96 format
            pztiefe:=191.4-gi_tief;
            !go deep with the needle
            IF (pztiefe>psafeabstand) THEN
                ptarget.trans.z:=pztiefe;
                MoveL ptarget,vslow,fine,t_spritzkopf;
                pactual:=CRobT(\Tool:=t_spritzkopf);
                TPWrite ""\Pos:=pactual.trans;
            ELSE
                TPWrite "Crash gefahr";
                ptarget.trans.z:=275;
                MoveL ptarget,vslow,z5,t_spritzkopf;
                MoveL phomemtp1,vslow,z5,t_spritzkopf;
                SendErrorState err_undefined_pos;
            ENDIF

        ELSE
            SendErrorState err_undefined_pos;
        ENDIF
    ENDPROC


    PROC Movefrommtp1()
        VAR robtarget ptarget;

        IF do_wz_mtp1=1 THEN
            !reached the pos signal reset
            SETDO do_handshake_1,0;
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=275;
            MoveL ptarget,vslow,z5,t_spritzkopf;
            MoveL phomemtp1,vslow,z5,t_spritzkopf;
            MOVEJ phome,vslow,z50,t_spritzkopf\WObj:=wobj0;

        ELSE
            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";

        ENDIF
    ENDPROC

    PROC Movefrommtp2()
        VAR robtarget ptarget;
        IF do_wz_mtp2=1 THEN
            !reached the pos signal reset
            SETDO do_handshake_1,0;
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=275;
            MoveL ptarget,vslow,z5,t_spritzkopf;
            MoveL phomemtp2,vslow,z5,t_spritzkopf;
            MOVEJ phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSE
            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";
        ENDIF
    ENDPROC


    PROC movetomtp1_barcode()
        MoveL pmtp1barcode,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        !reached the pos signal
        SETDO do_handshake_1,1;

    ENDPROC

    PROC movetomtp2_barcode()
        MoveL pmtp2barcode,vslow,fine,t_spritzkopf;
        Waittime 0.5;
        !reached the pos signal
        SETDO do_handshake_1,1;

    ENDPROC

    PROC movefrommtp1_barcode()
        SETDO do_handshake_1,0;
        MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
    ENDPROC

    PROC movefrommtp2_barcode()
        SETDO do_handshake_1,0;
        MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
    ENDPROC


    !    PROC Movetomtp2_96(num target)
    !        VAR robtarget ptarget;
    !        VAR num x;
    !        VAR num y;
    !        VAR num set;
    !        VAR num offset:=9.0;
    !        !! we are taking world coordinate hence -ve direction has to considered to calculate offset
    !        MoveL phomemtp2,vslow,z5,t_spritzkopf;
    !        set:=target DIV 4;
    !        !! set no to calculate x and y direc 
    !        ptarget:=pstartmtp2_96;
    !        IF (set=0 OR target=4) THEN

    !            !!As its in set 0 the target ranges from 1 to 4
    !            !!! movement within the set to be calculated 
    !            IF target=1 THEN
    !                x:=0;
    !                y:=0;
    !            ELSEIF target=2 THEN
    !                x:=-offset*1;
    !                y:=0;
    !            ELSEIF target=3 THEN
    !                x:=0;
    !                y:=-offset*1;
    !            ELSEIF target=4 THEN
    !                x:=-offset*1;
    !                y:=-offset*1;
    !            ENDIF
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,0),vslow,fine,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !        ELSEIF (set=1 OR target=8) THEN
    !            !! change the start point in y direction
    !            ptarget.trans.y:=ptarget.trans.y+(-offset*4);
    !            IF target=5 THEN
    !                x:=0;
    !                y:=0;
    !            ELSEIF target=6 THEN
    !                x:=-offset*1;
    !                y:=0;
    !            ELSEIF target=7 THEN
    !                x:=0;
    !                y:=-offset*1;
    !            ELSEIF target=8 THEN
    !                x:=-offset*1;
    !                y:=-offset*1;
    !            ENDIF
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,0),vslow,fine,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !        ELSEIF (set=2 OR target=12) THEN
    !            !! change the start point in y direction
    !            ptarget.trans.y:=ptarget.trans.y+(-offset*8);
    !            IF target=9 THEN
    !                x:=0;
    !                y:=0;
    !            ELSEIF target=10 THEN
    !                x:=-offset*1;
    !                y:=0;
    !            ELSEIF target=11 THEN
    !                x:=0;
    !                y:=-offset*1;
    !            ELSEIF target=12 THEN
    !                x:=-offset*1;
    !                y:=-offset*1;
    !            ENDIF
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,0),vslow,fine,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !        ELSEIF (set=3 OR target=16) THEN
    !            !change the start point in x direction
    !            ptarget.trans.x:=ptarget.trans.x+(-offset*4);
    !            IF target=13 THEN
    !                x:=0;
    !                y:=0;
    !            ELSEIF target=14 THEN
    !                x:=-offset*1;
    !                y:=0;
    !            ELSEIF target=15 THEN
    !                x:=0;
    !                y:=-offset*1;
    !            ELSEIF target=16 THEN
    !                x:=-offset*1;
    !                y:=-offset*1;
    !            ENDIF
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,0),vslow,fine,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !        ELSEIF set=4 OR target=20 THEN
    !            !adjust the start point in x and in y direction
    !            ptarget.trans.x:=ptarget.trans.x+(-offset*4);
    !            ptarget.trans.y:=ptarget.trans.y+(-offset*4);
    !            IF target=17 THEN
    !                x:=0;
    !                y:=0;
    !            ELSEIF target=18 THEN
    !                x:=-offset*1;
    !                y:=0;
    !            ELSEIF target=19 THEN
    !                x:=0;
    !                y:=-offset*1;
    !            ELSEIF target=20 THEN
    !                x:=-offset*1;
    !                y:=-offset*1;
    !            ENDIF
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,0),vslow,fine,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !        ELSEIF (set=5 OR target=24) THEN
    !            !adjust the start point in x and in y direction
    !            ptarget.trans.x:=ptarget.trans.x+(-offset*4);
    !            ptarget.trans.y:=ptarget.trans.y+(-offset*8);
    !            IF target=21 THEN
    !                x:=0;
    !                y:=0;
    !            ELSEIF target=22 THEN
    !                x:=-offset*1;
    !                y:=0;
    !            ELSEIF target=23 THEN
    !                x:=0;
    !                y:=-offset*1;
    !            ELSEIF target=24 THEN
    !                x:=-offset*1;
    !                y:=-offset*1;
    !            ENDIF
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,0),vslow,fine,t_spritzkopf;
    !            MOVEL offs(ptarget,x,y,25),vslow,z5,t_spritzkopf;
    !        ENDIF
    !    ENDPROC

    PROC Movetomtp2_96test(num target)
        VAR robtarget ptarget;
        VAR robtarget pactual;
        VAR num pzhohe;
        VAR num pztiefe;


        IF target<25 THEN
            MoveL phomemtp2,vslow,z5,t_spritzkopf;
            ptarget:=mtp96(pstartmtp2_96,target);
            MoveL Offs(ptarget,0,0,5),vslow,z0,t_spritzkopf;
            MOVEL ptarget,vslow,fine,t_spritzkopf;
            Waittime 2;
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=275;
            MoveL ptarget,vslow,z5,t_spritzkopf;
            MoveL phomemtp2,vslow,z5,t_spritzkopf;


        ENDIF
    ENDPROC


ENDMODULE