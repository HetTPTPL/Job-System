codeunit 50601 "JAS CA Document Factbox Mgt."
{
    [EventSubscriber(ObjectType::Page, Page::"Doc. Attachment List Factbox", OnAfterGetRecRefFail, '', false, false)]
    local procedure OnAfterGetRecRefFail(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        CandidateApplication: Record "JAS Candidate Application";
    begin
        case
            DocumentAttachment."Table ID" of
            database::"JAS Candidate Application":
                begin
                    RecRef.Open(Database::"JAS Candidate Application");
                    if CandidateApplication.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(CandidateApplication);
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
            Database::"JAS Candidate Application":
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
        if RecRef.Number = Database::"JAS Candidate Application" then begin
            FieldRef := RecRef.Field(1);
            RecNo := FieldRef.Value();
            DocumentAttachment.Validate("No.", RecNo);
        end;
    end;
}
