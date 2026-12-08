Table 60001 "PTE KPI Line"
{
    Caption = 'KPI Line';

    fields
    {
        field(1; "KPI Code"; Code[10])
        {
            Caption = 'Primairy Key';
            TableRelation = "PTE KPI Header";
        }
        field(5; "Line No."; Integer)
        {
        }
        field(7; Description; Text[100])
        {
            Caption = 'Omschrijving';
        }
        field(8; "Value 1"; Text[100])
        {
            CaptionClass = GetCaption(1);
        }
        field(9; "Value 2"; Text[100])
        {
            CaptionClass = GetCaption(2);
        }
        field(12; "Value 3"; Text[100])
        {
            CaptionClass = GetCaption(3);
        }
        field(14; "Value 4"; Text[100])
        {
            CaptionClass = GetCaption(4);
        }
        field(20; "Value 5"; Text[100])
        {
            CaptionClass = GetCaption(5);
        }
        field(30; "Value 6"; Text[100])
        {
            CaptionClass = GetCaption(6);
        }
        field(31; "Value 7"; Text[100])
        {
            CaptionClass = GetCaption(7);
        }
        field(40; "Value 8"; Text[100])
        {
            CaptionClass = GetCaption(8);
        }
        field(41; "Value 9"; Text[100])
        {
            CaptionClass = GetCaption(9);
        }
        field(42; "Value 10"; Text[100])
        {
            CaptionClass = GetCaption(10);
        }
        field(43; "Value 11"; Text[100])
        {
            CaptionClass = GetCaption(11);
        }
        field(44; "Value 12"; Text[100])
        {
            CaptionClass = GetCaption(12);
        }
        field(45; "Value 13"; Text[100])
        {
            CaptionClass = GetCaption(13);
        }
        field(46; "Sorting 1"; Decimal)
        {
        }
        field(50000; "Value 14"; Text[100])
        {
            CaptionClass = GetCaption(14);
        }
        field(50001; "Value 15"; Text[100])
        {
            CaptionClass = GetCaption(15);
        }
        field(50002; "Value 16"; Text[100])
        {
            CaptionClass = GetCaption(16);
        }
        field(50003; "Value 17"; Text[100])
        {
            CaptionClass = GetCaption(17);
        }
        field(50004; "Value 18"; Text[100])
        {
            CaptionClass = GetCaption(18);
        }
        field(50005; "Value 19"; Text[100])
        {
            CaptionClass = GetCaption(19);
        }
        field(50006; "Value 20"; Text[100])
        {
            CaptionClass = GetCaption(20);
        }
        field(50007; "Value 21"; Text[100])
        {
            CaptionClass = GetCaption(21);
        }
        field(50008; "Value 22"; Text[100])
        {
            CaptionClass = GetCaption(22);
        }
        field(50100; "Display Type"; Text[30])
        {
        }
        field(50109; "Color Value 0"; Code[10])
        {
        }
        field(50110; "Color Value 1"; Code[10])
        {
        }
        field(50111; "Color Value 2"; Code[10])
        {
        }
        field(50112; "Color Value 3"; Code[10])
        {
        }
        field(50113; "Color Value 4"; Code[10])
        {
        }
        field(50114; "Color Value 5"; Code[10])
        {
        }
        field(50115; "Color Value 6"; Code[10])
        {
        }
        field(50117; "Color Value 7"; Code[10])
        {
        }
        field(50118; "Color Value 8"; Code[10])
        {
        }
        field(50119; "Color Value 9"; Code[10])
        {
        }
        field(50120; "Color Value 10"; Code[10])
        {
        }
        field(50121; "Color Value 11"; Code[10])
        {
        }
        field(50122; "Color Value 12"; Code[10])
        {
        }
        field(50123; Bold; Boolean)
        {
        }
        field(50124; "Color Value 13"; Code[10])
        {
        }
        field(50125; "Color Value 14"; Code[10])
        {
        }
        field(50126; "Color Value 15"; Code[10])
        {
        }
        field(50127; "Color Value 16"; Code[10])
        {
        }
        field(50128; "Color Value 17"; Code[10])
        {
        }
        field(50129; "Color Value 18"; Code[10])
        {
        }
        field(50130; Hyperlink; Text[250])
        {
        }
        field(50131; "Color Value 19"; Code[10])
        {
        }
        field(50139; "Align 0"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50140; "Align 1"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50141; "Align 2"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50142; "Align 3"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50143; "Align 4"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50144; "Align 5"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50145; "Align 6"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50146; "Align 7"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50147; "Align 8"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50148; "Align 9"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50149; "Align 10"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50150; "Align 11"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50151; "Align 12"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50152; "Align 13"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50153; "Align 14"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50154; "Align 15"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50155; "Align 16"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50156; "Align 17"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50157; "Align 18"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50158; "Align 19"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50159; "Align 20"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50160; "Align 21"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50161; "Align 22"; Option)
        {
            OptionMembers = Center,Left,Right;
        }
        field(50162; "Color Value 20"; Code[10])
        {
        }
        field(50163; "Color Value 21"; Code[10])
        {
        }
        field(50164; "Color Value 22"; Code[10])
        {
        }
    }

    keys
    {
        key(Key1; "KPI Code", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Sorting 1")
        {
        }
    }

    fieldgroups
    {
    }


    procedure SetDefaultColors()
    begin
        if "Color Value 1" = '' then
            "Color Value 1" := '"#FFFFFF"';
        if "Color Value 2" = '' then
            "Color Value 2" := '"#FFFFFF"';
        if "Color Value 3" = '' then
            "Color Value 3" := '"#FFFFFF"';
        if "Color Value 4" = '' then
            "Color Value 4" := '"#FFFFFF"';
        if "Color Value 5" = '' then
            "Color Value 5" := '"#FFFFFF"';
        if "Color Value 6" = '' then
            "Color Value 6" := '"#FFFFFF"';
        if "Color Value 7" = '' then
            "Color Value 7" := '"#FFFFFF"';
        if "Color Value 8" = '' then
            "Color Value 8" := '"#FFFFFF"';
        if "Color Value 9" = '' then
            "Color Value 9" := '"#FFFFFF"';
        if "Color Value 10" = '' then
            "Color Value 10" := '"#FFFFFF"';
        if "Color Value 11" = '' then
            "Color Value 11" := '"#FFFFFF"';
        if "Color Value 12" = '' then
            "Color Value 12" := '"#FFFFFF"';
        if "Color Value 13" = '' then
            "Color Value 13" := '"#FFFFFF"';
    end;


    procedure SetBlankZero()
    begin
        if "Value 1" = '0' then
            "Value 1" := ' ';
        if "Value 2" = '0' then
            "Value 2" := ' ';
        if "Value 3" = '0' then
            "Value 3" := ' ';
        if "Value 4" = '0' then
            "Value 4" := ' ';
        if "Value 5" = '0' then
            "Value 5" := ' ';
        if "Value 6" = '0' then
            "Value 6" := ' ';
        if "Value 7" = '0' then
            "Value 7" := ' ';
        if "Value 8" = '0' then
            "Value 8" := ' ';
        if "Value 9" = '0' then
            "Value 9" := ' ';
        if "Value 10" = '0' then
            "Value 10" := ' ';
        if "Value 11" = '0' then
            "Value 11" := ' ';
        if "Value 12" = '0' then
            "Value 12" := ' ';
        if "Value 13" = '0' then
            "Value 13" := ' ';

        if "Value 1" = '' then
            "Value 1" := ' ';
        if "Value 2" = '' then
            "Value 2" := ' ';
        if "Value 3" = '' then
            "Value 3" := ' ';
        if "Value 4" = '' then
            "Value 4" := ' ';
        if "Value 5" = '' then
            "Value 5" := ' ';
        if "Value 6" = '' then
            "Value 6" := ' ';
        if "Value 7" = '' then
            "Value 7" := ' ';
        if "Value 8" = '' then
            "Value 8" := ' ';
        if "Value 9" = '' then
            "Value 9" := ' ';
        if "Value 10" = '' then
            "Value 10" := ' ';
        if "Value 11" = '' then
            "Value 11" := ' ';
        if "Value 12" = '' then
            "Value 12" := ' ';
        if "Value 13" = '' then
            "Value 13" := ' ';
    end;


    procedure GetCaption(Column: Integer): Text[30]
    var
        KPI: Record "PTE KPI Header";
    begin
        if KPI.Get("KPI Code") then
            case Column of
                1:
                    exit('3,' + KPI."Kolom 1");
                2:
                    exit('3,' + KPI."Kolom 2");
                3:
                    exit('3,' + KPI."Kolom 3");
                4:
                    exit('3,' + KPI."Kolom 4");
                5:
                    exit('3,' + KPI."Kolom 5");
                6:
                    exit('3,' + KPI."Kolom 6");
                7:
                    exit('3,' + KPI."Kolom 7");
                8:
                    exit('3,' + KPI."Kolom 8");
                9:
                    exit('3,' + KPI."Kolom 9");
                10:
                    exit('3,' + KPI."Kolom 10");
                11:
                    exit('3,' + KPI."Kolom 11");
                12:
                    exit('3,' + KPI."Kolom 12");
                13:
                    exit('3,' + KPI."Kolom 13");
                14:
                    exit('3,' + KPI."Kolom 14");
                15:
                    exit('3,' + KPI."Kolom 15");
                16:
                    exit('3,' + KPI."Kolom 16");
                17:
                    exit('3,' + KPI."Kolom 17");
                18:
                    exit('3,' + KPI."Kolom 18");
                19:
                    exit('3,' + KPI."Kolom 19");
                20:
                    exit('3,' + KPI."Kolom 20");
                21:
                    exit('3,' + KPI."Kolom 21");
                22:
                    exit('3,' + KPI."Kolom 22");
            end;
    end;
}

