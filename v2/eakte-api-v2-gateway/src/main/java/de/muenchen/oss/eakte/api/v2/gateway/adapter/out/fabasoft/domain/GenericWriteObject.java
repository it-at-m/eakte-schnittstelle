package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import com.fabasoft.schemas.universal.AggregateLineType;
import com.fabasoft.schemas.universal.AggregateListType;
import com.fabasoft.schemas.universal.EnumType;
import com.fabasoft.schemas.universal.ObjectPointerType;
import com.fabasoft.schemas.universal.ObjectType;
import com.fabasoft.schemas.universal.StringListType;
import com.fabasoft.schemas.universal.StringType;
import java.math.BigInteger;
import java.util.List;
import lombok.Getter;

@Getter
public class GenericWriteObject extends RWObject {
    private static final String MLNAME_REFERENCE = "COOELAK@1.1001:objmlname";
    private static final String MLNAME_VALUE_REFERENCE = "COOSYSTEM@1.1:langstring";
    private static final String LANG_REFERENCE = "COOSYSTEM@1.1:language";
    private static final String LANG_DE_COO = "COO.15.1400.1.28711";

    private final ObjectType objectType;

    public GenericWriteObject(final String coo) {
        super();
        objectType = new ObjectType();
        objectType.setObjaddress(coo);
    }

    public String getObjectCoo() {
        return objectType.getObjaddress();
    }

    public void setMlNameDe(final String value) {
        final AggregateListType aggregateListType = new AggregateListType();
        aggregateListType.setReference(MLNAME_REFERENCE);
        final AggregateLineType aggregateLineType = new AggregateLineType();
        // language
        final ObjectPointerType objectPointerTypeLang = new ObjectPointerType();
        objectPointerTypeLang.setReference(LANG_REFERENCE);
        objectPointerTypeLang.setValue(LANG_DE_COO);
        aggregateLineType.getOBJECT().add(objectPointerTypeLang);
        // value
        final StringType stringTypeValue = new StringType();
        stringTypeValue.setReference(MLNAME_VALUE_REFERENCE);
        stringTypeValue.setValue(value);
        aggregateLineType.getSTRING().add(stringTypeValue);
        aggregateListType.getAGGREGATE().add(aggregateLineType);
        objectType.getAGGREGATELIST().add(aggregateListType);
    }

    public void setString(final AttributeReferenceI reference, final String value) {
        validateType(reference, AttributeType.STRING);
        validateNoParent(reference);
        final StringType stringType = new StringType();
        stringType.setReference(reference.getReference());
        stringType.setValue(value);
        objectType.getSTRING().add(stringType);
    }

    public void setStringList(final AttributeReferenceI reference, final List<String> value) {
        validateType(reference, AttributeType.STRINGLIST);
        validateNoParent(reference);
        final StringListType stringListType = new StringListType();
        stringListType.setReference(reference.getReference());
        stringListType.getSTRING().addAll(value.stream().map(i -> {
            final StringType stringType = new StringType();
            stringType.setValue(i);
            return stringType;
        }).toList());
        objectType.getSTRINGLIST().add(stringListType);
    }

    public void setStringListAsString(final AttributeReferenceI reference, final String value) {
        setStringList(reference, List.of(value.split("\n")));
    }

    public void setEnum(final AttributeReferenceI reference, final BigInteger value) {
        validateType(reference, AttributeType.ENUM);
        validateNoParent(reference);
        final EnumType enumType = new EnumType();
        enumType.setReference(reference.getReference());
        enumType.setValue(value);
        objectType.getENUM().add(enumType);
    }

    public void setObject(final AttributeReferenceI reference, final String value) {
        validateType(reference, AttributeType.OBJECT);
        validateNoParent(reference);
        final ObjectPointerType objectPointerType = new ObjectPointerType();
        objectPointerType.setReference(reference.getReference());
        objectPointerType.setValue(value);
        objectType.getOBJECT().add(objectPointerType);
    }

    public boolean isEmpty() {
        return objectType.getSTRING().isEmpty()
                && objectType.getSTRINGLIST().isEmpty()
                && objectType.getENUM().isEmpty()
                && objectType.getENUMLIST().isEmpty()
                && objectType.getOBJECT().isEmpty()
                && objectType.getOBJECTLIST().isEmpty()
                && objectType.getDATE().isEmpty()
                && objectType.getDATETIME().isEmpty()
                && objectType.getINTEGER().isEmpty()
                && objectType.getFLOAT().isEmpty()
                && objectType.getBOOLEAN().isEmpty()
                && objectType.getBOOLEANLIST().isEmpty()
                && objectType.getCONTENT().isEmpty()
                && objectType.getCONTENTLIST().isEmpty()
                && objectType.getAGGREGATE().isEmpty()
                && objectType.getAGGREGATELIST().isEmpty();
    }
}
