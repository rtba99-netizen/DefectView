# DefectView 專案說明

## 專案目的

影像處理系統，用於缺陷（Defect）分析、AI 模型訓練及製程品質管理。

---

## 資料庫結構

### Patches（主表）

每筆代表一張影像圖片（Patch）。

| 欄位 | 類型 | 說明 |
|------|------|------|
| patch_id | NVARCHAR(50) PK | 唯一識別碼，例如 MSB_0000001 |
| file_name | NVARCHAR(200) | 圖片路徑，例如 images/MSB_0000001.jpg |
| col / row | INT | 原始影像欄/列位置（X/Y 方向） |
| width / height | INT | Patch 尺寸（700x524 像素） |
| target_typ_id | INT | 主缺陷類型 ID（AI 主標籤） |
| target_typ_name | NVARCHAR(100) NULL | 主缺陷名稱（顯示用途） |
| num_boxes | INT | 該 Patch 內缺陷數量 |
| target_box | INT | 主缺陷在 Boxes 中的索引（從 0 開始） |
| target_9 | NVARCHAR(10) NULL | 九宮格位置（TL/TR/C 等） |
| site | NVARCHAR(50) NULL | 資料來源站點，例如 MSB |
| source_patch_id | NVARCHAR(50) FK NULL | 來源 patch_id，用於負樣本對應 |
| created_time | DATETIME | 建立時間 |
| lot_no | NVARCHAR(50) NULL | 批號 |
| region | NVARCHAR(50) NULL | 區域 |
| cycles | NVARCHAR(50) NULL | 製程次數 |
| mag | NVARCHAR(50) NULL | 圖像資訊 |
| qawr | NVARCHAR(50) NULL | 製程參數 |
| design_id | NVARCHAR(50) NULL | 設計代碼 |
| status | NVARCHAR(200) NULL | 備註說明 |

---

### Boxes（子表）

每筆代表一個缺陷框（Bounding Box），與 Patches 為 1:N 關係。

| 欄位 | 類型 | 說明 |
|------|------|------|
| id | INT IDENTITY PK | 流水號 |
| patch_id | NVARCHAR(50) FK | 對應 Patches.patch_id |
| typ_id | INT | 缺陷類型 ID |
| cls | NVARCHAR(100) NULL | 缺陷名稱 |
| accept | BIT | 品質標記：true=OK，false=NG |
| x / y | INT | Box 左上角座標 |
| w / h | INT | Box 寬度 / 高度 |
| score | FLOAT NULL | AI 信心值 |
| src | NVARCHAR(50) NULL | 來源（ai / manual） |

---

## 資料關聯

```
Patches (1) ──────── (N) Boxes
         patch_id  ←→  patch_id
```

---

## 核心概念

- **typ_id**：缺陷類型，AI 模型主要學習目標，每種缺陷對應一種類型。
- **accept**：品質標記，`true`=可接受(OK)，`false`=不良(NG)，直接影響模型訓練與分析。
- **target_box**：每張 Patch 指定一個主缺陷，用於 AI 訓練聚焦。
- **source_patch_id**：負樣本關聯，FK 指向自身（Patches.patch_id）。

---

## 系統架構

**資料流**
```
CSV / JSON → 匯入 SQL Server → ASP.NET 查詢系統 → AI 訓練 / 報表分析
```

**查詢系統（ASP.NET）**
- 依缺陷類型查詢
- 依批號（lot_no）查詢
- 依區域（region）篩選
- NG/OK 分析

**AI 訓練**
- `typ_id`：分類標籤
- `accept`：品質輔助標籤
- 支援多標註（multi-box）

**報表分析**
- 缺陷分布統計
- NG 比例分析
- 製程品質分析

---

## 技術規格

- 資料庫：SQL Server（含 Index 優化）
- 後端：ASP.NET
- 影像尺寸：700 x 524 像素（標準 Patch 大小）
