package kr.or.ddit.bizStats.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import lombok.extern.slf4j.Slf4j;

@RequestMapping("/bizStats")
@Slf4j
@Controller
public class BizStatsController {
	
	//(1) 트렌드 분석 
	//CommercialStats_Trend1.jsp 는 화면정의서 용이라 Trend2만 있으면 다 연결되어있음
	@GetMapping("/trends")
	public String BizStatsTrends() {
		
		return "bizStats/trends";
	}
	
	//(2) 상권 지표 분석
	//CommercialStats_IndicatorAnalysis.jsp
	@GetMapping("/indicators")
	public String BizStatsIndicators() {
		
		return "bizStats/indicators";
	}
	
	//(3) 창업 폐업수 차트
	//CommercialStats_BizOpenCloseChart.jsp
	@GetMapping("/openClose")
	public String BizStatsOpenClose() {
		
		return "bizStats/openClose";
	}
	
	//(4) 유명 프랜차이즈 상권 지도
	//CommercialStats_FranchiseMap.jsp
	@GetMapping("/franchises")
	public String BizStatsFranchises() {
		
		return "bizStats/franchises";
	}
	
	//(5) API  및 데이터 제공
	//CommercialStats_API_Data.jsp
	@GetMapping("/API")
	public String BizStatsAPI() {
		
		return "bizStats/API";
	}
	
}
