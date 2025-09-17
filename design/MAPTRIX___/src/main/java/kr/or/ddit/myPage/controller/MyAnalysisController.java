package kr.or.ddit.myPage.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class MyAnalysisController {
	
	@GetMapping("/myAnalysis")
	public String myAnalysis() {
		
		return "myPage/myAnalysis";
	}
}
