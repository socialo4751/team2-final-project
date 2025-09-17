package kr.or.ddit.cs.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Slf4j
@Controller
public class NoticeDetailController {

	@GetMapping("/noticeDetail")
	public String noticeDetail() {
		return "cs/noticeDetail";
	}
}
