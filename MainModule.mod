MODULE MainModule


    !***********************************************************
    !
    ! Modul:  Mainmodule
    ! Autor:   Siddharth Chithadka\Lars Forstmann 
    ! Version:  1.0
    ! Date:     18.01.2021
    !***********************************************************

    LOCAL VAR num jobid;
    LOCAL VAR num jobmodule;

    LOCAL CONST num aufnahme:=1;
    LOCAL CONST num dosiertstation_1:=2;
    LOCAL CONST num dosiertstation_2:=3;
    LOCAL CONST num cleaningstation:=4;
    LOCAL CONST num aufnahme_barcode:=5;
    LOCAL CONST num mtp1_barcode:=6;
    LOCAL CONST num mtp2_barcode:=7;
    LOCAL CONST num service_pos:=8;
    VAR bool init:=FALSE;

    LOCAL VAR num formatid:=0;

    LOCAL VAR num targetno;

    PROC main()

        Init_robot;
        pre_command;
        !Test gi_job_id, gi_module_id, gi_pos_id to start a procedure
        TEST gi_job
        CASE 1:
            a_home;
        CASE 2:
            !MOVE TO
            TEST gi_module

            CASE aufnahme:
                IF gi_format=1 THEN
                    Movetoaufnahme1 gi_target;
                ELSEIF gi_format=2 THEN
                    Movetoaufnahme2 gi_target;
                ELSEIF gi_format=3 THEN
                    Movetoaufnahme3 gi_target;

                ELSE
                    SendErrorState err_wrong_format;
                ENDIF
            CASE dosiertstation_1:
                IF gi_format=24 THEN
                    Movetomtp1_24 gi_target;
                ELSEIF gi_format=96 THEN
                    Movetomtp1_96 gi_target;
                ELSE
                    SendErrorState err_wrong_format;
                ENDIF
            CASE dosiertstation_2:
                IF gi_format=24 THEN
                    Movetomtp2_24 gi_target;
                ELSEIF gi_format=96 THEN
                    Movetomtp2_96 gi_target;
                ELSE
                    SendErrorState err_wrong_format;
                ENDIF

            CASE cleaningstation:
                IF gi_target=1 THEN
                    Movetoclean1;
                ELSEIF gi_target=2 THEN
                    Movetoclean2;
                ELSEIF gi_target=3 THEN
                    Movetoclean3;
                ELSEIF gi_target=4 THEN
                    Movetoclean4;
                ELSE
                    SendErrorState err_undefined_pos;
                ENDIF
            CASE aufnahme_barcode:
                IF gi_format=1 THEN
                    Movetoaufnahmecode1;
                ELSEIF gi_format=2 THEN
                    Movetoaufnahmecode2;
                ELSEIF gi_format=3 THEN
                    Movetoaufnahmecode3;
                ENDIF
            CASE mtp1_barcode:
                movetomtp1_barcode;
            CASE mtp2_barcode:
                movetomtp2_barcode;
            CASE service_pos:
                move_to_service;
            DEFAULT:
                SendErrorState err_wrong_module;
            ENDTEST

        CASE 3:

            !Move from
            TEST gi_module

            CASE aufnahme:

                Movefromaufnahme;


            CASE dosiertstation_1:
                Movefrommtp1;
            CASE dosiertstation_2:
                Movefrommtp2;
            CASE cleaningstation:
                Movefromcleaning;
            CASE aufnahme_barcode:
                Movefromaufnahmecode;
            CASE mtp1_barcode:
                movefrommtp1_barcode;
            CASE mtp2_barcode:
                movefrommtp2_barcode;
            DEFAULT:
                SendErrorState err_wrong_module;
            ENDTEST

        CASE 11:
        !substrat tanz Prozedur
            Movetolowerpos;
        CASE 12:
         !substrat tanz Prozedur
            Movetoupperpos;
        DEFAULT:
            SendErrorState err_wrong_job;

        ENDTEST
        !Post process
        set_state ok;

    ENDPROC

    PROC a_test()
        VAR num i;
        VAR robtarget ptarget;
        TPErase;
        EnableWorldZones;
        i:=1;
!        Movetoclean1;
!        Movefromcleaning;
!        Movetoclean2;
        !        i:=2;
        !        ConfL\Off;
        !        movetomtp2_barcode;
        !        movefrommtp2_barcode;
        !         movetomtp1_barcode;
        !         movefrommtp1_barcode;
        !        WHILE i<25 DO
        !            Movetoaufnahme3 i;
        !            TPWrite "number "\Num:=i;
        !            Movefromaufnahme;

        !            i:=i+2;
        !        ENDWHILE

        !        SETGO go_error_no,0;
                WHILE i<=24 DO
                    ConfL\On;
                    Movetomtp2_96test i;
                    ptarget:=CRobT(\Tool:=t_spritzkopf);
                     i:=i+1;
                    TPWrite "Target number  "\Num:=i;
                ENDWHILE
        !        ! Movetoaufnahme3 12;
        !        !        Movefromaufnahme;
        !        !        Movetomtp1_96 1;
        !        !        Movefrommtp1;

        !        !        WaitTime 5;
        !        Movetoclean1;
        !        Movetoclean2;
        !        Movetoclean3;
        !        Movetoclean4;
        !        a_home
    ENDPROC

ENDMODULE