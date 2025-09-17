package kr.or.ddit.vo;

import lombok.Data;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.time.LocalDate;
import java.util.Collection;
import java.util.List;
import java.util.stream.Collectors;

@Data
public class UsersVO implements UserDetails {
    private String email;
    private String password;
    private String name;
    private LocalDate createdAt;
    private String enabled;  // 'Y' or 'N'
    private String imgUrl;

    //중첩된 자바빈
    private List<UsersAuthVO> usersAuthVOList;

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        // usersAuthVOList가 null이거나 비어있을 경우를 대비하여 기본 권한을 주거나,
        // 빈 컬렉션을 반환하도록 처리할 수 있습니다.
        if (usersAuthVOList == null || usersAuthVOList.isEmpty()) {
            // 기본 권한을 부여하거나, 상황에 따라 빈 리스트를 반환할 수 있습니다.
            // 예시: List.of(new SimpleGrantedAuthority("ROLE_USER"));
            return List.of(new SimpleGrantedAuthority("ROLE_USER")); // 기본적으로 사용자 권한 부여
        }
        return usersAuthVOList.stream()
            .map(auth -> new SimpleGrantedAuthority(auth.getAuth())) // UsersAuthVO에서 권한 문자열을 가져옴
            .collect(Collectors.toList());
    }

    @Override
    public String getUsername() {
        return email;
    }

    //사용자의 패스워드 반환
    @Override
    public String getPassword() {
        return password;
    }

    //계정 만료 여부 반환
    @Override
    public boolean isAccountNonExpired() {
        //만료되었는지 확인하는 로직
        return true; //true -> 만료되지 않았음
    }

    //계정 잠금 여부 반환
    @Override
    public boolean isAccountNonLocked() {
        //계정 잠금되었는지 확인하는 로직
        return true; //true -> 잠금되지 않았음
    }

    //패스워드의 만료 여부 반환
    @Override
    public boolean isCredentialsNonExpired() {
        //패스워드가 만료되었는지 확인하는 로직
        return true; //true -> 만료되지 않았음
    }

    //계정 사용 가능 여부 반환
    @Override
    public boolean isEnabled() {
        //계정의 사용 가능한지 확인하는 로직
        return true; //true -> 사용 가능
    }
}