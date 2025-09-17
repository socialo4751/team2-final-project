package kr.or.ddit;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@MapperScan("kr.or.ddit")
@SpringBootApplication
public class MaptrixAnalysisApplication {

    public static void main(String[] args) {
        SpringApplication.run(MaptrixAnalysisApplication.class, args);
    }

}
