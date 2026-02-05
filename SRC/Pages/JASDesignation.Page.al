page 50601 "JAS Designation"
{
    ApplicationArea = All;
    Caption = 'Designation';
    PageType = List;
    SourceTable = "JAS Designation";
    UsageCategory = Lists;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("No. of Vacancy"; Rec."No. of Vacancy")
                {
                    ToolTip = 'Specifies the value of the No. of Vacancy field.', Comment = '%';
                    ApplicationArea = all;
                    ShowMandatory = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Generate Vacancy")
            {
                ApplicationArea = all;
                Caption = 'Generate Vacancy';
                ToolTip = 'Generates a vacancy for the selected designation.';
                Image = GeneralPostingSetup;
                trigger OnAction()
                var
                    VacancyRec: Record "JAS Vacancy";
                begin
                    if Rec."No. of Vacancy" <= 0 then
                        Error('The "No. of Vacancy" field must be greater than zero to generate a vacancy.')
                    else begin
                        VacancyRec.Init();
                        VacancyRec.Validate(Designation, Rec.Code);
                        VacancyRec.Validate("No. of Vacancy", Rec."No. of Vacancy");
                        VacancyRec.Insert(true);
                        Page.Run(Page::"JAS Vacancy Card", VacancyRec);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            actionref(GenerateVacancy_promoted; "Generate Vacancy")
            {
            }
        }
    }
}
