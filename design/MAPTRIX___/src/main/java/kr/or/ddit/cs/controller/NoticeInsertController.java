package kr.or.ddit.cs.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Slf4j
@Controller
public class NoticeInsertController {

	@GetMapping("/noticeInsert")
	public String noticeInsert() {
		return "cs/noticeInsert";
	}
}
