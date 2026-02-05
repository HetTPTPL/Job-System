table 50607 "JAS Training Application"
{
    Caption = 'JAS Training Application';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Training Start Date"; Date)
        {
            Caption = 'Training Start Date';
            trigger OnValidate()
            var
                Text001_Lbl: Label 'Start Date must be less than End Date';
            begin
                if "Training End Date" <> 0D then
                    if "Training Start Date" > "Training End Date" then
                        Error(Text001_Lbl);
            end;
        }
        field(3; "Training End Date"; Date)
        {
            Caption = 'Training End Date';
            trigger OnValidate()
            var
                Text001_Lbl: Label 'End Date must be greater than Start Date';
            begin
                if "Training Start Date" > "Training End Date" then
                    Error(Text001_Lbl);
            end;
        }
        field(4; Trainer; Code[20])
        {
            Caption = 'Trainer';
        }
        field(5; "Trainer Name"; Text[100])
        {
            Caption = 'Trainer Name';
        }
        field(6; "Designation of Trainer"; Code[20])
        {
            Caption = 'Designation of Trainer';
        }
        field(7; "Designation of Trainees"; Code[20])
        {
            Caption = 'Designation of Trainees';
        }
        field(8; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = "Open","Close";
        }
        field(9; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            TableRelation = "JAS Department";
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        if "No." = '' then
            GenerateNo();
    end;

    local procedure GenerateNo()
    var
        Setup: Record "JAS Mgt Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        if not Setup.Get('') then
            Error('Setup record not found. Please create a CMS Candidate Mgt Setup record with Primary Key = SETUP.');

        Setup.TestField("Training Application Nos.");

        "No." := NoSeriesMgt.GetNextNo(Setup."Training Application Nos.", WorkDate(), true);
    end;
}
