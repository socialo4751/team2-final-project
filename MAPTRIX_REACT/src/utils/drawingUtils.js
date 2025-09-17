// src/utils/drawingUtils.js

/**
 * 현재 도면 데이터를 JSON 파일로 저장합니다.
 * @param {Object} data - 저장할 도면 데이터 (points, selectedTileOption, openings, placedFurnitureItems 등)
 * @param {string} filename - 저장될 파일 이름 (기본값: 'room_drawing.json')
 */
export const saveDrawingData = (data, filename = 'room_drawing.json') => {
    try {
        // JavaScript 객체를 JSON 문자열로 변환합니다.
        // null, 2는 JSON.stringify의 선택적 인자로, 가독성을 위해 들여쓰기 2칸을 적용합니다.
        const jsonString = JSON.stringify(data, null, 2);

        // Blob 객체를 생성합니다. Blob은 변경 불가능한 원시 데이터입니다.
        // 'application/json' 타입으로 지정하여 브라우저가 JSON 파일임을 인식하게 합니다.
        const blob = new Blob([jsonString], { type: 'application/json' });

        // Blob 객체를 가리키는 URL을 생성합니다. 이 URL은 임시적입니다.
        const url = URL.createObjectURL(blob);

        // <a> 태그를 동적으로 생성하여 다운로드 링크로 활용합니다.
        const a = document.createElement('a');
        a.href = url; // 생성된 Blob URL을 href 속성에 할당합니다.
        a.download = filename; // 다운로드될 파일 이름을 지정합니다.

        // 생성된 <a> 태그를 문서의 body에 임시로 추가합니다.
        document.body.appendChild(a);

        // <a> 태그의 click() 메서드를 호출하여 파일 다운로드를 트리거합니다.
        a.click();

        // 다운로드가 시작된 후, 불필요한 <a> 태그를 문서에서 제거합니다.
        document.body.removeChild(a);

        // 생성된 Blob URL을 해제하여 메모리 누수를 방지합니다.
        URL.revokeObjectURL(url);

        console.log(`도면 데이터가 '${filename}' 파일로 저장되었습니다.`);
    } catch (error) {
        // 파일 저장 중 오류가 발생하면 콘솔에 오류 메시지를 출력합니다.
        console.error("도면 저장 중 오류 발생:", error);
        // 사용자에게 오류 메시지를 보여줄 수 있는 UI를 추가하는 것을 고려해볼 수 있습니다.
    }
};
