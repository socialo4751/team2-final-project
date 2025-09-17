package kr.or.ddit.cs.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class PraiseListController {

	@GetMapping("/praise")
	public String praise() {
		return "cs/praise";
	}
}
