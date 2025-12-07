package board;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class BoardDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // RowMapper
    private RowMapper<BoardVO> boardRowMapper = new RowMapper<BoardVO>() {
        @Override
        public BoardVO mapRow(ResultSet rs, int rowNum) throws SQLException {
            BoardVO b = new BoardVO();
            b.setSeq(rs.getInt("seq"));
            b.setTitle(rs.getString("title"));
            b.setWriter(rs.getString("writer"));
            b.setContent(rs.getString("content"));
            b.setRegdate(rs.getTimestamp("regdate"));
            b.setCnt(rs.getInt("cnt"));
            return b;
        }
    };

    private static final String BOARD_INSERT =
            "INSERT INTO BOARD (title, writer, content) VALUES (?, ?, ?)";
    private static final String BOARD_UPDATE =
            "UPDATE BOARD SET title = ?, writer = ?, content = ? WHERE seq = ?";
    private static final String BOARD_DELETE =
            "DELETE FROM BOARD WHERE seq = ?";
    private static final String BOARD_GET =
            "SELECT * FROM BOARD WHERE seq = ?";
    private static final String BOARD_LIST =
            "SELECT * FROM BOARD ORDER BY seq DESC";

    // 글 추가
    public int insertBoard(BoardVO vo) {
        return jdbcTemplate.update(BOARD_INSERT,
                vo.getTitle(), vo.getWriter(), vo.getContent());
    }

    // 글 삭제
    public int deleteBoard(int seq) {
        return jdbcTemplate.update(BOARD_DELETE, seq);
    }

    // 글 수정
    public int updateBoard(BoardVO vo) {
        return jdbcTemplate.update(BOARD_UPDATE,
                vo.getTitle(), vo.getWriter(), vo.getContent(), vo.getSeq());
    }

    // 글 1개 조회
    public BoardVO getBoard(int seq) {
        return jdbcTemplate.queryForObject(BOARD_GET, boardRowMapper, seq);
    }

    // 글 목록
    public List<BoardVO> getBoardList() {
        return jdbcTemplate.query(BOARD_LIST, boardRowMapper);
    }

    // 검색 (제목/작성자)
    public List<BoardVO> searchBoards(String type, String keyword) {
        String column = "title";
        if ("writer".equals(type)) {
            column = "writer";
        }
        String sql = "SELECT * FROM BOARD WHERE " + column + " LIKE ? ORDER BY seq DESC";
        String pattern = "%" + keyword + "%";
        return jdbcTemplate.query(sql, boardRowMapper, pattern);
    }

    // 조회수 증가
    public void increaseCnt(int seq) {
        String sql = "UPDATE BOARD SET cnt = cnt + 1 WHERE seq = ?";
        jdbcTemplate.update(sql, seq);
    }
}
