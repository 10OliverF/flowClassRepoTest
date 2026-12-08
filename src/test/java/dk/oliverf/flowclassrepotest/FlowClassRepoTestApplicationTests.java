package dk.oliverf.flowclassrepotest;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class FlowClassRepoTestApplicationTests {

    @Test
    void contextLoads() {
    }

    // Fail test
    @Test
    void failTest() {
        throw new RuntimeException("Fail test");
    }


}
