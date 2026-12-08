// Table 111201 "PTE KPI Exception Entry"
// {
//     fields
//     {
//         field(1; "Entry No."; Integer)
//         {
//             AutoIncrement = true;
//             Caption = 'Entry No.';
//         }
//         // field(2; "Trip No."; Code[20])
//         // {
//         //     Caption = 'Trip No.';
//         //     Editable = false;
//         //     TableRelation = Trip;
//         // }
//         field(3; "Entry Type"; Option)
//         {
//             Caption = 'Entry Type';
//             Editable = false;
//             OptionMembers = " ",Kilometer,Amount,Comment;
//         }
//         field(4; Description; Text[250])
//         {
//             Caption = 'Description';
//         }
//         field(8; "Analysis Code"; Code[10])
//         {
//             Caption = 'Analysis Code';
//         }
//         field(9; "Execution Date"; Date)
//         {
//             Caption = 'Execution Date';
//         }
//         field(11; "Transport Order No."; Code[20])
//         {
//             Caption = 'Transport Order No.';
//             Editable = false;
//             NotBlank = true;
//         }
//         field(12; "Transport Order Line No."; Integer)
//         {
//             Caption = 'Transport Order Line No.';
//             Editable = false;
//             MaxValue = 1000000;
//         }
//         field(13; "Irr. No."; Integer)
//         {
//             Caption = 'Irr. No.';
//         }
//         field(14; "Leg No."; Integer)
//         {
//             Caption = 'Leg No.';
//             Editable = false;
//         }
//         field(18; Accepted; Boolean)
//         {
//             Caption = 'Accepted';
//         }
//         field(19; "Accepted By"; Code[50])
//         {
//             Caption = 'Accepted By';
//             Editable = false;
//         }
//         field(20; "Accepted At"; DateTime)
//         {
//             Caption = 'Accepted At';
//             Editable = false;
//         }
//         field(30; Value; Decimal)
//         {
//             Caption = 'Value';
//         }
//         field(31; "Min. Value"; Decimal)
//         {
//             Caption = 'Min. Value';
//             Editable = false;
//         }
//         field(32; "Max. Value"; Decimal)
//         {
//             Caption = 'Max. Value';
//             Editable = false;
//         }
//         field(35; "Planned Value"; Decimal)
//         {
//             BlankZero = true;
//             Caption = 'Planned Value';
//             Editable = false;
//         }
//         // field(40; "Truck No."; Code[20])
//         // {
//         //     Caption = 'Truck No.';
//         //     Editable = false;
//         //     TableRelation = Truck;
//         // }
//         // field(41; "Has Truck Change"; Boolean)
//         // {
//         //     CalcFormula = exist("Trip Equipment Change" where("Trip No." = field("Trip No.")));
//         //     Caption = 'Has Truck Change';
//         //     Editable = false;
//         //     FieldClass = FlowField;
//         // }
//         // field(50; "I/V Amount"; Decimal)
//         // {
//         //     BlankZero = true;
//         //     CalcFormula = sum("I/V Entry"."Amount (LCY)" where("Trip No." = field("Trip No.")));
//         //     Caption = 'I/V Amount';
//         //     Editable = false;
//         //     FieldClass = FlowField;
//         // }
//         field(52; Importance; Option)
//         {
//             Caption = 'Importance';
//             OptionCaption = '  ,Low,,,Medium,,,,High';
//             OptionMembers = "  ",Low,,,Medium,,,,High;
//         }
//     }

//     keys
//     {
//         key(Key1; "Entry No.")
//         {
//             Clustered = true;
//         }
//     }

//     fieldgroups
//     {
//     }

//     procedure CreateEntry()
//     begin
//         "Entry No." := 0;
//         Insert;
//     end;


//     procedure UpdateEntry()
//     begin
//         // TestField("Trip No.");
//         TestField("Entry Type");
//         TestField("Analysis Code");
//         TestField("Execution Date");
//         Modify;
//     end;


//     procedure AlreadyExists(): Boolean
//     var
//         KPIExceptionEntry: Record "PTE KPI Exception Entry";
//     begin
//         // SetRange("Trip No.", "Trip No.");
//         SetRange("Entry Type", "Entry Type");
//         if IsEmpty then
//             exit(false);

//         exit(FindFirst);
//     end;


//     procedure AcceptException(HideDialog: Boolean)
//     var
//         AcceptExceptionQst: label 'Accept Exception?';
//     begin
//         if not HideDialog then
//             if not Confirm(AcceptExceptionQst, true) then
//                 exit;

//         Accepted := true;
//         "Accepted By" := UserId;
//         "Accepted At" := CurrentDatetime;
//     end;

// }

