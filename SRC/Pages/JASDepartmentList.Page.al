page 50614 "JAS Department List"
{
    ApplicationArea = All;
    Caption = 'JAS Department List';
    PageType = List;
    SourceTable = "JAS Department";
    UsageCategory = Lists;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Department Code"; Rec."Department Code")
                {
                    ToolTip = 'Specifies the value of the Department Code field.', Comment = '%';
                }
                field("Department Name"; Rec."Department Name")
                {
                    ToolTip = 'Specifies the value of the Department Name field.', Comment = '%';
                }
            }
        }
    }
}
