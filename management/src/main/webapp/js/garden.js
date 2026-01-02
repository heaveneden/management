// 3D情绪花园主文件
class EmotionGarden {
    constructor() {
        this.scene = null;
        this.camera = null;
        this.renderer = null;
        this.flowers = [];
        this.raycaster = new THREE.Raycaster();
        this.mouse = new THREE.Vector2();
        this.selectedFlower = null;
        this.diaryData = [];
        
        this.init();
        this.animate();
        this.bindEvents();
    }
    
    init() {
        // 创建场景
        this.scene = new THREE.Scene();
        this.scene.background = new THREE.Color(0xf0f8ff);
        
        // 创建相机
        this.camera = new THREE.PerspectiveCamera(
            75,
            document.getElementById('gardenCanvas').clientWidth / document.getElementById('gardenCanvas').clientHeight,
            0.1,
            1000
        );
        this.camera.position.set(20, 15, 20);
        this.camera.lookAt(0, 0, 0);
        
        // 创建渲染器
        this.renderer = new THREE.WebGLRenderer({ antialias: true });
        this.renderer.setSize(
            document.getElementById('gardenCanvas').clientWidth,
            document.getElementById('gardenCanvas').clientHeight
        );
        this.renderer.shadowMap.enabled = true;
        this.renderer.shadowMap.type = THREE.PCFSoftShadowMap;
        
        document.getElementById('gardenCanvas').appendChild(this.renderer.domElement);
        
        // 添加光源
        this.addLights();
        
        // 创建地面
        this.createGround();
        
        // 创建日历网格
        this.createCalendarGrid();
        
        // 加载日记数据
        this.loadDiaryData();
        
        // 响应窗口大小变化
        window.addEventListener('resize', () => this.onWindowResize());
    }
    
    addLights() {
        // 环境光
        const ambientLight = new THREE.AmbientLight(0xffffff, 0.6);
        this.scene.add(ambientLight);
        
        // 方向光（太阳光）
        const directionalLight = new THREE.DirectionalLight(0xffffff, 0.8);
        directionalLight.position.set(10, 20, 5);
        directionalLight.castShadow = true;
        directionalLight.shadow.mapSize.width = 2048;
        directionalLight.shadow.mapSize.height = 2048;
        directionalLight.shadow.camera.near = 0.5;
        directionalLight.shadow.camera.far = 50;
        directionalLight.shadow.camera.left = -20;
        directionalLight.shadow.camera.right = 20;
        directionalLight.shadow.camera.top = 20;
        directionalLight.shadow.camera.bottom = -20;
        this.scene.add(directionalLight);
        
        // 点光源（补光）
        const pointLight = new THREE.PointLight(0xffffff, 0.3);
        pointLight.position.set(-10, 10, -10);
        this.scene.add(pointLight);
    }
    
    createGround() {
        const groundGeometry = new THREE.PlaneGeometry(50, 50);
        const groundMaterial = new THREE.MeshStandardMaterial({ 
            color: 0xe0f2f1, 
            roughness: 0.8,
            metalness: 0.2
        });
        const ground = new THREE.Mesh(groundGeometry, groundMaterial);
        ground.rotation.x = -Math.PI / 2;
        ground.position.y = -0.1;
        ground.receiveShadow = true;
        this.scene.add(ground);
    }
    
    createCalendarGrid() {
        const gridSize = 7;
        const cellSize = 2;
        const gridGeometry = new THREE.PlaneGeometry(gridSize * cellSize, gridSize * cellSize);
        
        // 创建网格材质
        const gridMaterial = new THREE.MeshStandardMaterial({ 
            color: 0xffffff, 
            transparent: true,
            opacity: 0.9,
            roughness: 0.5
        });
        
        const grid = new THREE.Mesh(gridGeometry, gridMaterial);
        grid.rotation.x = -Math.PI / 2;
        grid.position.y = 0;
        grid.receiveShadow = true;
        this.scene.add(grid);
        
        // 添加网格线
        const gridHelper = new THREE.GridHelper(
            gridSize * cellSize,
            gridSize,
            0xe0e0e0,
            0xf5f5f5
        );
        gridHelper.position.y = 0.01;
        this.scene.add(gridHelper);
        
        // 添加日期标签
        this.addDateLabels(gridSize, cellSize);
    }
    
