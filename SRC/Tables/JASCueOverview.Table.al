table 50609 "JAS Cue Overview"
{
    Caption = 'JAS Cue Overview';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; PK; Code[20])
        {
            Caption = 'PK';
        }
        field(2; "In Interview Round"; Integer)
        {
            Caption = 'In Interview Round';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("JAS Candidate Application" where (Status = filter("Interview Rounds")));
        }
        field(3; Rejected; Integer)
        {
            Caption = 'Rejected';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("JAS Candidate Application" where (Status = filter(Rejected)));
        }
        field(4; Selected; Integer)
        {
            Caption = 'Selected';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("JAS Candidate Application" where (Status = filter(Selected)));
        }
        field(5; Open; Integer)
        {
            Caption = 'Open';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("JAS Candidate Application" where (Status = filter(Open)));
        }
        field(6; "Total Candidates"; Integer)
        {
            Caption = 'Total Candidates';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("JAS Candidate Application");
        }
        field(7; "Total Vacancy"; Integer)
        {
            Caption = 'Total Vacancy';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("JAS Vacancy");
        }
    }
    keys
    {
        key(PK; PK)
        {
            Clustered = true;
        }
    }
}
