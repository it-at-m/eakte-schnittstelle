/*
 * Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
 * der Landeshauptstadt München, 2023
 */
package steps.helpers;

import services.DataServiceSingleton;

import java.util.HashMap;
import java.util.List;

public class Helper {

    /**
     * Check if element is in list
     * @param list of elements
     * @param values from searched object
     * @return true if element is in list else false
     */
    public static boolean isElementInList(List<HashMap<String, Object>> list, HashMap<String, Object> values){
        if(!list.isEmpty() && !values.isEmpty()){
            for (HashMap<String, Object> elem : list) {
                boolean foundElement = true;
                for (String key : elem.keySet()) {
                    //check if key exists in values
                    // there are maybe parameter in list element that are not in values (e.g. cooid) because we can't know this
                    if(values.get(key) != null){
                        if(!elem.get(key).equals(values.get(key))){
                            foundElement = false;
                            break;
                        }
                    }
                }
                if(foundElement){
                    return true;
                }
            }
        }
        return false;
    }

    /**
     * Check if the list from response is the expected list
     * @param returnedList list from response
     * @param requiredList list that is required
     * @return true if returned list (from response) has same elements in required list
     */
    public static boolean isReturnedListTheExpectedList(List<HashMap<String, Object>> returnedList, List<List<String>> requiredList){
        if((!requiredList.isEmpty() && returnedList.isEmpty()) || (requiredList.isEmpty() && !returnedList.isEmpty())){
            return false;
        }
        List<String> headerRow = requiredList.get(0);
        for(int i = 1; i < requiredList.size(); i++){
            List<String> currentRow = requiredList.get(i);
            HashMap<String, Object> currentRowAsHashMap = Converter.convertValuesToHashMap(headerRow, currentRow);
            if(!isElementInList(returnedList, currentRowAsHashMap)){
                return false;
            }
        }
        return true;
    }

    /**
     * If the values are saved in DataService (as Tag in feature file or saved in a step), we request the value from this service.
     * All values are remarked with curly brackets, e.g. "{cooid}"
     * @param value that will contain curly brackets
     * @return the value that was saved in DataService
     */
    public static String getValueFromDataServiceIfExists(String value){
        if(value.startsWith("{") && value.endsWith("}")){
            //value will be used from DataService
            return DataServiceSingleton.getInstance().getData(value.substring(1, value.length() - 1));
        }else if(value.contains("{") && value.contains("}")){
            String replacedId = Helper.getValueFromDataServiceIfExists(value.substring(value.indexOf("{"), value.indexOf("}") + 1));
            String replacedString = value.substring(0, value.indexOf("{")) + replacedId + value.substring(value.indexOf("}") + 1);
            if(replacedString.contains("{") && replacedString.contains("}")){
                //call the method again if there are multiple placeholder in the string
                return getValueFromDataServiceIfExists(replacedString);
            }else{
                return replacedString;
            }
        }
        return value;
    }

    /**
     * Remove the last brackets () with content from title (these are the information from DMS)
     * @param title the title of object
     * @return the title with removed DMS information
     */
    public static String removeGeneratedDmsInformationInTitle(String title){
        return title.substring(0, title.lastIndexOf("(") - 1);
    }
}
