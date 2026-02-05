table 50610 "JAS Department"
{
    Caption = 'JAS Department';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
        }
        field(2; "Department Name"; Text[100])
        {
            Caption = 'Department Name';
        }
    }
    keys
    {
        key(PK; "Department Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Department Code", "Department Name")
        {
        }
    }
}