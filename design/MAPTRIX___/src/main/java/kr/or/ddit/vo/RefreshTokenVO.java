package kr.or.ddit.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Data
@NoArgsConstructor
@AllArgsConstructor      // ← 이 어노테이션이 3-args 생성자를 만들어 줍니다.
public class RefreshTokenVO {
    private String token;
    private String email;
    private Date expiresAt;

    @Override
    public String toString() {
        return "RefreshTokenVO{" +
                "token='" + token + '\'' +
                ", email='" + email + '\'' +
                ", expiresAt=" + expiresAt +
                '}';
    }
}
