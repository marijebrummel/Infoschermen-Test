Codeunit 60000 "PTE KPI Mail Mgt"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        KPIBuffer: Record "PTE KPI Header" temporary;
        KPIHeader: Record "PTE KPI Header";
    begin
        CreateActiveKPIBuffer(KPIBuffer);
        CalculateKPIValues(KPIBuffer);
        if KPIBuffer.FindSet then
            repeat
                KPIHeader.Get(KPIBuffer.Code);
                SendEmail(KPIHeader);
            until KPIBuffer.Next = 0;
    end;

    var
        UserSetup: Record "User Setup";
        EmailBody: Text;


    procedure CreateActiveKPIBuffer(var KPIBuffer: Record "PTE KPI Header" temporary)
    var
        KPI: Record "PTE KPI Header";
    begin
        with KPI do begin
            //  IF CURRENTCLIENTTYPE <> CLIENTTYPE::Background THEN
            //    SETRANGE(Test, TRUE);
            SetRange(Frequence, Frequence::Day);
            if FindSet then
                repeat
                    KPIBuffer := KPI;
                    KPIBuffer.Insert;
                until KPI.Next = 0;
            SetRange(Frequence, Frequence::Week);
            if FindSet then
                repeat
                    KPIBuffer := KPI;
                    case true of
                        KPIBuffer.Monday and (Date2dwy(Today, 1) = 1):
                            KPIBuffer.Insert;
                        KPIBuffer.Tuesday and (Date2dwy(Today, 1) = 2):
                            KPIBuffer.Insert;
                        KPIBuffer.Wednesday and (Date2dwy(Today, 1) = 3):
                            KPIBuffer.Insert;
                        KPIBuffer.Thursday and (Date2dwy(Today, 1) = 4):
                            KPIBuffer.Insert;
                        KPIBuffer.Friday and (Date2dwy(Today, 1) = 5):
                            KPIBuffer.Insert;
                        KPIBuffer.Saturday and (Date2dwy(Today, 1) = 6):
                            KPIBuffer.Insert;
                        KPIBuffer.Sunday and (Date2dwy(Today, 1) = 7):
                            KPIBuffer.Insert;
                    end;
                until KPI.Next = 0;
            if Date2dmy(Today, 1) = 1 then begin
                SetRange(Frequence, Frequence::Month);
                if FindSet then
                    repeat
                        KPIBuffer := KPI;
                        KPIBuffer.Insert;
                    until KPI.Next = 0;
            end;
        end;
    end;


    procedure CalculateKPIValues(var KPIBuffer: Record "PTE KPI Header" temporary)
    var
        KPIHeader: Record "PTE KPI Header";
    begin
        if KPIBuffer.FindSet then
            repeat
                KPIHeader.Get(KPIBuffer.Code);
                KPIHeader.GenerateValues;
            until KPIBuffer.Next = 0;
    end;


    procedure SendEmail(var KPI: Record "PTE KPI Header")
    var
        //        SearchAndReplaceArguments: Record "Search And Replace Arguments" temporary;
        KPILine: Record "PTE KPI Line";
        //        NotificationCode: Record "Notification Code";
        EmailItem: Record "Email Item";
        Odd: Boolean;
    begin
        EmailBody := '';

        EmailItem."Plaintext Formatted" := false;
        //        EmailItem."From Address" := 'noreply@vosdeventer.com';
        EmailItem."From Name" := 'Dynamics NAV KPI';
        //        EmailItem."Send CC" := 'helpdesk@vosdeventer.com';
        EmailItem.Subject := Format(Today) + ' ' + KPI.Description;

        //IF CURRENTCLIENTTYPE = CLIENTTYPE::Background THEN
        EmailItem."Send to" := KPI."E-Mail";
        //ELSE
        //EmailItem."Send to" := 'foverink@vosdeventer.com';

        AppendBody('<!DOCTYPE html>');
        AppendBody('<html>');
        AppendBody('<HEAD>');
        AppendBody('<STYLE TYPE="text/css">');
        AppendBody('p {font-size:14px;}');
        AppendBody('table {border-collapse:collapse;}');
        AppendBody('th {font-size:12px;border:1px solid #4F94CD;background-color:#4F94CD;color:#ffffff}');
        AppendBody('tr {font-size:12px;}');
        AppendBody('tr.alt {font-size:12px;background-color:#C6E2FF;}');
        AppendBody('tr.bold {font-size:12px;background-color:#C6E2FF;font-weight:bold;}');
        AppendBody('td {font-size:12px;border:1px solid #4F94CD;}');
        AppendBody('<!--');
        AppendBody('BODY');
        AppendBody('{');
        AppendBody('font-family:verdana');
        AppendBody('}');
        AppendBody('-->');
        AppendBody('</STYLE>');
        AppendBody('</HEAD>');

        AppendBody('<body>');

        // IF NotificationCode.GET(KPI."Notification Code") THEN BEGIN
        //  KPI.GetSearchAndReplaceArguments(SearchAndReplaceArguments);
        //  NotificationCode.AppendToEmail(SearchAndReplaceArguments, EmailItem, KPI."Language Code");
        // END;

        if KPI.Explanation <> '' then
            AppendBody('<b>' + KPI.Explanation + '</b><br><br>');

        AppendBody('<b>' + KPI.Description + '</b>');

        AppendBody('<br>');

        AppendBody('<table>');

        AppendBody('<tr>');

        if KPI."Use Description" then
            AppendBody('<th>' + 'Omschrijving' + '</th>');

        if KPI."Kolom 1" <> '' then
            if KPI."Kolom 1" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 1" + '</th>');
        if KPI."Kolom 2" <> '' then
            if KPI."Kolom 2" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 2" + '</th>');
        if KPI."Kolom 3" <> '' then
            if KPI."Kolom 3" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 3" + '</th>');
        if KPI."Kolom 4" <> '' then
            if KPI."Kolom 4" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 4" + '</th>');
        if KPI."Kolom 5" <> '' then
            if KPI."Kolom 5" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 5" + '</th>');
        if KPI."Kolom 6" <> '' then
            if KPI."Kolom 6" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 6" + '</th>');
        if KPI."Kolom 7" <> '' then
            if KPI."Kolom 7" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 7" + '</th>');
        if KPI."Kolom 8" <> '' then
            if KPI."Kolom 8" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 8" + '</th>');
        if KPI."Kolom 9" <> '' then
            if KPI."Kolom 9" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 9" + '</th>');
        if KPI."Kolom 10" <> '' then
            if KPI."Kolom 10" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 10" + '</th>');
        if KPI."Kolom 11" <> '' then
            if KPI."Kolom 11" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 11" + '</th>');
        if KPI."Kolom 12" <> '' then
            if KPI."Kolom 12" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 12" + '</th>');
        if KPI."Kolom 13" <> '' then
            if KPI."Kolom 13" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 13" + '</th>');
        if KPI."Kolom 14" <> '' then
            if KPI."Kolom 14" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 14" + '</th>');
        if KPI."Kolom 15" <> '' then
            if KPI."Kolom 15" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 15" + '</th>');
        if KPI."Kolom 16" <> '' then
            if KPI."Kolom 16" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 16" + '</th>');
        if KPI."Kolom 17" <> '' then
            if KPI."Kolom 17" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 17" + '</th>');
        if KPI."Kolom 18" <> '' then
            if KPI."Kolom 18" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 18" + '</th>');
        if KPI."Kolom 19" <> '' then
            if KPI."Kolom 19" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 19" + '</th>');
        if KPI."Kolom 20" <> '' then
            if KPI."Kolom 20" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 20" + '</th>');
        if KPI."Kolom 21" <> '' then
            if KPI."Kolom 21" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 21" + '</th>');
        if KPI."Kolom 22" <> '' then
            if KPI."Kolom 22" = 'SPACER' then
                AppendBody('<th bgcolor="#4F94CD">&nbsp;</th>')
            else
                AppendBody('<th>' + KPI."Kolom 22" + '</th>');
        AppendBody('</tr>');

        case KPI.Sorting of
            KPI.Sorting::"Line No.":
                KPILine.SetCurrentkey("KPI Code", "Line No.");
            KPI.Sorting::"Sorting 1":
                begin
                    KPILine.SetCurrentkey("Sorting 1");
                end;
        end;
        KPILine.Ascending(not KPI.Descending);

        with KPILine do begin
            SetRange("KPI Code", KPI.Code);
            if Find('-') then
                repeat
                    SetDefaultColors;
                    SetBlankZero;
                    Odd := not Odd;
                    if Bold then
                        AppendBody('<tr class="bold">')
                    else
                        if Odd then
                            AppendBody('<tr class="alt">')
                        else
                            AppendBody('<tr>');

                    if KPI."Use Description" then
                        if Hyperlink = '' then
                            AppendBody('<td>' + Description + '</td>')
                        else
                            AppendBody('<td><a href="' + Hyperlink + '">' + Description + '</a></td>');
                    if KPI."Kolom 1" <> '' then
                        if KPI."Kolom 1" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 1") + ' bgcolor="' + "Color Value 1" + '">' + "Value 1" + '</td>');
                    if KPI."Kolom 2" <> '' then
                        if KPI."Kolom 2" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 2") + ' bgcolor="' + "Color Value 2" + '">' + "Value 2" + '</td>');
                    if KPI."Kolom 3" <> '' then
                        if KPI."Kolom 3" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 3") + ' bgcolor="' + "Color Value 3" + '">' + "Value 3" + '</td>');
                    if KPI."Kolom 4" <> '' then
                        if KPI."Kolom 4" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 4") + ' bgcolor="' + "Color Value 4" + '">' + "Value 4" + '</td>');
                    if KPI."Kolom 5" <> '' then
                        if KPI."Kolom 5" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 5") + ' bgcolor="' + "Color Value 5" + '">' + "Value 5" + '</td>');
                    if KPI."Kolom 6" <> '' then
                        if KPI."Kolom 6" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 6") + ' bgcolor="' + "Color Value 6" + '">' + "Value 6" + '</td>');
                    if KPI."Kolom 7" <> '' then
                        if KPI."Kolom 7" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 7") + ' bgcolor="' + "Color Value 7" + '">' + "Value 7" + '</td>');
                    if KPI."Kolom 8" <> '' then
                        if KPI."Kolom 8" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 8") + ' bgcolor="' + "Color Value 8" + '">' + "Value 8" + '</td>');
                    if KPI."Kolom 9" <> '' then
                        if KPI."Kolom 9" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 9") + ' bgcolor="' + "Color Value 9" + '">' + "Value 9" + '</td>');
                    if KPI."Kolom 10" <> '' then
                        if KPI."Kolom 10" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 10") + ' bgcolor="' + "Color Value 10" + '">' + "Value 10" + '</td>');
                    if KPI."Kolom 11" <> '' then
                        if KPI."Kolom 11" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 11") + ' bgcolor="' + "Color Value 11" + '">' + "Value 11" + '</td>');
                    if KPI."Kolom 12" <> '' then
                        if KPI."Kolom 12" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 12") + ' bgcolor="' + "Color Value 12" + '">' + "Value 12" + '</td>');
                    if KPI."Kolom 13" <> '' then
                        if KPI."Kolom 13" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 13") + ' bgcolor="' + "Color Value 13" + '">' + "Value 13" + '</td>');
                    if KPI."Kolom 14" <> '' then
                        if KPI."Kolom 14" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 14") + ' bgcolor="' + "Color Value 14" + '">' + "Value 14" + '</td>');
                    if KPI."Kolom 15" <> '' then
                        if KPI."Kolom 15" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 15") + ' bgcolor="' + "Color Value 15" + '">' + "Value 15" + '</td>');
                    if KPI."Kolom 16" <> '' then
                        if KPI."Kolom 16" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 16") + ' bgcolor="' + "Color Value 16" + '">' + "Value 16" + '</td>');
                    if KPI."Kolom 17" <> '' then
                        if KPI."Kolom 17" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 17") + ' bgcolor="' + "Color Value 17" + '">' + "Value 17" + '</td>');
                    if KPI."Kolom 18" <> '' then
                        if KPI."Kolom 18" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 18") + ' bgcolor="' + "Color Value 18" + '">' + "Value 18" + '</td>');
                    if KPI."Kolom 19" <> '' then
                        if KPI."Kolom 19" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 19") + ' bgcolor="' + "Color Value 19" + '">' + "Value 19" + '</td>');
                    if KPI."Kolom 20" <> '' then
                        if KPI."Kolom 20" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 1") + ' bgcolor="' + "Color Value 1" + '">' + "Value 20" + '</td>');
                    if KPI."Kolom 21" <> '' then
                        if KPI."Kolom 21" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 1") + ' bgcolor="' + "Color Value 1" + '">' + "Value 21" + '</td>');
                    if KPI."Kolom 22" <> '' then
                        if KPI."Kolom 22" = 'SPACER' then
                            AppendBody('<td bgcolor="#4F94CD"></td>')
                        else
                            AppendBody('<td height=30 ' + Align("Align 1") + ' bgcolor="' + "Color Value 1" + '">' + "Value 22" + '</td>');
                    AppendBody('</tr>');

                until Next = 0;
        end;
        AppendBody('</table>');
        AppendBody('</body>');
        AppendBody('</html>');

        EmailItem.SetBodyText(EmailBody);

        //        if KPI.Attachment <> '' then
        //            EmailItem."Attachment File Path" := KPI.Attachment;

        //      EmailItem.Send(true);
    end;


    procedure Align(Value: Option Center,Left,Right): Text[30]
    begin
        case Value of
            Value::Center:
                exit('align="center"');
            Value::Left:
                exit('align="left"');
            Value::Right:
                exit('align="right"');
        end;
    end;

    local procedure AppendBody(Value: Text): Text
    begin
        EmailBody := EmailBody + Value;
    end;
}

