/*
 * Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
 * der Landeshauptstadt München, 2023
 */
package services;

import org.junit.Assert;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Properties;

public class PropertyService {

    public static String getPropertyFromFile(String nameOfPropertiesFile, String propertyName){
        Path resourceDirectory = Paths.get("src", "test", "resources");
        String absolutePath = resourceDirectory.toFile().getAbsolutePath();
        try (InputStream input = Files.newInputStream(Paths.get(absolutePath + "/properties/" + nameOfPropertiesFile + ".properties"))) {

            Properties prop = new Properties();
            prop.load(input);

            String result = prop.getProperty(propertyName);

            if(result == null){
                Assert.fail();
                throw new NullPointerException("Value '" + propertyName + "' doesn't exists in properties file '" + nameOfPropertiesFile+ ".properties'");
            }
            return result;

        } catch (IOException ex) {
            Assert.fail();
            System.err.println("Sorry, unable to find the properties file: " + nameOfPropertiesFile+ ".properties");
            ex.printStackTrace();
        }
        return null;
    }

}
