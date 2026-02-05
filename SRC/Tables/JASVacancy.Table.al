table 50602 "JAS Vacancy"
{
    Caption = 'JAS Vacancy';
    DataClassification = ToBeClassified;
    DataCaptionFields = "No.", Designation;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Opening Date"; Date)
        {
            Caption = 'Opening Date';
        }
        field(3; "Designation"; Code[20])
        {
            Caption = 'Designation';
            TableRelation = "JAS Designation";
            trigger OnValidate()
            var
                DesignationRec: Record "JAS Designation";
            begin
                if DesignationRec.Get("Designation") then
                    Rec.Validate("No. of Vacancy", DesignationRec."No. of Vacancy");
            end;
        }
        field(4; "No. of Vacancy"; Integer)
        {
            Caption = 'No. of Vacancy';
        }
        field(5; "Description"; Text[500])
        {
            Caption = 'Description';
        }
        field(6; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            TableRelation = "JAS Department";
        }
        field(7; "Budgeted CTC"; Decimal)
        {
            Caption = 'Budgeted CTC';
        }
        field(8; "Expected Onboard Date"; Date)
        {
            Caption = 'Expected Onboard Date';
        }
        field(9; Status; enum "JAS Vacancy Status")
        {
            Caption = 'Status';
        }
        field(10; "Required Skill"; Text[500])
        {
            Caption = 'Required Skill';
        }
        field(11; "Required Experienced"; Boolean)
        {
            Caption = 'Required Experienced ';
        }
        field(12; "Experience (No. of yrs)"; Integer)
        {
            Caption = 'Experience (No. of yrs) ';
        }
        field(13; "Responsible Person"; Code[20])
        {
            Caption = 'Responsible Person ';
            TableRelation = Employee;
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

        Setup.TestField("Vacancy Nos.");
        "No." := NoSeriesMgt.GetNextNo(Setup."Vacancy Nos.", WorkDate(), true);
    end;

}
