package de.muenchen.oss.eakte.api.v2.gateway.adapter.out.fabasoft.domain;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.math.BigInteger;
import java.util.List;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;

class GenericWriteObjectTest {
    private final GenericWriteObject writeObject = new GenericWriteObject("coo");

    @Nested
    class SetString {
        @Test
        void givenStringAttribute_thenWriteReferenceAndValue() {
            writeObject.setString(VorgangAttribute.HINWEIS, "note");

            assertEquals(VorgangAttribute.HINWEIS.getReference(), writeObject.getObjectType().getSTRING().getFirst().getReference());
            assertEquals("note", writeObject.getObjectType().getSTRING().getFirst().getValue());
        }

        @Test
        void givenWrongTypeOrParent_thenRejectAttribute() {
            assertThrows(IllegalArgumentException.class, () -> writeObject.setString(VorgangAttribute.STATUS, "note"));
            assertThrows(IllegalArgumentException.class, () -> writeObject.setString(VorgangAttribute.TITEL_STRING, "note"));
            assertTrue(writeObject.isEmpty());
        }
    }

    @Nested
    class SetStringList {
        @Test
        void givenStringList_thenWriteReferenceAndValues() {
            writeObject.setStringList(VorgangAttribute.BETREFF, List.of("first", "second"));

            assertEquals(VorgangAttribute.BETREFF.getReference(), writeObject.getObjectType().getSTRINGLIST().getFirst().getReference());
            assertEquals(List.of("first", "second"), writeObject.getObjectType().getSTRINGLIST().getFirst().getSTRING().stream()
                    .map(com.fabasoft.schemas.universal.StringType::getValue).toList());
        }

        @Test
        void givenWrongType_thenRejectAttribute() {
            assertThrows(IllegalArgumentException.class, () -> writeObject.setStringList(VorgangAttribute.HINWEIS, List.of("note")));
        }
    }

    @Nested
    class SetStringListAsString {
        @Test
        void givenMultipleLines_thenWriteStringList() {
            writeObject.setStringListAsString(VorgangAttribute.BETREFF, "first\nsecond");

            assertEquals(List.of("first", "second"), writeObject.getObjectType().getSTRINGLIST().getFirst().getSTRING().stream()
                    .map(com.fabasoft.schemas.universal.StringType::getValue).toList());
        }
    }

    @Nested
    class SetEnum {
        @Test
        void givenEnumAttribute_thenWriteReferenceAndValue() {
            writeObject.setEnum(VorgangAttribute.STATUS, BigInteger.TEN);

            assertEquals(VorgangAttribute.STATUS.getReference(), writeObject.getObjectType().getENUM().getFirst().getReference());
            assertEquals(BigInteger.TEN, writeObject.getObjectType().getENUM().getFirst().getValue());
        }

        @Test
        void givenWrongType_thenRejectAttribute() {
            assertThrows(IllegalArgumentException.class, () -> writeObject.setEnum(VorgangAttribute.HINWEIS, BigInteger.TEN));
        }
    }

    @Nested
    class SetObject {
        @Test
        void givenObjectAttribute_thenWriteReferenceAndValue() {
            writeObject.setObject(VorgangAttribute.AKTE_ID, "coo");

            assertEquals(VorgangAttribute.AKTE_ID.getReference(), writeObject.getObjectType().getOBJECT().getFirst().getReference());
            assertEquals("coo", writeObject.getObjectType().getOBJECT().getFirst().getValue());
        }

        @Test
        void givenWrongType_thenRejectAttribute() {
            assertThrows(IllegalArgumentException.class, () -> writeObject.setObject(VorgangAttribute.HINWEIS, "coo"));
        }
    }

    @Nested
    class IsEmpty {
        @Test
        void givenObjectIdOnly_thenRemainEmpty() {
            assertEquals("coo", writeObject.getObjectCoo());
            assertTrue(writeObject.isEmpty());
        }

        @Test
        void givenAttribute_thenNotEmpty() {
            writeObject.setString(VorgangAttribute.HINWEIS, "note");

            assertFalse(writeObject.isEmpty());
        }
    }
}
