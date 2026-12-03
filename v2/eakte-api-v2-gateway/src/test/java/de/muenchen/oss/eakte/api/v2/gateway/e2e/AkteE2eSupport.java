package de.muenchen.oss.eakte.api.v2.gateway.e2e;

public class AkteE2eSupport extends FabasoftE2eSupport {

    public static final String DFV_ATTRIBUTE = "custom.dfv.attribute";

    private static final String FULL_REFERENCE = "EGOVTEMPLATE@15.1001:availabledefinitions[0].EGOVTEMPLATE@15.1001:"
            + "availabledefinitions[0].EGOVTEMPLATE@15.1001:definitionuseform."
            + "FSCUSERFORMS@1.1001:releasecategory.COOTC@1.1001:categoryattributes."
            + "COOSYSTEM@1.1:fullreference";

    protected void stubAktenplanAkteResponse() {
        stubSearchRequestContaining(".ELAKGOV@1.1001:apentry", akteResponse());
    }

    protected void stubAkteResponse() {
        stubSearchRequestContaining("where query", akteResponse());
    }

    protected void stubGetAkteResponse() {
        stubSearchRequestContaining("COOSYSTEM@1.1:objaddress", akteResponse());
    }

    protected void stubDfVAndAkteResponse() {
        stubSearchRequestContaining("availabledefinitions is not null", dfvResponse());
        stubSearchRequestContaining("where query", akteResponse());
    }

    protected void stubGetAkteNotFoundResponse() {
        stubSearchRequestContaining("COOSYSTEM@1.1:objaddress", emptySearchResponse());
    }

    private String akteResponse() {
        return soapEnvelope("""
                <urn:SOAPSearchResponse>
                  <urn:queryresult>
                    <urn:object>
                      <urn:objname>name</urn:objname>
                      <urn:objaddress>COO.1.2.3</urn:objaddress>
                      <urn:attrlist>
                        <urn:OBJECT urn:reference="ELAKGOV@1.1001:apentry" urn:index="1">subjectArea-id</urn:OBJECT>
                        <urn:STRING urn:reference="COOELAK@1.1001:objmlname.langstring" urn:index="1">titel</urn:STRING>
                        <urn:STRING urn:reference="COOELAK@1.1001:filesubj" urn:index="1">subject</urn:STRING>
                        <urn:STRING urn:reference="FSCFOLIO@1.1001:objaccdef.name" urn:index="1">acl</urn:STRING>
                        <urn:STRING urn:reference="CFGBAYERN@15.1400:procedureaccessdefinition" urn:index="1">acl-procedure</urn:STRING>
                        <urn:STRING urn:reference="custom.attribute" urn:index="1">custom-value</urn:STRING>
                      </urn:attrlist>
                    </urn:object>
                  </urn:queryresult>
                </urn:SOAPSearchResponse>
                """);
    }

    private String dfvResponse() {
        return soapEnvelope("""
                <urn:SOAPSearchResponse>
                  <urn:queryresult>
                    <urn:object>
                      <urn:objname>subject-area</urn:objname>
                      <urn:objaddress>COO.SUBJECT.AREA</urn:objaddress>
                      <urn:attrlist>
                        <urn:STRING urn:reference="%s" urn:index="1">%s</urn:STRING>
                      </urn:attrlist>
                    </urn:object>
                  </urn:queryresult>
                </urn:SOAPSearchResponse>
                """.formatted(FULL_REFERENCE, DFV_ATTRIBUTE));
    }

    private String emptySearchResponse() {
        return soapEnvelope("""
                <urn:SOAPSearchResponse>
                  <urn:queryresult/>
                </urn:SOAPSearchResponse>
                """);
    }

}
