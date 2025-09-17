package kr.or.ddit.market.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import lombok.extern.slf4j.Slf4j;

//사용자 입장에서 상권 / 시장 이라는 의미로 : market
@RequestMapping("/market")
@Slf4j
@Controller
public class MarketController {
	
	//(1) 간단분석
	//MarketAnalysis_Simple.jsp 는 화면정의서 용이라 아래 리포트 파트까지만 있으면 다 연결되어있음
	@GetMapping("/simple")
	public String MarketSimple() {
		
		return "market/simple";
	}
	
	//(2) 상세분석
	//MarketAnalysis_Detailed.jsp 는 화면 정의서 용이라 레이어링 파트까지만 있으면 다 연결되어있음
	@GetMapping("/detailed")
	public String MarketDetailed() {
		
		return "market/detailed";
	}
	

	
	
}
