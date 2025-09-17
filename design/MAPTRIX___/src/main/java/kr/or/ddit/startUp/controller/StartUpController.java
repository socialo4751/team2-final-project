package kr.or.ddit.startUp.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/startUp") 
public class StartUpController {

    // 1. 창업 메인 페이지
    // http://localhost/startUp/main
    @GetMapping("/main")
    public String startUpMain() {
        // 실제 JSP 파일 경로: /WEB-INF/views/startUp_main.jsp
        return "startUp/checklist/main"; 
    }

    // 2. 간편 체크리스트 관련
    @GetMapping("/checklist/main")
    public String checklistMain() {
        // 실제 JSP 파일 경로: /WEB-INF/views/startUp/checklist/simple_checklist_main.jsp
        return "startUp/checklist/simple_checklist_main";
    }

    @GetMapping("/checklist/test")
    public String checklistTest() {
        return "startUp/checklist/simple_checklist_test";
    }

    @GetMapping("/checklist/test/part1")
    public String checklistTestPart1() {
        return "startUp/checklist/simple_checklist_test_question_part1";
    }

    @GetMapping("/checklist/test/part2")
    public String checklistTestPart2() {
        return "startUp/checklist/simple_checklist_test_question_part2";
    }

    // 3. 상권 분석 및 도면 관련
    @GetMapping("/design/planner")
    public String storePlannerMain() {
        // 실제 JSP 파일 경로: /WEB-INF/views/startUp/design/store_planner_main.jsp
        return "startUp/design/store_planner_main";
    }

    @GetMapping("/design/2d-tool")
    public String designTool2D() {
        return "startUp/design/2d_design_tool";
    }
    
    // 4. 멘토링 게시판 관련
    @GetMapping("/mentoring/list")
    public String mentoringList() {
        // 실제 JSP 파일 경로: /WEB-INF/views/startUp/mentoringboard/mentoring_list.jsp
        return "startUp/mentoringboard/mentoring_list";
    }

    @GetMapping("/mentoring/detail")
    public String mentoringDetail() {
        return "startUp/mentoringboard/mentoring_detail";
    }

    @GetMapping("/mentoring/insert")
    public String mentoringInsert() {
        return "startUp/mentoringboard/mentoring_insert";
    }

    // 5. 쇼케이스 관련
    @GetMapping("/showcase/list")
    public String showcaseList() {
        // 실제 JSP 파일 경로: /WEB-INF/views/startUp/showcase/showcase_list.jsp
        return "startUp/showcase/showcase_list";
    }

    @GetMapping("/showcase/detail")
    public String showcaseDetail() {
        return "startUp/showcase/showcase_detail";
    }

    @GetMapping("/showcase/insert")
    public String showcaseInsert() {
        return "startUp/showcase/showcase_insert";
    }
}