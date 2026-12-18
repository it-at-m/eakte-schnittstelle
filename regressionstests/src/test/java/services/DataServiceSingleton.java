package services;


import java.util.HashMap;
import java.util.Map;

public final class DataServiceSingleton {

    private static DataServiceSingleton INSTANCE;
    private final Map<String, String> savedData;

    private DataServiceSingleton(){
        this.savedData = new HashMap<>();
    }

    public static DataServiceSingleton getInstance(){
        if(INSTANCE == null){
            INSTANCE = new DataServiceSingleton();
        }
        return INSTANCE;
    }

    public void addData(String key, String value){
        this.savedData.put(key, value);
    }

    public String getData(String key){
        String value = this.savedData.get(key);
        if(value == null){
            throw new NullPointerException("Value '" + key + "' isn't saved in DataService. Did you add the test step or the tag in feature file that saved the data?");
        }
        return value;
    }

    public void clearData(){
        this.savedData.clear();
    }
}
