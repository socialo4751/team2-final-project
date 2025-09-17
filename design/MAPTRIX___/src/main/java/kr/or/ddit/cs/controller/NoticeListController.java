package kr.or.ddit.cs.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class NoticeListController {

	@GetMapping("/noticeList")
	public String noticeList() {
		return "cs/noticeList";
	}
}
