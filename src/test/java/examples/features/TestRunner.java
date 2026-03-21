package examples.features;

import com.intuit.karate.junit5.Karate;

public class TestRunner {

    @Karate.Test
    Karate getApiTest() {
        return Karate.run("getApi").relativeTo(getClass());

    }

    @Karate.Test
    Karate putApiTest() {
        return Karate.run("putapi").relativeTo(getClass());

    }

     @Karate.Test
    Karate deleteApiTest() {
        return Karate.run("deleteapi").relativeTo(getClass());

    }

    @Karate.Test
    Karate jsonTest() {
        return Karate.run("json").relativeTo(getClass());

    }
    
}
