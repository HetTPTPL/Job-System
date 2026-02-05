codeunit 50600 "JAS TA Document Factbox Mgt."
{
    [EventSubscriber(ObjectType::Page, Page::"Doc. Attachment List Factbox", OnAfterGetRecRefFail, '', false, false)]
    local procedure OnAfterGetRecRefFail(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        TrainingApplication: Record "JAS Training Application";
    begin
        case
            DocumentAttachment."Table ID" of
            database::"JAS Training Application":
                begin
                    RecRef.Open(Database::"JAS Training Application");
                    if TrainingApplication.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(TrainingApplication);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Details", OnAfterOpenForRecRef, '', false, false)]
    local procedure OnAfterOpenForRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        Fref: FieldRef;
        RecNo: Code[20];
    begin
        case
            RecRef.Number of
            Database::"JAS Training Application":
                begin
                    Fref := RecRef.Field(1);
                    RecNo := Fref.Value();
                    DocumentAttachment.SetRange("No.", RecNo);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", OnAfterInitFieldsFromRecRef, '', false, false)]
    local procedure OnAfterInitFieldsFromRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
        RecNo: Code[20];
    begin
        if RecRef.Number = Database::"JAS Training Application" then begin
            FieldRef := RecRef.Field(1);
            RecNo := FieldRef.Value();
            DocumentAttachment.Validate("No.", RecNo);
        end;
    end;
}
