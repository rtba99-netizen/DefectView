USE DefectView;
GO

-- Patches
INSERT INTO Patches (patch_id, file_name, col, row, width, height, target_typ_id, target_typ_name, num_boxes, target_box, target_9, site, source_patch_id, created_time, mag, qawr, lot_no, design_id, region, cycles, status)
VALUES
('MSB_0000001',   'images/MSB_0000001.jpg',   10, 6, 700, 524,  3, 'crack ball', 1, 0,  'BC', 'MSB', NULL,           '2026-04-29 20:07:59', '5', '132418', 'CVLCQY2.11', 'Y6CP',  'Substrate', '500CYC', 'Y6CP BACK 12.4X15'),
('MSB_0000001_N', 'images/MSB_0000001_N.jpg', 11, 6, 700, 524, -1, 'NEG',        0, -1, 'BC', 'MSB', 'MSB_0000001', '2026-04-29 20:07:59', '5', '132418', 'CVLCQY2.11', 'Y6CP',  'Substrate', '500CYC', 'Y6CP BACK 12.4X15'),
('MSB_0000002',   'images/MSB_0000002.jpg',    1, 1, 700, 524,  1, 'crack',       3, 0,  'MC', 'MSB', NULL,           '2026-04-29 20:12:28', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000003',   'images/MSB_0000003.jpg',    1, 1, 700, 524,  1, 'crack',       3, 1,  'BL', 'MSB', NULL,           '2026-04-29 20:12:29', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000004',   'images/MSB_0000004.jpg',    1, 1, 700, 524,  1, 'crack',       3, 2,  'TC', 'MSB', NULL,           '2026-04-29 20:12:29', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000005',   'images/MSB_0000005.jpg',    2, 2, 700, 524,  1, 'crack',       3, 0,  'ML', 'MSB', NULL,           '2026-04-29 20:12:30', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000006',   'images/MSB_0000006.jpg',    2, 2, 700, 524, 12, 'ball_crack',  3, 2,  'BC', 'MSB', NULL,           '2026-04-29 20:12:30', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000007',   'images/MSB_0000007.jpg',    2, 2, 700, 524,  1, 'crack',       3, 2,  'TR', 'MSB', NULL,           '2026-04-29 20:12:45', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000008',   'images/MSB_0000008.jpg',    3, 2, 700, 524,  1, 'crack',       3, 1,  'MR', 'MSB', NULL,           '2026-04-29 20:12:54', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000009',   'images/MSB_0000009.jpg',    3, 2, 700, 524,  1, 'crack',       2, 0,  'BR', 'MSB', NULL,           '2026-04-29 20:13:03', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000010',   'images/MSB_0000010.jpg',    3, 2, 700, 524,  1, 'crack',       1, 0,  'BC', 'MSB', NULL,           '2026-04-29 20:13:03', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000011',   'images/MSB_0000011.jpg',    3, 2, 700, 524,  1, 'crack',       3, 0,  'TC', 'MSB', NULL,           '2026-04-29 20:13:27', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000012',   'images/MSB_0000012.jpg',    2, 2, 700, 524,  1, 'crack',       3, 0,  'BL', 'MSB', NULL,           '2026-04-30 17:48:15', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000013',   'images/MSB_0000013.jpg',    2, 2, 700, 524,  1, 'crack',       4, 1,  'BC', 'MSB', NULL,           '2026-04-30 17:48:17', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000014',   'images/MSB_0000014.jpg',    2, 2, 700, 524,  1, 'crack',       3, 2,  'BC', 'MSB', NULL,           '2026-04-30 17:48:17', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test'),
('MSB_0000015',   'images/MSB_0000015.jpg',    2, 2, 700, 524,  1, 'crack',       4, 3,  'MC', 'MSB', NULL,           '2026-04-30 17:48:17', '5', 'Q1',     'L1',         'DesID', 'Substrate', '250CYC', 'Recipe Test');
GO

-- Boxes
INSERT INTO Boxes (patch_id, typ_id, cls, accept, x, y, w, h, score, src)
VALUES
-- MSB_0000001
('MSB_0000001', 3, 'crack ball', 1, 242, 288, 186, 80, 1.0,    'manual'),
-- MSB_0000002
('MSB_0000002', 1, 'crack', 1, 248, 321, 28, 23, 0.7201, 'ai'),
('MSB_0000002', 1, 'crack', 1, 261, 237, 18, 19, 0.6189, 'ai'),
('MSB_0000002', 1, 'crack', 1, 347, 231, 19, 24, 0.5638, 'ai'),
-- MSB_0000003
('MSB_0000003', 1, 'crack', 1, 184, 484, 28, 23, 0.7201, 'ai'),
('MSB_0000003', 1, 'crack', 1, 197, 400, 18, 19, 0.6189, 'ai'),
('MSB_0000003', 1, 'crack', 1, 283, 394, 19, 24, 0.5638, 'ai'),
-- MSB_0000004
('MSB_0000004', 1, 'crack', 1, 164, 186, 28, 23, 0.7201, 'ai'),
('MSB_0000004', 1, 'crack', 1, 177, 102, 18, 19, 0.6189, 'ai'),
('MSB_0000004', 1, 'crack', 1, 263,  96, 19, 24, 0.5638, 'ai'),
-- MSB_0000005
('MSB_0000005',  1, 'crack',      1, 162, 217, 17,  38, 0.6777, 'ai'),
('MSB_0000005',  1, 'crack',      0, 164,  89, 14,  35, 0.6340, 'ai'),
('MSB_0000005', 12, 'ball_crack', 1, 286, 229, 105, 160, 0.5532, 'ai'),
-- MSB_0000006
('MSB_0000006',  1, 'crack',      1, 240, 251, 17,  38, 0.6777, 'ai'),
('MSB_0000006',  1, 'crack',      0, 242, 123, 14,  35, 0.6340, 'ai'),
('MSB_0000006', 12, 'ball_crack', 1, 364, 263, 105, 160, 0.5532, 'ai'),
-- MSB_0000007
('MSB_0000007', 1, 'crack', 0, 541, 134, 45, 14, 0.6860, 'ai'),
('MSB_0000007', 1, 'crack', 0, 627, 192, 14, 31, 0.6737, 'ai'),
('MSB_0000007', 1, 'crack', 1, 627,  63, 15, 35, 0.6634, 'ai'),
-- MSB_0000008
('MSB_0000008', 1, 'crack', 0, 566, 238, 32, 12, 0.6564, 'ai'),
('MSB_0000008', 1, 'crack', 1, 508, 291, 14, 31, 0.6547, 'ai'),
('MSB_0000008', 1, 'crack', 0, 513, 164, 11, 31, 0.6378, 'ai'),
-- MSB_0000009
('MSB_0000009', 1, 'crack', 1, 558, 338, 19, 38, 0.6619, 'ai'),
('MSB_0000009', 1, 'crack', 1, 617, 285, 34, 15, 0.6426, 'ai'),
-- MSB_0000010
('MSB_0000010', 1, 'crack', 1, 278, 455, 34, 15, 0.6426, 'ai'),
-- MSB_0000011
('MSB_0000011', 1, 'crack', 1, 328,  90, 32, 12, 0.6564, 'ai'),
('MSB_0000011', 1, 'crack', 1, 270, 143, 14, 31, 0.6547, 'ai'),
('MSB_0000011', 1, 'crack', 0, 275,  16, 11, 31, 0.6378, 'ai'),
-- MSB_0000012
('MSB_0000012', 1, 'crack', 1, 137, 443, 22, 16, 0.6610, 'ai'),
('MSB_0000012', 1, 'crack', 1,  12, 438, 30, 15, 0.6355, 'ai'),
('MSB_0000012', 1, 'crack', 1,  80, 371, 15, 31, 0.6344, 'ai'),
-- MSB_0000013
('MSB_0000013', 1, 'crack', 1, 414, 344, 22, 16, 0.6610, 'ai'),
('MSB_0000013', 1, 'crack', 1, 289, 339, 30, 15, 0.6355, 'ai'),
('MSB_0000013', 1, 'crack', 1, 357, 272, 15, 31, 0.6344, 'ai'),
('MSB_0000013', 1, 'crack', 1, 355, 396, 17, 35, 0.6221, 'ai'),
-- MSB_0000014
('MSB_0000014', 1, 'crack', 1, 473, 480, 22, 16, 0.6610, 'ai'),
('MSB_0000014', 1, 'crack', 1, 348, 475, 30, 15, 0.6355, 'ai'),
('MSB_0000014', 1, 'crack', 1, 416, 408, 15, 31, 0.6344, 'ai'),
-- MSB_0000015
('MSB_0000015', 1, 'crack', 1, 351, 145, 22, 16, 0.6610, 'ai'),
('MSB_0000015', 1, 'crack', 1, 226, 140, 30, 15, 0.6355, 'ai'),
('MSB_0000015', 1, 'crack', 1, 294,  73, 15, 31, 0.6344, 'ai'),
('MSB_0000015', 1, 'crack', 1, 292, 197, 17, 35, 0.6221, 'ai');
GO
