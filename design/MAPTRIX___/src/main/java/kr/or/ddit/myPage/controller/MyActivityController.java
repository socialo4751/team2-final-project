package kr.or.ddit.myPage.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class MyActivityController {
	
	@GetMapping("/myActivity")
	public String myActivity() {
		
		return "myPage/myActivity";
	}
}
