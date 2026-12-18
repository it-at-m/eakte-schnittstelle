import org.junit.platform.suite.api.ConfigurationParameter;
import org.junit.platform.suite.api.IncludeEngines;
import org.junit.platform.suite.api.SelectClasspathResource;
import org.junit.platform.suite.api.Suite;

import static io.cucumber.core.options.Constants.FILTER_TAGS_PROPERTY_NAME;
import static io.cucumber.core.options.Constants.PLUGIN_PROPERTY_NAME;

@Suite
@IncludeEngines("cucumber")
@SelectClasspathResource("features")
@ConfigurationParameter(key = PLUGIN_PROPERTY_NAME,
        value="json:target/cucumber-reports/Cucumber.json, html:target/cucumber-reports/Cucumber.html")
//Alle REST EAI Tests laufen lassen
@ConfigurationParameter(key = FILTER_TAGS_PROPERTY_NAME, value = "@za_setzen")
public class RunCucumberTest {

}
