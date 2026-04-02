MODULE ReinigungStation
    PROC Movetoclean1()
        VAR num retrying:=1;

        IF (do_wz_homezone=1) THEN
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ Offs(pfilter,0,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean1,-45,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean1,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pclean1,vslow,fine,t_spritzkopf\WObj:=wobj0;
            WaitRob\InPos;
        ELSEIF do_cleanhome=1 THEN
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean1,-45,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean1,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pclean1,vslow,fine,t_spritzkopf\WObj:=wobj0;
            WaitRob\InPos;
        ELSE
            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";
        ENDIF


    ENDPROC



    PROC Movetoclean2()
        IF (do_wz_homezone=1) THEN
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ Offs(pfilter,0,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean2,-25,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean2,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pclean2,vslow,fine,t_spritzkopf\WObj:=wobj0;
            WaitRob\InPos;
        ELSEIF (do_cleanhome=1) THEN
            MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean2,-25,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean2,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pclean2,vslow,fine,t_spritzkopf\WObj:=wobj0;
            WaitRob\InPos;
        ELSE
            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";
        ENDIF
    ENDPROC




    PROC Movetoclean3()
        IF (do_cleanhome=1) THEN
            !MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean3,-50,0,60),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean3,0,0,60),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pclean3,vslow,fine,t_spritzkopf\WObj:=wobj0;
        ELSEIF do_wz_homezone=1 THEN
            MOVEJ phomemtp1,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEJ Offs(pfilter,0,0,50),vslow,z50,t_spritzkopf\WObj:=wobj0;
            !MOVEL pcleanhome,vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean3,-50,0,60),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean3,0,0,60),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pclean3,vslow,fine,t_spritzkopf\WObj:=wobj0;
        ELSE
            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";
        ENDIF

    ENDPROC


    PROC Movetoclean4()

        IF (do_cleanhome=1) THEN
            MOVEL Offs(pclean3,-75,-50,60),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pfilter,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pfilter,vslow,fine,t_spritzkopf\WObj:=wobj0;
        ELSE
            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";
        ENDIF
    ENDPROC



    PROC Movefromcleaning()
        VAR robtarget ptarget;
        IF (do_clean1=1) THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=358;
            Movel ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z5,t_spritzkopf\WObj:=wobj0;
        ELSEIF (do_clean2=1) THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=358;
            Movel ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z5,t_spritzkopf\WObj:=wobj0;
        ELSEIF (do_clean3=1) THEN
            ptarget:=CRobT(\Tool:=t_spritzkopf);
            ptarget.trans.z:=300;
            Movel ptarget,vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean3,-50,0,60),vslow,z50,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z5,t_spritzkopf\WObj:=wobj0;
        ELSEIF (do_filter=1) THEN
            MOVEL Offs(pfilter,0,0,50),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL Offs(pclean3,-75,-50,60),vslow,z5,t_spritzkopf\WObj:=wobj0;
            MOVEL pcleanhome,vslow,z5,t_spritzkopf\WObj:=wobj0;
        ELSE

            SendErrorState err_homepos_fault;
            TPWrite "Roboter nicht in Homepos";

        ENDIF


    ENDPROC
ENDMODULE