// src/components/ui/TemplateBar.jsx
import React, { useEffect, useState } from "react";
import api from "../../../api/axios";

export default function TemplateBar({ onSelectDesign }) {
  const [designs, setDesigns] = useState([]);
  const [loading, setLoading] = useState(true);
  const [err, setErr] = useState(null);

  useEffect(() => {
    let ignore = false;
    (async () => {
      try {
        setLoading(true);
        setErr(null);
       const res = await api.get("/start-up/design/api/admin-designs");
        if (!ignore) {
          if (Array.isArray(res.data)) setDesigns(res.data);
          else setErr("디자인 목록 형식 오류");
        }
      } catch (e) {
        if (!ignore) setErr("디자인 목록을 불러오지 못했습니다.");
      } finally {
        if (!ignore) setLoading(false);
      }
    })();
    return () => { ignore = true; };
  }, []);

  return (
    <div style={{ display: "flex", gap: 15 }}>
      {loading && <span style={{ color: "#777", minWidth: '150px' }}>불러오는 중…</span>}
      {err && <span style={{ color: "#d33", minWidth: '150px' }}>에러: {err}</span>}
      {!loading && !err && designs.length === 0 && (
        <span style={{ color: "#777", minWidth: '150px' }}>불러올 도면이 없습니다.</span>
      )}

      {!loading && designs.map((d) => (
        <div
          key={d.designId}
          onClick={() => onSelectDesign?.(d.designId)}
          title={d.designName} // ◀◀◀ 1. 마우스를 올리면 전체 이름이 보이도록 title 속성 추가
          onMouseOver={e => e.currentTarget.style.transform = 'scale(1.03)'}
          onMouseOut={e => e.currentTarget.style.transform = 'scale(1)'}
          style={{
            flexShrink: 0,
            width: '180px',
            height: '160px',
            display: 'flex',
            flexDirection: 'column',
            borderRadius: '8px',
            border: '1px solid #eee',
            cursor: 'pointer',
            transition: 'transform 0.2s',
            backgroundColor: '#f8f9fa',
            overflow: 'hidden'
          }}
        >
          {d.screenshotUrl && (
            <img
              src={`${import.meta.env.VITE_API_URL}${d.screenshotUrl}`}
              alt={d.designName}
              style={{
                width: '100%',
                height: '120px',
                objectFit: 'cover'
              }}
            />
          )}
          <div style={{
            flexGrow: 1,
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            padding: '0 8px', // 좌우 여백은 유지
            overflow: 'hidden' // overflow도 유지
          }}>
            <span style={{
              fontWeight: 'bold',      // TemplateBar는 600
              fontSize: '14px',
              // 'width'와 'textAlign' 속성을 제거합니다.
              whiteSpace: 'nowrap',
              overflow: 'hidden',
              textOverflow: 'ellipsis'
            }}>
              {d.designName}
            </span>
          </div>
        </div>
      ))}
    </div>
  );
}