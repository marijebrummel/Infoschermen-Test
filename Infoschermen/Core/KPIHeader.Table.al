Table 60000 "PTE KPI Header"
{
    Caption = 'KPI';
    DrillDownPageID = "PTE KPI List";
    LookupPageID = "PTE KPI List";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Primairy Key';
        }
        field(2; Description; Text[250])
        {
            Caption = 'Omschrijving';
        }
        field(3; "Codeunit ID"; Integer)
        {
        }
        field(4; "Resp. Center"; Code[10])
        {
        }
        field(8; Services; Option)
        {
            OptionMembers = Normal,Exclude,Only;
        }
        field(20; Frequence; Option)
        {
            OptionMembers = " ",Week,Day,Month,"Ad Hoc";
        }
        field(21; Monday; Boolean)
        {
        }
        field(50000; "Test E-mail"; Text[250])
        {
        }
        field(50001; "E-Mail"; Text[250])
        {
        }
        field(50002; "Notification Code"; Code[10])
        {
            // TableRelation = "Notification Code";
        }
        field(50003; "Language Code"; Code[10])
        {
            TableRelation = Language;
        }
        field(50041; Tuesday; Boolean)
        {
        }
        field(50042; Wednesday; Boolean)
        {
        }
        field(50043; Thursday; Boolean)
        {
        }
        field(50044; Friday; Boolean)
        {
        }
        field(50045; Saturday; Boolean)
        {
        }
        field(50046; Sunday; Boolean)
        {
        }
        field(50050; Email; Text[250])
        {
        }
        field(50051; "Kolom 1"; Text[30])
        {
        }
        field(50052; "Kolom 2"; Text[30])
        {
        }
        field(50053; "Kolom 3"; Text[30])
        {
        }
        field(50054; "Kolom 4"; Text[30])
        {
        }
        field(50055; "Kolom 5"; Text[30])
        {
        }
        field(50056; "Kolom 6"; Text[30])
        {
        }
        field(50057; "Kolom 7"; Text[30])
        {
        }
        field(50058; "Kolom 8"; Text[30])
        {
        }
        field(50059; "Kolom 9"; Text[30])
        {
        }
        field(50060; "Kolom 10"; Text[30])
        {
        }
        field(50061; "Kolom 11"; Text[30])
        {
        }
        field(50062; "Kolom 12"; Text[30])
        {
        }
        field(50063; "Kolom 13"; Text[30])
        {
        }
        field(50064; "Kolom 14"; Text[30])
        {
        }
        field(50065; "Kolom 15"; Text[30])
        {
        }
        field(50066; "Kolom 16"; Text[30])
        {
        }
        field(50067; "Kolom 17"; Text[30])
        {
        }
        field(50068; "Kolom 18"; Text[30])
        {
        }
        field(50069; "Kolom 19"; Text[30])
        {
        }
        field(50070; Sorting; Option)
        {
            OptionCaption = 'Line No.,Sorting 1';
            OptionMembers = "Line No.","Sorting 1";
        }
        field(50071; "Descending"; Boolean)
        {
        }
        field(50072; "Use Description"; Boolean)
        {
            Caption = 'Gebruik Omschrijving';
        }
        field(50073; Test; Boolean)
        {
        }
        field(50074; "Trip Type"; Option)
        {
            OptionMembers = " ",Limburg,Weekritten,Groningen,Deventer,Charters,Buitenland;
        }
        field(50075; "Filter Code 1"; Code[20])
        {
            // TableRelation = "PTE KPI Analysis";
            //This property is currently not supported
            //TestTableRelation = false;
            // ValidateTableRelation = false;
        }
        field(50076; "Planning Code"; Code[10])
        {
            // TableRelation = "Planning Code";
        }
        field(50077; "Filter Code 2"; Code[20])
        {
        }
        field(50078; Company; Text[30])
        {
            TableRelation = Company;
        }
        field(50079; Stylesheet; Text[30])
        {
        }
        field(50080; Refreshrate; Integer)
        {
            BlankZero = true;
        }
        field(50081; "Kolom 20"; Text[30])
        {
        }
        field(50082; "Kolom 21"; Text[30])
        {
        }
        field(50083; "Kolom 22"; Text[30])
        {
        }
        field(50090; Subject; Text[30])
        {
        }
        field(50091; Sender; Text[30])
        {
        }
        field(50100; Protected; Boolean)
        {
        }
        field(50101; "Show in List"; Boolean)
        {
        }
        field(50110; Explanation; Text[250])
        {
        }
        field(50120; Attachment; Text[250])
        {
        }
        field(50150; "IT Message"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Filter Code 1")
        {
        }
    }

    fieldgroups
    {
    }


    procedure SendTest()
    var
        JobQueueEntry: Record "Job Queue Entry";
        KPIMailMgt: Codeunit "PTE KPI Mail Mgt";
    begin
        KPIMailMgt.Run(JobQueueEntry);
    end;


    procedure GenerateValues()
    var
        StartDateTime: DateTime;
    begin
        StartDateTime := CurrentDatetime;
        Codeunit.Run("Codeunit ID", Rec);
    end;


    procedure SendEmail()
    var
        KPIMailMgt: Codeunit "PTE KPI Mail Mgt";
    begin
        KPIMailMgt.SendEmail(Rec);
    end;


    procedure DeleteLines()
    var
        KPILine: Record "PTE KPI Line";
    begin
        KPILine.SetRange("KPI Code", Code);
        KPILine.DeleteAll;
    end;
}

