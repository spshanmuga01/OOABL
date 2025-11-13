using com.qad.lang.List.
using com.qad.lang.IMessage.
using com.qad.lang.List.
using com.qad.lang.Message.
using com.qad.qra.be.IVirtualBusinessEntity.
using com.qad.qra.be.VirtualBusinessEntityBase.
using com.qad.base.BaseError.
using com.qad.base.BaseMessageKey.
using com.qad.base.BaseServices.
using com.qad.base.codes.IGeneralizedCode.
using com.qad.base.item.IItem.
using com.qad.qra.QraServices.


routine-level on error undo, throw.

class com.hsio.xxsalesapp.be.VirtualBusinessEntity 
    inherits VirtualBusinessEntityBase 
    implements IVirtualBusinessEntity:


    {com/qad/base/codes/dsGeneralizedCode.i}
	{com/qad/base/item/dsItem.i}

method public override void Initialize(
    input entityURI as character,
    output dataset-handle dsEntity):
message "bbb".

if entityURI = "urn:be:com.hsio.xxcreditnote.CreditNoteRequest.ICreditNoteRequest" then 
                do on error undo, throw:


    message "vvvv ini".

    super:Initialize(
        input entityURI,
        output dataset-handle dsEntity).

    finally:
        delete object dsEntity no-error.
    end finally.
end.

end method.



            method public override void Create(
                input entityURI as character,
                input dataset-handle dsEntity):

                define Variable valMsgs as List no-undo.
                define Variable buf     as handle no-undo.
                define Variable qry     as handle no-undo.
                define Variable i          AS INTEGER   FORMAT "99999" INITIAL 001 NO-UNDO.
                define Variable j          AS INTEGER   FORMAT "99999" INITIAL 001 NO-UNDO.
                define Variable k          AS INTEGER   FORMAT "99999" INITIAL 001 NO-UNDO.
                define Variable generalizedCodeService as IGeneralizedCode no-undo.
		define variable processMessage as IMessage no-undo.
    		define variable successMessage as char  no-undo.

		message "vvvv".

                if entityURI = "urn:be:com.hsio.xxcreditnote.CreditNoteRequest.ICreditNoteRequest" then 
                do on error undo, throw:

                message "eeentity". 
                message "bbefore val msg and buf".

                assign valMsgs = new List()
                buf = dsEntity:get-buffer-handle("ttxx_cred_note_req").
                message "before qry".                                   
                create query qry.
                message "buf open".
                qry:set-buffers(buf).
                qry:query-prepare("for each ttxx_cred_note_req").
                qry:query-open().
                qry:get-first().
                        
                        generalizedCodeService = BaseServices:GetGeneralizedCode().


                        do while not qry:query-off-end:
                        message "Sundarr creditnote ". 
                        message Today.

                        if not valMsgs:IsEmpty() then 
                        undo, throw new BaseError(valMsgs).  
                        message valMsgs.

                        generalizedCodeService:Fetch (input buf::DomainCode,
                                            input 'xxcredit_note_key',
                                            input 'creditNotePK',
                                            output dataset dsGeneralizedCode by-reference).                
                                for each ttGeneralizedCode:
                                    message "Before " ttGeneralizedCode.comments.
                                    buf::CreditnotenumberPK = ttGeneralizedCode.comments.
                                    k = buf::CreditNoteNumberPK.

                                    i = integer(ttGeneralizedCode.Comments).
                                    message "int i " i.
                                    j = i + 1.

                                    ttGeneralizedCode.Comments = STRING(j). 
                                    message "After " ttGeneralizedCode.Comments.
                                    generalizedCodeService:Update (input dataset dsGeneralizedCode by-reference).
                                end. //generalizedCodeService
                                
                        qry:get-next().	
                end. // do while

                if qry:is-open then 
                    qry:query-close().

                delete object qry.
                assign qry = ?.
            end.      
            
            super:Create(
             input entityURI,
             input dataset-handle dsEntity by-reference).
message "PK" k.	
    finally:
        delete object dsEntity no-error.
    end finally.

            end method.

end class.    