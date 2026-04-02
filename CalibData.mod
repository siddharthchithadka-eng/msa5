MODULE CalibData


    !*****************************************************
    !Procedure Name: Move_home
    !Version:     1.2
    !Description: - move the robot to the home position
    !Date:        - 20.01.2021
    !Author:      - Siddharth Chithadka
    !*****************************************************

    VAR wzstationary wz_homezone;
    VAR wzstationary wz_inputrack;
    VAR wzstationary wz_mtp_1;
    VAR wzstationary wz_mtp_2;
    VAR wzstationary wz_clean1;
    VAR wzstationary wz_clean2;
    VAR wzstationary wz_clean3;
    VAR wzstationary wz_filter;
    VAR wzstationary wz_cleanhome;


    PROC a_home()
        VAR robtarget ptarget;
        EnableWorldZones;
        IF do_wz_homezone=1 THEN
            MOVEJ phome,vslow,z50,t_spritzkopf\WObj:=wobj0;

        ELSEIF do_wz_aufnahme=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ! its a safe distance to go out
            ptarget.trans.z:=75;
            MoveL ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomeaufnahme,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_wz_mtp1=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ! its a safe distance to go out
            ptarget.trans.z:=275;
            MoveL ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_wz_mtp2=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ! its a safe distance to go out
            ptarget.trans.z:=275;
            MoveL ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomemtp2,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_clean1=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=358;
            ! MOVEL Offs(pclean1,0,0,25),vslow,z5,t_spritzkopf\WObj:=wobj0;
            Movel ptarget,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ Offs(pfilter,0,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_clean2=1 THEN
            !  MOVEL Offs(pclean2,0,0,25),vslow,z5,t_spritzkopf\WObj:=wobj0;
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=358;
            ! MOVEL Offs(pclean1,0,0,25),vslow,z5,t_spritzkopf\WObj:=wobj0;
            Movel ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ Offs(pfilter,0,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_clean3=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=358;
            Movel ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean3,-50,0,120),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ Offs(pfilter,0,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_filter=1 THEN
            MOVEJ Offs(pfilter,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_cleanhome=1 THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=358;
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ Offs(pfilter,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL phome,vslow,z50,t_spritzkopf\WObj:=wobj0;

        ELSE
            TPWrite "Unbekannter Position - Ruf GET/AI -Techniker an";
        ENDIF
        !                IF OPMODE()=OP_MAN_PROG THEN
        !                    MoveJ phome,v100,fine,t_spritzkopf;

        !                ENDIF
    ENDPROC

    PROC EnableWorldZones()

        !Weltzonen Formdaten anlegen, shapedata, in dieser datei wird die Form der Weltzone gespeichert, wird beschrieben durch Befehl WZBoxDef und benötigt zwei Pos Variablen
        VAR shapedata sh_homezone;
        VAR shapedata sh_input;
        VAR shapedata sh_mtp1;
        VAR shapedata sh_mtp2;
        VAR shapedata sh_clean1;
        VAR shapedata sh_clean2;
        VAR shapedata sh_clean3;
        VAR shapedata sh_filter;
        VAR shapedata sh_cleanhome;

        IF do_wzenable=0 THEN
            !Box, um eine POS
            !KUGEL, um eine POS
            WZSphDef\Inside,sh_homezone,pHome.trans,100;
            WZSphDef\Inside,sh_clean1,pclean1.trans,25;
            WZSphDef\Inside,sh_clean2,pclean2.trans,25;
            WZSphDef\Inside,sh_filter,pfilter.trans,100;
            WZSphDef\Inside,sh_cleanhome,pcleanhome.trans,100;
            WZBoxDef\Inside,sh_mtp1,[110,-335,80],[495,-535,415];
            WZBoxDef\Inside,sh_mtp2,[-410,-360,80],[-100,-565,415];
            WZBoxDef\Inside,sh_clean3,[530,-235,230],[675,-114,360];
            !aufnahme station
            WZBoxDef\Inside,sh_input,[-5,-850,-20],[86,-455,305];
            !!Verknüpfen der Wordlzones mit den dazugehörigen Volumenkörpern (shapedata) und Ausgangssignalen, 
            WZDOSet\Stat,wz_homezone\Inside,sh_homezone,do_wz_homezone,1;
            WZDOSet\Stat,wz_mtp_1\Inside,sh_mtp1,do_wz_mtp1,1;
            WZDOSet\Stat,wz_mtp_2\Inside,sh_mtp2,do_wz_mtp2,1;
            WZDOSet\Stat,wz_inputrack\Inside,sh_input,do_wz_aufnahme,1;
            WZDOSet\Stat,wz_clean1\Inside,sh_clean1,do_clean1,1;
            WZDOSet\Stat,wz_clean2\Inside,sh_clean2,do_clean2,1;
            WZDOSet\Stat,wz_clean3\Inside,sh_clean3,do_clean3,1;
            WZDOSet\Stat,wz_cleanhome\Inside,sh_cleanhome,do_cleanhome,1;
            WZDOSet\Stat,wz_filter\Inside,sh_filter,do_filter,1;
            !Stationary zones are always active
            AccSet 25,25;
            SetDO do_wzenable,1;
        ENDIF
    ENDPROC


    PROC move_to_service()
        a_home;
        !service position is the same as aufnahmecode 3 read position
        MoveL phomeaufnahme,vslow,z5,t_spritzkopf;
        MoveL paufnahmebarcode3,vslow,fine,t_spritzkopf;
    ENDPROC
ENDMODULE