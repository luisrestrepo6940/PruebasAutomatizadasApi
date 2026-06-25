package com.automation.apis.runners;

import com.intuit.karate.junit5.Karate;

class RunnerApiTest {
    @Karate.Test
    Karate testAll() {
        String tags = System.getProperty("karate.tags");
        Karate runner = Karate.run("classpath:com/automation/apis/features");
        if (tags != null && !tags.trim().isEmpty()) {
            runner = runner.tags(tags);
        }
        return runner;
    }
}
