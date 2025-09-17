package kr.or.ddit.user.mapper;

import org.apache.ibatis.annotations.Mapper;
import kr.or.ddit.vo.RefreshTokenVO;

@Mapper
public interface RefreshTokenMapper {
    // ← 여기에 VO 파라미터를 받도록 시그니처를 바꿔주세요
    int insert(RefreshTokenVO refreshToken);

    RefreshTokenVO findByToken(String token);
    int deleteByToken(String token);
    int deleteByEmail(String email);
}