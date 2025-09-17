// src/AuthContext.js
import React, { useEffect,createContext, useContext, useState } from 'react';
import Cookies from 'js-cookie';

const apiUrl = import.meta.env.VITE_API_URL;

const AuthContext = createContext(null);

export const AuthProvider = ({ children }) => {
    // 실제 앱에서는 이 상태가 API 호출, localStorage 등에서 올 것입니다.
    const [isAuthenticated, setIsAuthenticated] = useState(false);
    const [user, setUser] = useState(null); // 예: { name: '홍길동', roles: ['USER'] }
    const [roles, setRoles] = useState([]);

    useEffect(() => {
        handleMe();
    }, []);

    const login = () => {
        window.location.href = apiUrl+":80/login?redirect=" + apiUrl + ":5173";
    };

    const logout = async() => {
        setIsAuthenticated(false);
        setUser(null);
        setRoles([]);
        // 실제 앱에서는 토큰/세션을 지울 것입니다.

        // ✅ 쿠키 삭제
        Cookies.remove('user');
        Cookies.remove('roles');

        await fetch(apiUrl+':80/api/user/logout', {
            method: 'POST',
            credentials: 'include' // 쿠키 포함
        });

        window.location.href = apiUrl+":80/login?redirect=" + apiUrl + ":5173"; // 또는 초기 화면으로
    };

    const hasRole = (role) => {
        console.log("User roles:", roles);
        //return roles.includes(role);
        if(roles[0] !== undefined && roles[0].authority === role){
            return true;
        }else{
            return false;
        }
    };

    async function handleMe() {
        console.log("handleMe called");
        const res = await fetch(apiUrl+'/api/user/me', {
            method: 'GET',
            credentials: 'include'
        });
        if (res.ok) {
            if(res.status === 200) {
                res.json().then( async (data) => {
                    setIsAuthenticated(true);
                    setUser({name :data.name,userId: data.userId});
                    setRoles(data.authorities);
                    
                    const userData = { name: data.name, userId: data.userId };
                    const roleData = data.authorities;
                    
                    // ✅ 쿠키에 저장
                    Cookies.set('user', JSON.stringify(userData));
                    Cookies.set('roles', JSON.stringify(roleData));
                })
            }
        }
    }

    return (
        <AuthContext.Provider value={{ isAuthenticated, user, roles, hasRole, login, logout }}>
            {children}
        </AuthContext.Provider>
    );
};

export const useAuth = () => useContext(AuthContext);