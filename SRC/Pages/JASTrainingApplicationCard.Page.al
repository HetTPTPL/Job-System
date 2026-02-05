page 50607 "JAS Training Application Card"
{
    Caption = 'Training Application Card';
    PageType = Document;
    SourceTable = "JAS Training Application";
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = all;
                    ShowMandatory = true;

                    trigger OnAssistEdit()
                    var
                        Setup: Record "JAS Mgt Setup";
                        NoSeriesMgt: Codeunit "No. Series";
                        NewNo: Code[20];
                        IsHandled: Boolean;
                    begin
                        if not Setup.Get() then
                            exit;
                        Setup.TestField("Training Application Nos.");

                        IsHandled := NoSeriesMgt.LookupRelatedNoSeries(
                            Setup."Training Application Nos.", Rec."No.", NewNo);

                        if IsHandled then begin
                            NewNo := NoSeriesMgt.GetNextNo(Setup."Training Application Nos.", WorkDate());
                            Rec."No." := NewNo;
                        end;
                    end;
                }
                field("Training Start Date"; Rec."Training Start Date")
                {
                    ToolTip = 'Specifies the value of the Training Start Date field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Training End Date"; Rec."Training End Date")
                {
                    ToolTip = 'Specifies the value of the Training End Date field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Trainer Details")
            {
                Caption = 'Trainer Details';

                field(Trainer; Rec.Trainer)
                {
                    ToolTip = 'Specifies the value of the Trainer field.', Comment = '%';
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
            }
            group("Additional Info")
            {
                Caption = 'Additional Info';

                field("Department Code"; Rec."Department Code")
                {
                    ToolTip = 'Specifies the value of the Department Code field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Designation of Trainees"; Rec."Designation of Trainees")
                {
                    ToolTip = 'Specifies the value of the Designation of Trainees field.', Comment = '%';
                    ApplicationArea = all;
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
}
