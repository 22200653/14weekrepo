package board;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/board")
public class BoardController {

    @Autowired
    private BoardDAO boardDAO;

    // 루트 / → /board/list 로 리다이렉트 (index.jsp에서 처리해도 됨)
    // 이건 나중에 index.jsp로도 할 거라 생략해도 OK

    // 목록 + 검색
    @GetMapping("/list")
    public String list(@RequestParam(value = "type", required = false) String type,
                       @RequestParam(value = "keyword", required = false) String keyword,
                       Model model) {

        List<BoardVO> list;
        if (type != null && keyword != null && !keyword.trim().isEmpty()) {
            list = boardDAO.searchBoards(type, keyword.trim());
        } else {
            list = boardDAO.getBoardList();
        }

        model.addAttribute("posts", list);
        model.addAttribute("type", type);
        model.addAttribute("keyword", keyword);

        return "board/list";   // /WEB-INF/views/board/list.jsp
    }

    // 글쓰기 화면
    @GetMapping("/write")
    public String writeForm() {
        return "board/write";
    }

    // 글쓰기 처리
    @PostMapping("/write")
    public String write(BoardVO vo) {
        boardDAO.insertBoard(vo);
        return "redirect:/board/list";
    }

    // 상세보기
    @GetMapping("/view")
    public String view(@RequestParam("seq") int seq, Model model) {
        boardDAO.increaseCnt(seq);          // 조회수 증가
        BoardVO one = boardDAO.getBoard(seq);
        model.addAttribute("post", one);
        return "board/view";
    }

    // 수정 화면
    @GetMapping("/edit")
    public String editForm(@RequestParam("seq") int seq, Model model) {
        BoardVO one = boardDAO.getBoard(seq);
        model.addAttribute("post", one);
        return "board/edit";
    }

    // 수정 처리
    @PostMapping("/edit")
    public String edit(BoardVO vo) {
        boardDAO.updateBoard(vo);
        return "redirect:/board/view?seq=" + vo.getSeq();
    }

    // 삭제
    @GetMapping("/delete")
    public String delete(@RequestParam("seq") int seq) {
        boardDAO.deleteBoard(seq);
        return "redirect:/board/list";
    }
}
