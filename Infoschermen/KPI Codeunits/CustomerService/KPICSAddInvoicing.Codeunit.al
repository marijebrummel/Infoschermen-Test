Codeunit 60010 "PTE KPI | CS Add Invoicing"
{
    TableNo = "PTE KPI Header";

    var
        StartDateWeek: Date;
        EndDateWeek: Date;
        StartDateMonth: Date;
        EndDateMonth: Date;
        MonthName: array[1, 12] of Text[30];

    //        KPICustService: Codeunit "PTE KPI | Customer Service";

    trigger OnRun()
    begin
        StartDateWeek := CalcDate('<-7D+1D-WD1>', WorkDate);
        EndDateWeek := CalcDate('<-7D-1D+WD7>', WorkDate);
        StartDateMonth := CalcDate('<-CM-1M>', WorkDate);
        EndDateMonth := CalcDate('<-CM-1D>', WorkDate);
        MonthName[1, 1] := 'Januari';
        MonthName[1, 2] := 'Februari';
        MonthName[1, 3] := 'Maart';
        MonthName[1, 4] := 'April';
        MonthName[1, 5] := 'Mei';
        MonthName[1, 6] := 'Juni';
        MonthName[1, 7] := 'Juli';
        MonthName[1, 8] := 'Augustus';
        MonthName[1, 9] := 'September';
        MonthName[1, 10] := 'Oktober';
        MonthName[1, 11] := 'November';
        MonthName[1, 12] := 'December';
        AddInvoicing(Rec);
    end;

    procedure AddInvoicing(KPIHeader: Record "PTE KPI Header")
    var
        KPILine: Record "PTE KPI Line";
        SalesInvHdr: Record "Sales Invoice Header";
        SalesCrMemoHdr: Record "Sales Cr.Memo Header";
        AantalFacturenWk1: Integer;
        AantalFacturenWk2: Integer;
        AantalFacturenWk3: Integer;
        AantalFacturenWk4: Integer;
        AantalFacturenWk5: Integer;
        AantalFacturenWk6: Integer;
        AantalFacturenMnd1: Integer;
        AantalFacturenmnd2: Integer;
        AantalCreditWk1: Integer;
        AantalCreditWk2: Integer;
        AantalCreditWk3: Integer;
        AantalCreditWk4: Integer;
        AantalCreditWk5: Integer;
        AantalCreditWk6: Integer;
        AantalCreditMnd1: Integer;
        AantalCreditMnd2: Integer;
    begin
        KPILine.Init;
        KPILine."KPI Code" := KPIHeader.Code;
        KPILine."Line No." += 1;//KPICustService.GetNextLineNo(KPIHeader);
        KPILine."Color Value 0" := '#CB1500';
        KPILine."Value 1" := '<b>Huidige week</b>';
        KPILine."Value 2" := '<b>Vorige week</b>';
        KPILine."Value 3" := '<b>Week ' + Format(Date2dwy(CalcDate('<-7D>', StartDateWeek), 2)) + '</b>';
        KPILine."Value 4" := '<b>Week ' + Format(Date2dwy(CalcDate('<-14D>', StartDateWeek), 2)) + '</b>';
        KPILine."Value 5" := '<b>Week ' + Format(Date2dwy(CalcDate('<-21D>', StartDateWeek), 2)) + '</b>';
        KPILine."Value 6" := '<b>Week ' + Format(Date2dwy(CalcDate('<-28D>', StartDateWeek), 2)) + '</b>';
        KPILine."Value 7" := '<b>' + Format(MonthName[1, Date2dmy(StartDateMonth, 2)]) + '</b>';
        KPILine."Value 8" := '<b>' + Format(MonthName[1, Date2dmy(CalcDate('<-1M>', StartDateMonth), 2)]) + '</b>';
        KPILine.Insert;

        KPILine.Init;
        KPILine."KPI Code" := KPIHeader.Code;
        KPILine."Line No." += 1;//KPICustService.GetNextLineNo(KPIHeader);
        KPILine.Description := 'Aantal Facturen:';
        KPILine."Align 0" := KPILine."align 0"::Right;
        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalFacturenWk1 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalFacturenWk1 := AantalFacturenWk1 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalFacturenWk1 := AantalFacturenWk1 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalFacturenWk1 := AantalFacturenWk1 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalFacturenWk1 := AantalFacturenWk1 + SalesInvHdr.Count;
        KPILine."Value 1" := Format(AantalFacturenWk1);

        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalFacturenWk2 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalFacturenWk2 := AantalFacturenWk2 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalFacturenWk2 := AantalFacturenWk2 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalFacturenWk2 := AantalFacturenWk2 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalFacturenWk2 := AantalFacturenWk2 + SalesInvHdr.Count;
        KPILine."Value 2" := Format(AantalFacturenWk2);


        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalFacturenWk3 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalFacturenWk3 := AantalFacturenWk3 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalFacturenWk3 := AantalFacturenWk3 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalFacturenWk3 := AantalFacturenWk3 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalFacturenWk3 := AantalFacturenWk3 + SalesInvHdr.Count;
        KPILine."Value 3" := Format(AantalFacturenWk3);

        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalFacturenWk4 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalFacturenWk4 := AantalFacturenWk4 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalFacturenWk4 := AantalFacturenWk4 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalFacturenWk4 := AantalFacturenWk4 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalFacturenWk4 := AantalFacturenWk4 + SalesInvHdr.Count;
        KPILine."Value 4" := Format(AantalFacturenWk4);

        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalFacturenWk5 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalFacturenWk5 := AantalFacturenWk5 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalFacturenWk5 := AantalFacturenWk5 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalFacturenWk5 := AantalFacturenWk5 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalFacturenWk5 := AantalFacturenWk5 + SalesInvHdr.Count;
        KPILine."Value 5" := Format(AantalFacturenWk5);

        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalFacturenWk6 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalFacturenWk6 := AantalFacturenWk6 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalFacturenWk6 := AantalFacturenWk6 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalFacturenWk6 := AantalFacturenWk6 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalFacturenWk6 := AantalFacturenWk6 + SalesInvHdr.Count;
        KPILine."Value 6" := Format(AantalFacturenWk6);

        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalFacturenMnd1 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalFacturenMnd1 := AantalFacturenMnd1 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalFacturenMnd1 := AantalFacturenMnd1 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalFacturenMnd1 := AantalFacturenMnd1 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalFacturenMnd1 := AantalFacturenMnd1 + SalesInvHdr.Count;
        KPILine."Value 7" := Format(AantalFacturenMnd1);

        SalesInvHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalFacturenmnd2 := SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Transport B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalFacturenmnd2 := AantalFacturenmnd2 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalFacturenmnd2 := AantalFacturenmnd2 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Limburg B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalFacturenmnd2 := AantalFacturenmnd2 + SalesInvHdr.Count;
        SalesInvHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesInvHdr.SetRange(SalesInvHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalFacturenmnd2 := AantalFacturenmnd2 + SalesInvHdr.Count;
        KPILine."Value 8" := Format(AantalFacturenmnd2);
        KPILine.Insert;

        KPILine.Init;
        KPILine."KPI Code" := KPIHeader.Code;
        KPILine."Line No." += 1;//KPICustService.GetNextLineNo(KPIHeader);
        KPILine.Description := 'Aantal Creditnota''s:';
        KPILine."Align 0" := KPILine."align 0"::Right;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalCreditWk1 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalCreditWk1 := AantalCreditWk1 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalCreditWk1 := AantalCreditWk1 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalCreditWk1 := AantalCreditWk1 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<+7D>', StartDateWeek), CalcDate('<+7D>', EndDateWeek));
        AantalCreditWk1 := AantalCreditWk1 + SalesCrMemoHdr.Count;
        KPILine."Value 1" := Format(AantalCreditWk1);

        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalCreditWk2 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalCreditWk2 := AantalCreditWk2 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalCreditWk2 := AantalCreditWk2 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalCreditWk2 := AantalCreditWk2 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateWeek, EndDateWeek);
        AantalCreditWk2 := AantalCreditWk2 + SalesCrMemoHdr.Count;
        KPILine."Value 2" := Format(AantalCreditWk2);

        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalCreditWk3 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalCreditWk3 := AantalCreditWk3 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalCreditWk3 := AantalCreditWk3 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalCreditWk3 := AantalCreditWk3 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-7D>', StartDateWeek), CalcDate('<-7D>', EndDateWeek));
        AantalCreditWk3 := AantalCreditWk3 + SalesCrMemoHdr.Count;
        KPILine."Value 3" := Format(AantalCreditWk3);

        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalCreditWk4 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalCreditWk4 := AantalCreditWk4 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalCreditWk4 := AantalCreditWk4 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalCreditWk4 := AantalCreditWk4 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-14D>', StartDateWeek), CalcDate('<-14D>', EndDateWeek));
        AantalCreditWk4 := AantalCreditWk4 + SalesCrMemoHdr.Count;
        KPILine."Value 4" := Format(AantalCreditWk4);

        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalCreditWk5 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalCreditWk5 := AantalCreditWk5 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalCreditWk5 := AantalCreditWk5 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalCreditWk5 := AantalCreditWk5 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-21D>', StartDateWeek), CalcDate('<-21D>', EndDateWeek));
        AantalCreditWk5 := AantalCreditWk5 + SalesCrMemoHdr.Count;
        KPILine."Value 5" := Format(AantalCreditWk5);

        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalCreditWk6 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalCreditWk6 := AantalCreditWk6 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalCreditWk6 := AantalCreditWk6 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalCreditWk6 := AantalCreditWk6 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-28D>', StartDateWeek), CalcDate('<-28D>', EndDateWeek));
        AantalCreditWk6 := AantalCreditWk6 + SalesCrMemoHdr.Count;
        KPILine."Value 6" := Format(AantalCreditWk6);

        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalCreditMnd1 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalCreditMnd1 := AantalCreditMnd1 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalCreditMnd1 := AantalCreditMnd1 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalCreditMnd1 := AantalCreditMnd1 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", StartDateMonth, EndDateMonth);
        AantalCreditMnd1 := AantalCreditMnd1 + SalesCrMemoHdr.Count;
        KPILine."Value 7" := Format(AantalCreditMnd1);

        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Deventer B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalCreditMnd2 := SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Transport B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalCreditMnd2 := AantalCreditMnd2 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Ittervoort B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalCreditMnd2 := AantalCreditMnd2 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Limburg B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalCreditMnd2 := AantalCreditMnd2 + SalesCrMemoHdr.Count;
        SalesCrMemoHdr.ChangeCompany('Vos Expeditie Groningen B.V.');
        SalesCrMemoHdr.SetRange(SalesCrMemoHdr."Document Date", CalcDate('<-1M>', StartDateMonth), CalcDate('<-1M>', EndDateMonth));
        AantalCreditMnd2 := AantalCreditMnd2 + SalesCrMemoHdr.Count;
        KPILine."Value 8" := Format(AantalCreditMnd2);
        KPILine.Insert;

        KPILine.Init;
        KPILine."KPI Code" := KPIHeader.Code;
        KPILine."Line No." += 1;//KPICustService.GetNextLineNo(KPIHeader);
        KPILine.Description := 'Percentage creditnota''s:';
        KPILine."Align 0" := KPILine."align 0"::Right;
        if not (AantalCreditWk1 = 0) and not (AantalFacturenWk1 = 0) then
            KPILine."Value 1" := Format(ROUND((AantalCreditWk1 / (AantalCreditWk1 + AantalFacturenWk1)) * 100, 0.01, '=')) + ' %';
        if not (AantalCreditWk2 = 0) and not (AantalFacturenWk2 = 0) then
            KPILine."Value 2" := Format(ROUND((AantalCreditWk2 / (AantalCreditWk2 + AantalFacturenWk2)) * 100, 0.01, '=')) + ' %';
        if not (AantalCreditWk3 = 0) and not (AantalFacturenWk3 = 0) then
            KPILine."Value 3" := Format(ROUND((AantalCreditWk3 / (AantalCreditWk3 + AantalFacturenWk3)) * 100, 0.01, '=')) + ' %';
        if not (AantalCreditWk4 = 0) and not (AantalFacturenWk4 = 0) then
            KPILine."Value 4" := Format(ROUND((AantalCreditWk4 / (AantalCreditWk4 + AantalFacturenWk4)) * 100, 0.01, '=')) + ' %';
        if not (AantalCreditWk5 = 0) and not (AantalFacturenWk5 = 0) then
            KPILine."Value 5" := Format(ROUND((AantalCreditWk5 / (AantalCreditWk5 + AantalFacturenWk5)) * 100, 0.01, '=')) + ' %';
        if not (AantalCreditWk6 = 0) and not (AantalFacturenWk6 = 0) then
            KPILine."Value 6" := Format(ROUND((AantalCreditWk6 / (AantalCreditWk6 + AantalFacturenWk6)) * 100, 0.01, '=')) + ' %';
        if not (AantalCreditMnd1 = 0) and not (AantalFacturenMnd1 = 0) then
            KPILine."Value 7" := Format(ROUND((AantalCreditMnd1 / (AantalCreditMnd1 + AantalFacturenMnd1)) * 100, 0.01, '=')) + ' %';
        if not (AantalCreditMnd2 = 0) and not (AantalFacturenmnd2 = 0) then
            KPILine."Value 8" := Format(ROUND((AantalCreditMnd2 / (AantalCreditMnd2 + AantalFacturenmnd2)) * 100, 0.01, '=')) + ' %';
        KPILine.Insert;
    end;

}

