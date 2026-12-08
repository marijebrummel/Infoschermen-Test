Codeunit 60001 "PTE KPI Web Service"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    begin
        RefreshKPI('MANAGEMENT');
        RefreshKPI('CS2');
        RefreshKPI('CS3');
        RefreshKPI('CS4');
        RefreshKPI('PL2');
    end;

    procedure GetKPI(var KPIXMLPort: XmlPort "PTE KPI"; KPICode: Code[10]; UserName: Code[250]; PassWord: Code[250]) ErrorText: Text[1024]
    var
        KPI: Record "PTE KPI Header";
        Unauthorised: label 'You are not authorised to view this page.';
        StartDateTime: DateTime;
    begin
        StartDateTime := CurrentDatetime;
        with KPI do begin
            SetRange(Code, KPICode);
            FindFirst;
            if Protected then begin
                if UserName <> 'VOS' then
                    Error(Unauthorised);
                if PassWord <> 'KPI' then
                    Error(Unauthorised);
            end;
        end;

        KPIXMLPort.SetTableview(KPI);
        exit('');
    end;

    procedure RefreshKPI(KPICode: Code[10]): Boolean
    var
        KPI: Record "PTE KPI Header";
    begin
        KPI.Get(KPICode);
        KPI.GenerateValues;
        KPI.Modify;
        exit(true);
    end;

    procedure GetAllKPI(): Text[1024]
    var
        KPI: Record "PTE KPI Header";
        ReturnString: Text[1024];
    begin
        KPI.SetRange(KPI."Show in List", true);
        with KPI do
            if FindSet then
                repeat
                    if ReturnString <> '' then
                        ReturnString := ReturnString + ',';
                    ReturnString := ReturnString + Code;
                until Next = 0;

        exit(ReturnString);
    end;
}

