import puppeteer from 'puppeteer';
import fs from 'fs';
import path from 'path';

// 터미널에 입력시 node generate-plan-views.js
// + public/models/table/OfficeTable 1000 600 -> OfficeTable 포함한 파일 전부
// + public/models/table 1000 600 -> public/models/table 폴더 내 모든 파일
// + public/models/table/OfficeTable_01.glb 1000 600 -> OfficeTable_01.glb 파일 하나만

// --- 설정 ---
// 기본 모델 폴더 경로를 설정합니다. (인자 없으면 기본값으로 사용)
const DEFAULT_MODELS_DIR = path.join(process.cwd(), 'public/data/models');
const TEMPLATE_FILE = `file://${path.join(process.cwd(), 'plan-view-template.html')}`;
// 기본 뷰포트 크기를 설정합니다. (인자 없으면 기본값으로 사용)
const DEFAULT_VIEWPORT = { width: 600, height: 600 };
// --- 설정 끝 ---

/**
 * 주어진 디렉토리에서 .glb 파일을 재귀적으로 찾습니다.
 * @param {string} dir - 검색할 디렉토리 경로
 * @returns {string[]} .glb 파일 경로 목록
 */
function findGlbFiles(dir) {
    let results = [];
    try {
        const list = fs.readdirSync(dir);
        list.forEach(file => {
            const filePath = path.join(dir, file);
            const stat = fs.statSync(filePath);
            if (stat && stat.isDirectory()) {
                results = results.concat(findGlbFiles(filePath));
            } else if (path.extname(filePath) === '.glb') {
                results.push(filePath);
            }
        });
    } catch (error) { console.error(`디렉토리를 읽는 중 오류 발생: ${dir}`, error); }
    return results;
}

/**
 * 터미널 인자를 파싱하여 기본 디렉토리, 필터 용어, 뷰포트 크기를 가져옵니다.
 *
 * @returns {{glbFilesToProcess: string[], viewport: {width: number, height: number}}}
 */
function parseArgs() {
    const args = process.argv.slice(2);

    let width = DEFAULT_VIEWPORT.width;
    let height = DEFAULT_VIEWPORT.height;
    let baseDir = DEFAULT_MODELS_DIR;
    let filterTerm = null;

    // 1. 마지막 두 인자가 숫자인 경우 width와 height로 파싱
    if (args.length >= 2 && !isNaN(parseInt(args[args.length - 1], 10)) && !isNaN(parseInt(args[args.length - 2], 10))) {
        height = parseInt(args.pop(), 10);
        width = parseInt(args.pop(), 10);
    }

    // 2. 남은 인자를 기반으로 baseDir와 filterTerm 결정
    if (args.length > 0) {
        const inputPath = args[0];
        const fullInputPath = path.join(process.cwd(), inputPath);

        if (fs.existsSync(fullInputPath)) {
            const stat = fs.statSync(fullInputPath);
            if (stat.isDirectory()) {
                // 인자가 유효한 디렉토리인 경우, 해당 디렉토리를 baseDir로 설정
                baseDir = fullInputPath;
                filterTerm = null; // 필터 없음
            } else if (path.extname(fullInputPath).toLowerCase() === '.glb') {
                // 인자가 특정 .glb 파일인 경우, 해당 파일만 처리하도록 바로 반환
                return {
                    glbFilesToProcess: [fullInputPath],
                    viewport: { width, height }
                };
            } else {
                // 인자가 존재하지만 .glb 파일이나 디렉토리가 아닌 경우 (예: 'public/models/table/OfficeTable')
                // 이를 baseDir와 filterTerm으로 분리 시도
                console.warn(`경고: '${inputPath}'는 유효한 디렉토리나 .glb 파일이 아닙니다. 이름 필터로 처리합니다.`);
                const lastSegment = path.basename(inputPath);
                const dirSegment = path.dirname(inputPath);

                if (dirSegment === '.') { // 디렉토리 부분이 없는 경우 (예: 'OfficeTable')
                    filterTerm = lastSegment;
                    baseDir = DEFAULT_MODELS_DIR; // 기본 모델 디렉토리에서 필터링
                } else { // 디렉토리 부분이 있는 경우 (예: 'public/models/table/OfficeTable')
                    const potentialBaseDir = path.join(process.cwd(), dirSegment);
                    if (fs.existsSync(potentialBaseDir) && fs.statSync(potentialBaseDir).isDirectory()) {
                        baseDir = potentialBaseDir;
                        filterTerm = lastSegment;
                    } else {
                        console.warn(`경고: '${dirSegment}' 기본 디렉토리를 찾을 수 없습니다. '${inputPath}'를 전체 이름 필터로 시도합니다.`);
                        filterTerm = inputPath; // 전체를 필터로 사용 (기본 디렉토리에서 검색)
                        baseDir = DEFAULT_MODELS_DIR;
                    }
                }
            }
        } else {
            // 인자로 주어진 경로가 존재하지 않는 경우 (예: 'public/models/table/OfficeTable')
            // 이를 baseDir와 filterTerm으로 분리 시도
            const lastSegment = path.basename(inputPath);
            const dirSegment = path.dirname(inputPath);

            if (dirSegment === '.') { // 디렉토리 부분이 없는 경우 (예: 'OfficeTable')
                filterTerm = lastSegment;
                baseDir = DEFAULT_MODELS_DIR; // 기본 모델 디렉토리에서 필터링
            } else { // 디렉토리 부분이 있는 경우 (예: 'public/models/table/OfficeTable')
                const potentialBaseDir = path.join(process.cwd(), dirSegment);
                if (fs.existsSync(potentialBaseDir) && fs.statSync(potentialBaseDir).isDirectory()) {
                    baseDir = potentialBaseDir;
                    filterTerm = lastSegment;
                } else {
                    console.warn(`경고: '${dirSegment}' 기본 디렉토리를 찾을 수 없습니다. '${inputPath}'를 전체 이름 필터로 시도합니다.`);
                    filterTerm = inputPath; // 전체를 필터로 사용 (기본 디렉토리에서 검색)
                    baseDir = DEFAULT_MODELS_DIR;
                }
            }
        }
    }

    // baseDir에서 모든 GLB 파일을 찾음
    let glbFiles = findGlbFiles(baseDir);

    // filterTerm이 있으면 파일 이름에 필터 적용
    if (filterTerm) {
        const lowerCaseFilterTerm = filterTerm.toLowerCase();
        glbFiles = glbFiles.filter(filePath =>
            path.basename(filePath, '.glb').toLowerCase().includes(lowerCaseFilterTerm)
        );
    }

    // 중복 경로 제거
    glbFiles = [...new Set(glbFiles)];

    return {
        glbFilesToProcess: glbFiles,
        viewport: { width, height }
    };
}

