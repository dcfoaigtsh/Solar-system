Solar System (Processing)
  一個以 Processing (P3D) 寫成的太陽系互動展示。支援滑鼠縮放/旋轉視角（PeasyCam），並可即時切換多種背景特效（星空、櫻花、雨滴、落葉、雪花）。
特色
  1.3D 太陽與行星：含自轉/公轉，行星貼圖可從 data/ 載入
  2.互動鏡頭：使用 PeasyCam 放大、縮小、拖曳
五種背景模式：
  星空（Stars）
  櫻花（Cherry Blossoms）
  雨滴（Rain Drops）
  落葉（Leaves）
  雪花（Snowflakes）
  可動態增加/減少行星數量
環境需求
  Processing 4.x（或 3.x 亦可）
  PeasyCam 函式庫
  安裝方式：Processing → Sketch → Import Library... → Add Library... → 搜尋 PeasyCam → 安裝
專案結構
  /your-repo
  ├─ solar_system.pde          # 主程式（含 setup/draw 與鍵盤控制）
  ├─ Planet.pde                # 行星類別（自轉/公轉/貼圖）
  ├─ Star.pde                  # 星空粒子
  ├─ Snowflake.pde             # 雪花粒子
  ├─ FallingLeaf.pde           # 落葉粒子
  ├─ Raindrop.pde              # 雨滴粒子
  ├─ CherryBlossom.pde         # 櫻花粒子
  └─ data/
     ├─ sun.jpg
     ├─ mercury.jpg
     ├─ venus.jpg
     ├─ earth.jpg
     ├─ mars.jpg
     ├─ jupiter.jpg
     ├─ saturn.jpg
     └─ uranus.jpg
如何執行
  下載或 git clone 此專案後，以 Processing 開啟 solar_system.pde。
  確認已安裝 PeasyCam。
  直接按 Run（▶）。
操作方式
  滑鼠：拖曳旋轉視角；滾輪縮放（PeasyCam）
  鍵盤
  1：星空模式
  2：櫻花模式
  3：雨滴模式
  4：落葉模式
  5：雪花模式
  O / o：增加行星數量（上限 7）
  P / p：減少行星數量（下限 1）