    addDateLabels(gridSize, cellSize) {
        const loader = new THREE.FontLoader();
        
        // 使用默认字体
        loader.load('https://threejs.org/examples/fonts/helvetiker_regular.typeface.json', (font) => {
            const fontSize = 0.3;
            const textMaterial = new THREE.MeshBasicMaterial({ color: 0x757575 });
            
            // 星期标签
            const weekdays = ['日', '一', '二', '三', '四', '五', '六'];
            for (let i = 0; i < weekdays.length; i++) {
                const textGeometry = new THREE.TextGeometry(weekdays[i], {
                    font: font,
                    size: fontSize,
                    height: 0.05
                });
                
                const text = new THREE.Mesh(textGeometry, textMaterial);
                text.position.set(
                    -gridSize * cellSize / 2 + i * cellSize + cellSize / 2,
                    0.1,
                    gridSize * cellSize / 2 + cellSize
                );
                text.rotation.y = Math.PI;
                textGeometry.center();
                this.scene.add(text);
            }
            
            // 周数标签
            for (let i = 0; i < 4; i++) {
                const textGeometry = new THREE.TextGeometry(`第${i+1}周`, {
                    font: font,
                    size: fontSize,
                    height: 0.05
                });
                
                const text = new THREE.Mesh(textGeometry, textMaterial);
                text.position.set(
                    -gridSize * cellSize / 2 - cellSize,
                    0.1,
                    gridSize * cellSize / 2 - i * cellSize - cellSize / 2
                );
                text.rotation.y = Math.PI / 2;
                textGeometry.center();
                this.scene.add(text);
            }
        });
    }
    
    createFlower(x, z, mood, diaryId) {
        const flowerGroup = new THREE.Group();
        
        // 根据情绪选择颜色
        let petalColor, centerColor;
        switch (mood) {
            case 'happy':
                petalColor = 0xFFD54F;
                centerColor = 0xFFA000;
                break;
            case 'calm':
                petalColor = 0x64B5F6;
                centerColor = 0x1976D2;
                break;
            case 'sad':
                petalColor = 0x9575CD;
                centerColor = 0x5E35B1;
                break;
            case 'angry':
                petalColor = 0xEF5350;
                centerColor = 0xC62828;
                break;
            default:
                petalColor = 0x81C784;
                centerColor = 0x388E3C;
        }
        
        // 创建花茎
        const stemGeometry = new THREE.CylinderGeometry(0.05, 0.05, 2);
        const stemMaterial = new THREE.MeshStandardMaterial({ color: 0x4CAF50 });
        const stem = new THREE.Mesh(stemGeometry, stemMaterial);
        stem.position.y = 1;
        stem.castShadow = true;
        flowerGroup.add(stem);
        
        // 创建叶子
        const leafGeometry = new THREE.SphereGeometry(0.2, 8, 8);
        const leafMaterial = new THREE.MeshStandardMaterial({ color: 0x66BB6A });
        
        const leaf1 = new THREE.Mesh(leafGeometry, leafMaterial);
        leaf1.position.set(0.3, 1.2, 0);
        leaf1.rotation.z = Math.PI / 4;
        leaf1.castShadow = true;
        flowerGroup.add(leaf1);
        
        const leaf2 = new THREE.Mesh(leafGeometry, leafMaterial);
        leaf2.position.set(-0.3, 0.8, 0);
        leaf2.rotation.z = -Math.PI / 4;
        leaf2.castShadow = true;
        flowerGroup.add(leaf2);
        
        // 创建花瓣
        const petalCount = 8;
        const petalGeometry = new THREE.SphereGeometry(0.3, 8, 8);
        const petalMaterial = new THREE.MeshStandardMaterial({ 
            color: petalColor,
            roughness: 0.3
        });
        
        for (let i = 0; i < petalCount; i++) {
            const petal = new THREE.Mesh(petalGeometry, petalMaterial);
            const angle = (i / petalCount) * Math.PI * 2;
            petal.position.set(
                Math.cos(angle) * 0.5,
                2.2,
                Math.sin(angle) * 0.5
            );
            petal.rotation.y = angle;
            petal.castShadow = true;
            flowerGroup.add(petal);
        }
        
        // 创建花心
        const centerGeometry = new THREE.SphereGeometry(0.2, 8, 8);
        const centerMaterial = new THREE.MeshStandardMaterial({ 
            color: centerColor,
            roughness: 0.2,
            metalness: 0.3
        });
        const center = new THREE.Mesh(centerGeometry, centerMaterial);
        center.position.y = 2.2;
        center.castShadow = true;
        flowerGroup.add(center);
        
        // 设置花朵位置
        flowerGroup.position.set(x, 0, z);
        
        // 添加自定义属性
        flowerGroup.userData = { diaryId: diaryId, mood: mood };
        
        this.scene.add(flowerGroup);
        this.flowers.push(flowerGroup);
    }
    
    loadDiaryData() {
        // 模拟从服务器获取日记数据
        // 实际项目中应该通过AJAX请求获取
        this.diaryData = [
            { did: 1, content: "今天天气很好，心情也很棒！", mood: "happy", logDate: "2026-01-01" },
            { did: 2, content: "完成了一个重要的项目，感到很平静。", mood: "calm", logDate: "2026-01-03" },
            { did: 3, content: "遇到了一些困难，心情有点低落。", mood: "sad", logDate: "2026-01-05" },
            { did: 4, content: "和朋友吵架了，感觉很生气。", mood: "angry", logDate: "2026-01-07" },
            { did: 5, content: "收到了礼物，非常开心！", mood: "happy", logDate: "2026-01-10" },
            { did: 6, content: "今天休息得很好，很放松。", mood: "calm", logDate: "2026-01-12" },
            { did: 7, content: "工作压力很大，有点难过。", mood: "sad", logDate: "2026-01-15" },
            { did: 8, content: "运动了一下，感觉很舒服。", mood: "calm", logDate: "2026-01-18" }
        ];
        
        this.renderFlowers();
        this.updateMoodStats();
    }
    
