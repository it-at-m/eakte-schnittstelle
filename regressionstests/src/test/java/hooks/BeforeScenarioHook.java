package hooks;


import helper.RequestHelper;
import io.cucumber.java.Before;
import io.cucumber.java.BeforeAll;
import io.cucumber.java.Scenario;
import io.restassured.RestAssured;
import services.DataServiceSingleton;
import steps.resteai.CommonRequests;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;

public class BeforeScenarioHook {

    private final String nameOfTagThatSavedData = "SpeicherDaten";
    @Before
    public void beforeScenario(Scenario scenario){
        RestAssured.useRelaxedHTTPSValidation();
        RequestHelper.resetParameters();
        //clear the map of data service
        DataServiceSingleton.getInstance().clearData();

        //save all data that was added as tag in a feature file (before keyword feature or before scenario)
        for(String tag : scenario.getSourceTagNames()){
            if(tag.contains(nameOfTagThatSavedData)){
                //get the key and value pair
                KeyValuePair pair = extractKeyValuePair(tag);
                if(pair != null){
                    DataServiceSingleton.getInstance().addData(pair.getKey(), pair.getValue());
                }
            }
        }
        CommonRequests commonRequests = new CommonRequests();
        commonRequests.hookInitialisieren();
    }

    @BeforeAll
    public static void createTestFile() throws IOException
    {
        File file = new File("src/test/resources/testdocuments/Test_520MB.dat");
        if (!file.exists()) {
            try (RandomAccessFile raf = new RandomAccessFile(file, "rw")) {
                raf.setLength(520L * 1024 * 1024);
            }
        }
    }

    /**
     * Get the input tag and extract the key value pair. The key and value pair was saved in brackets
     * e.g. @SpeichereDaten(example,12345567789)
     * @param tag on the feature or scenario
     * @return key and value pair that was saved on tag
     */
    private KeyValuePair extractKeyValuePair(String tag){
        String keyValueAsString = tag.substring(tag.indexOf("(") + 1, tag.length() - 1);
        String[] splitKeyValuePair = keyValueAsString.split("\\s*,\\s*");
        if(splitKeyValuePair.length == 2){
            return new KeyValuePair(splitKeyValuePair[0], splitKeyValuePair[1]);
        }
        return null;
    }


}


final class KeyValuePair {
    private final String key;
    private final String value;

    public KeyValuePair(String key, String value) {
        this.key = key;
        this.value = value;
    }

    public String getKey() {
        return key;
    }

    public String getValue() {
        return value;
    }
}