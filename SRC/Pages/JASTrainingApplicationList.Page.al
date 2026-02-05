page 50605 "JAS Training Application List"
{
    ApplicationArea = All;
    Caption = 'Training Application List';
    PageType = List;
    SourceTable = "JAS Training Application";
    UsageCategory = Lists;
    CardPageId = "JAS Training Application Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Trainer Name"; Rec."Trainer Name")
                {
                    ToolTip = 'Specifies the value of the Trainer Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Designation of Trainer"; Rec."Designation of Trainer")
                {
                    ToolTip = 'Specifies the value of the Designation of Trainer field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Designation of Trainees"; Rec."Designation of Trainees")
                {
                    ToolTip = 'Specifies the value of the Designation of Trainees field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                    ApplicationArea = all;
                    StyleExpr = StatusStyle;
                    Style = Favorable;
                }
            }
        }

        area(FactBoxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ObsoleteTag = '25.0';
                ObsoleteState = Pending;
                ObsoleteReason = 'The "Document Attachment FactBox" has been replaced by "Doc. Attachment List Factbox", which supports multiple files upload.';
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::"JAS Training Application"),
                            "No." = FIELD("No.");
            }
            part("Attached Documents List"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Documents';
                UpdatePropagation = Both;
                SubPageLink = "Table ID" = const(Database::"JAS Training Application"), "No." = field("No.");       
            }
            systempart(Link; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }

    

    trigger OnAfterGetRecord()
    begin
        if Rec.Status = Rec.Status::Open then
            StatusStyle := 'Favorable'
        else
            if Rec.Status = Rec.Status::Close then
                StatusStyle := 'Unfavorable';
    end;

    var
        StatusStyle: Text;
}