    renderFlowers() {
        // 清除现有花朵
        this.flowers.forEach(flower => {
            this.scene.remove(flower);
        });
        this.flowers = [];
        
        const gridSize = 7;
        const cellSize = 2;
        const startX = -gridSize * cellSize / 2 + cellSize / 2;
        const startZ = gridSize * cellSize / 2 - cellSize / 2;
        
        // 遍历日记数据，生成花朵
        this.diaryData.forEach(diary => {
            const date = new Date(diary.logDate);
            const day = date.getDate();
            const weekDay = date.getDay(); // 0-6，0是周日
            const weekNumber = Math.ceil(day / 7) - 1;
            
            // 计算坐标
            const x = startX + weekDay * cellSize;
            const z = startZ - weekNumber * cellSize;
            
            // 创建花朵
            this.createFlower(x, z, diary.mood, diary.did);
        });
    }
    
    updateMoodStats() {
        // 统计各情绪数量
        const stats = {
            happy: 0,
            calm: 0,
            sad: 0,
            angry: 0
        };
        
        this.diaryData.forEach(diary => {
            if (stats[diary.mood] !== undefined) {
                stats[diary.mood]++;
            }
        });
        
        // 更新页面统计
        document.querySelector('.mood-item:nth-child(1) .mood-count').textContent = stats.happy;
        document.querySelector('.mood-item:nth-child(2) .mood-count').textContent = stats.calm;
        document.querySelector('.mood-item:nth-child(3) .mood-count').textContent = stats.sad;
        document.querySelector('.mood-item:nth-child(4) .mood-count').textContent = stats.angry;
    }
    
    bindEvents() {
        // 鼠标移动事件
        document.getElementById('gardenCanvas').addEventListener('mousemove', (event) => {
            this.onMouseMove(event);
        });
        
        // 鼠标点击事件
        document.getElementById('gardenCanvas').addEventListener('click', (event) => {
            this.onMouseClick(event);
        });
        
        // 刷新按钮事件
        document.getElementById('refreshBtn').addEventListener('click', () => {
            this.loadDiaryData();
        });
        
        // 关闭详情按钮事件
        document.getElementById('closeDetail').addEventListener('click', () => {
            document.getElementById('diaryDetail').style.display = 'none';
        });
    }
    
    onMouseMove(event) {
        const rect = event.target.getBoundingClientRect();
        this.mouse.x = ((event.clientX - rect.left) / rect.width) * 2 - 1;
        this.mouse.y = -((event.clientY - rect.top) / rect.height) * 2 + 1;
        
        // 更新射线
        this.raycaster.setFromCamera(this.mouse, this.camera);
        
        // 检测碰撞
        const intersects = this.raycaster.intersectObjects(this.flowers, true);
        
        // 重置所有花朵缩放
        this.flowers.forEach(flower => {
            flower.scale.set(1, 1, 1);
        });
        
        // 高亮选中的花朵
        if (intersects.length > 0) {
            const flower = intersects[0].object.parent;
            if (flower.userData.diaryId) {
                flower.scale.set(1.1, 1.1, 1.1);
                this.selectedFlower = flower;
                event.target.style.cursor = 'pointer';
            }
        } else {
            this.selectedFlower = null;
            event.target.style.cursor = 'default';
        }
    }
    
    onMouseClick(event) {
        if (this.selectedFlower) {
            const diaryId = this.selectedFlower.userData.diaryId;
            const diary = this.diaryData.find(d => d.did === diaryId);
            
            if (diary) {
                this.showDiaryDetail(diary);
            }
        }
    }
    
    showDiaryDetail(diary) {
        document.getElementById('diaryTitle').textContent = '日记详情';
        document.getElementById('diaryDate').textContent = diary.logDate;
        document.getElementById('diaryText').textContent = diary.content;
        document.getElementById('diaryDetail').style.display = 'flex';
    }
    
    onWindowResize() {
        const canvas = document.getElementById('gardenCanvas');
        this.camera.aspect = canvas.clientWidth / canvas.clientHeight;
        this.camera.updateProjectionMatrix();
        this.renderer.setSize(canvas.clientWidth, canvas.clientHeight);
    }
    
    animate() {
        requestAnimationFrame(() => this.animate());
        
        // 让花朵轻微摆动
        this.flowers.forEach((flower, index) => {
            const time = Date.now() * 0.001;
            flower.rotation.y = Math.sin(time + index) * 0.05;
            flower.position.y = Math.sin(time * 2 + index) * 0.1;
        });
        
        this.renderer.render(this.scene, this.camera);
    }
}

// 页面加载完成后初始化
window.addEventListener('DOMContentLoaded', () => {
    new EmotionGarden();
});