async function generatePlanViews() {
    console.log('평면도 이미지 생성을 시작합니다...');

    const { glbFilesToProcess, viewport } = parseArgs();

    if (glbFilesToProcess.length === 0) {
        console.log('처리할 GLB 파일이 없습니다. 스크립트를 종료합니다.');
        return;
    }

    console.log(`뷰포트 크기: ${viewport.width}x${viewport.height}`);
    console.log(`총 ${glbFilesToProcess.length}개의 모델을 처리합니다.`);

    const browser = await puppeteer.launch({
        headless: "new",
        args: ['--allow-file-access-from-files']
    });
    const page = await browser.newPage();
    await page.setViewport(viewport);
    await page.setCacheEnabled(false);

    for (const glbPath of glbFilesToProcess) {
        const modelRelativePath = path.relative(process.cwd(), glbPath).replace(/\\/g, '/');

        // 저장 경로 public/data/models -> public/data/models_planview
        const outputRelativePath = modelRelativePath
            .replace('public/data/models', 'public/data/models_planview')
            .replace('.glb', '.png');

        const outputPath = path.join(process.cwd(), outputRelativePath);

        console.log(`- 생성 중: ${modelRelativePath}`);

        try {
            await page.goto(TEMPLATE_FILE);
            await page.evaluate((modelPath, width, height) => window.renderModel(modelPath, width, height), modelRelativePath, viewport.width, viewport.height);
            await page.waitForSelector('#screenshot-ready', { timeout: 30000 });

            const canvas = await page.$('#renderer-canvas');
            if (canvas) {
                fs.mkdirSync(path.dirname(outputPath), { recursive: true });
                await canvas.screenshot({
                  path: outputPath,
                  omitBackground: true,
                  clip: {
                    x: 0,
                    y: 0,
                    width: viewport.width,
                    height: viewport.height,
                  }
                });
                console.log(`  > 저장 완료: ${outputRelativePath}`);
            }
        } catch (error) {
            console.error(`  ! 에러 발생: ${modelRelativePath}`, error.message);
        }
    }

    await browser.close();
    console.log('모든 작업이 완료되었습니다.');
}

generatePlanViews();