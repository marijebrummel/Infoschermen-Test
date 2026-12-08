XmlPort 60000 "PTE KPI"
{
    DefaultNamespace = 'urn:microsoft-dynamics-nav/xmlports/KPI';
    Direction = Export;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(KPIS)
        {
            tableelement("PTE KPI Header"; "PTE KPI Header")
            {
                XmlName = 'KPI';
                fieldelement(Code; "PTE KPI Header".Code)
                {
                }
                fieldelement(Description; "PTE KPI Header".Description)
                {
                }
                fieldelement(UseDescription; "PTE KPI Header"."Use Description")
                {
                }
                fieldelement(Stylesheet; "PTE KPI Header".Stylesheet)
                {
                }
                fieldelement(Column01; "PTE KPI Header"."Kolom 1")
                {
                }
                fieldelement(Column02; "PTE KPI Header"."Kolom 2")
                {
                }
                fieldelement(Column03; "PTE KPI Header"."Kolom 3")
                {
                }
                fieldelement(Column04; "PTE KPI Header"."Kolom 4")
                {
                }
                fieldelement(Column05; "PTE KPI Header"."Kolom 5")
                {
                }
                fieldelement(Column06; "PTE KPI Header"."Kolom 6")
                {
                }
                fieldelement(Column07; "PTE KPI Header"."Kolom 7")
                {
                }
                fieldelement(Column08; "PTE KPI Header"."Kolom 8")
                {
                }
                fieldelement(Column09; "PTE KPI Header"."Kolom 9")
                {
                }
                fieldelement(Column10; "PTE KPI Header"."Kolom 10")
                {
                }
                fieldelement(Column11; "PTE KPI Header"."Kolom 11")
                {
                }
                fieldelement(Column12; "PTE KPI Header"."Kolom 12")
                {
                }
                fieldelement(Column13; "PTE KPI Header"."Kolom 13")
                {
                }
                fieldelement(Column14; "PTE KPI Header"."Kolom 14")
                {
                }
                fieldelement(Column15; "PTE KPI Header"."Kolom 15")
                {
                }
                fieldelement(Column16; "PTE KPI Header"."Kolom 16")
                {
                }
                fieldelement(Column17; "PTE KPI Header"."Kolom 17")
                {
                }
                fieldelement(Column18; "PTE KPI Header"."Kolom 18")
                {
                }
                fieldelement(Column19; "PTE KPI Header"."Kolom 19")
                {
                }
                fieldelement(ITMessage; "PTE KPI Header"."IT Message")
                {
                }
                fieldelement(Explanation; "PTE KPI Header".Explanation)
                {
                }
                tableelement("PTE KPI Line"; "PTE KPI Line")
                {
                    LinkFields = "KPI Code" = field(Code);
                    LinkTable = "PTE KPI Header";
                    XmlName = 'Lines';
                    fieldelement(Description; "PTE KPI Line".Description)
                    {
                    }
                    fieldelement(DisplayType; "PTE KPI Line"."Display Type")
                    {
                    }
                    fieldelement(Value01; "PTE KPI Line"."Value 1")
                    {
                    }
                    fieldelement(Value02; "PTE KPI Line"."Value 2")
                    {
                    }
                    fieldelement(Value03; "PTE KPI Line"."Value 3")
                    {
                    }
                    fieldelement(Value04; "PTE KPI Line"."Value 4")
                    {
                    }
                    fieldelement(Value05; "PTE KPI Line"."Value 5")
                    {
                    }
                    fieldelement(Value06; "PTE KPI Line"."Value 6")
                    {
                    }
                    fieldelement(Value07; "PTE KPI Line"."Value 7")
                    {
                    }
                    fieldelement(Value08; "PTE KPI Line"."Value 8")
                    {
                    }
                    fieldelement(Value09; "PTE KPI Line"."Value 9")
                    {
                    }
                    fieldelement(Value10; "PTE KPI Line"."Value 10")
                    {
                    }
                    fieldelement(Value11; "PTE KPI Line"."Value 11")
                    {
                    }
                    fieldelement(Value12; "PTE KPI Line"."Value 12")
                    {
                    }
                    fieldelement(Value13; "PTE KPI Line"."Value 13")
                    {
                    }
                    fieldelement(Value14; "PTE KPI Line"."Value 14")
                    {
                    }
                    fieldelement(Value15; "PTE KPI Line"."Value 15")
                    {
                    }
                    fieldelement(Value16; "PTE KPI Line"."Value 16")
                    {
                    }
                    fieldelement(Value17; "PTE KPI Line"."Value 17")
                    {
                    }
                    fieldelement(Value18; "PTE KPI Line"."Value 18")
                    {
                    }
                    fieldelement(Value19; "PTE KPI Line"."Value 19")
                    {
                    }
                    fieldelement(Color0; "PTE KPI Line"."Color Value 0")
                    {
                    }
                    fieldelement(Color1; "PTE KPI Line"."Color Value 1")
                    {
                    }
                    fieldelement(Color2; "PTE KPI Line"."Color Value 2")
                    {
                    }
                    fieldelement(Color3; "PTE KPI Line"."Color Value 3")
                    {
                    }
                    fieldelement(Color4; "PTE KPI Line"."Color Value 4")
                    {
                    }
                    fieldelement(Color5; "PTE KPI Line"."Color Value 5")
                    {
                    }
                    fieldelement(Color6; "PTE KPI Line"."Color Value 6")
                    {
                    }
                    fieldelement(Color7; "PTE KPI Line"."Color Value 7")
                    {
                    }
                    fieldelement(Color8; "PTE KPI Line"."Color Value 8")
                    {
                    }
                    fieldelement(Color9; "PTE KPI Line"."Color Value 9")
                    {
                    }
                    fieldelement(Color10; "PTE KPI Line"."Color Value 10")
                    {
                    }
                    fieldelement(Color11; "PTE KPI Line"."Color Value 11")
                    {
                    }
                    fieldelement(Color12; "PTE KPI Line"."Color Value 12")
                    {
                    }
                    fieldelement(Color13; "PTE KPI Line"."Color Value 13")
                    {
                    }
                    fieldelement(Color14; "PTE KPI Line"."Color Value 14")
                    {
                    }
                    fieldelement(Color15; "PTE KPI Line"."Color Value 15")
                    {
                    }
                    fieldelement(Color16; "PTE KPI Line"."Color Value 16")
                    {
                    }
                    fieldelement(Color17; "PTE KPI Line"."Color Value 17")
                    {
                    }
                    fieldelement(Color18; "PTE KPI Line"."Color Value 18")
                    {
                    }
                    fieldelement(Color19; "PTE KPI Line"."Color Value 19")
                    {
                    }
                    fieldelement(Color20; "PTE KPI Line"."Color Value 20")
                    {
                    }
                    fieldelement(Color21; "PTE KPI Line"."Color Value 21")
                    {
                    }
                    fieldelement(Color22; "PTE KPI Line"."Color Value 22")
                    {
                    }
                    fieldelement(Align0; "PTE KPI Line"."Align 0")
                    {
                    }
                    fieldelement(Align1; "PTE KPI Line"."Align 1")
                    {
                    }
                    fieldelement(Align2; "PTE KPI Line"."Align 2")
                    {
                    }
                    fieldelement(Align3; "PTE KPI Line"."Align 3")
                    {
                    }
                    fieldelement(Align4; "PTE KPI Line"."Align 4")
                    {
                    }
                    fieldelement(Align5; "PTE KPI Line"."Align 5")
                    {
                    }
                    fieldelement(Align6; "PTE KPI Line"."Align 6")
                    {
                    }
                    fieldelement(Align7; "PTE KPI Line"."Align 7")
                    {
                    }
                    fieldelement(Align8; "PTE KPI Line"."Align 8")
                    {
                    }
                    fieldelement(Align9; "PTE KPI Line"."Align 9")
                    {
                    }
                    fieldelement(Align10; "PTE KPI Line"."Align 10")
                    {
                    }
                    fieldelement(Align11; "PTE KPI Line"."Align 11")
                    {
                    }
                    fieldelement(Align12; "PTE KPI Line"."Align 12")
                    {
                    }
                    fieldelement(Align13; "PTE KPI Line"."Align 13")
                    {
                    }
                    fieldelement(Align14; "PTE KPI Line"."Align 14")
                    {
                    }
                    fieldelement(Align15; "PTE KPI Line"."Align 15")
                    {
                    }
                    fieldelement(Align16; "PTE KPI Line"."Align 16")
                    {
                    }
                    fieldelement(Align17; "PTE KPI Line"."Align 17")
                    {
                    }
                    fieldelement(Align18; "PTE KPI Line"."Align 18")
                    {
                    }
                    fieldelement(Align19; "PTE KPI Line"."Align 19")
                    {
                    }
                    fieldelement(Align20; "PTE KPI Line"."Align 20")
                    {
                    }
                    fieldelement(Align21; "PTE KPI Line"."Align 21")
                    {
                    }
                    fieldelement(Align22; "PTE KPI Line"."Align 22")
                    {
                    }
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }
}

