Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4BE606A339
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m7rZtWXf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgGEA-0002vt-BS; Wed, 23 Dec 2026 01:53:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tong.ho@amd.com>)
 id 1xgGE8-0002vH-8c; Wed, 23 Dec 2026 01:53:32 -0500
Received: from mail-westus3azlp170120001.outbound.protection.outlook.com
 ([2a01:111:f403:c107::1] helo=PH8PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tong.ho@amd.com>)
 id 1xgGE5-0001oA-GH; Wed, 23 Dec 2026 01:53:31 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ooRdlwXgOYwDJd6fd5cP/rjp/nWXuXm3j9EMTlTYuNw8iWX7AT9stYTd9DpN9U+5Rr6QeP7A5yd7UBLIL5o42CUnb3rcntNGMjVXQEeku/C+N796yVHmMUArrPRCET1i4qbMyYsvYpNJvHDoRCp6ziiZ3K5gPxBEbvuacdPLZbQur6kA/ZlFe820EOIeSW0XtAyC6FDD0d9zdmZNuKVxPOSWBu9LTQsCeM/SRZ83fB/bd45jdvhU5DvYlwbq6tSGTVHTx3Acylv5YBP6fXWEFDeev99b48EqljNOZ444Ax5vV994eSV80GE8lSKHtNExQNiEEM7Z76mEGjA9JMquMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=flAEEaK4XQNLHwytWUX+r4JYOchpvmns7fG9ihVGgcg=;
 b=hJc4/GVvGqqkehGbEvhs7rZY0gXnS82ewA/MFIj7JFDVU5Mk0Gu0C30oSkXBARw0l8iHEpzWFCc4h97kb++hF+qcSyA8cY31fAhmzH4NNloFnQ6D1D+bJYfGKEZ7vqoNeXQ633fjpb4mqYOVI50jJOpJC8blHRqQR7RdqK1B61NnbE3rc9S3w5kZPBRg0Rc22Ggvrilaertkz8I/mBN0aKSNCchOQpQ129UmVApgXtgLTxsveRfB1qclDFgm3FtNmIlAV1E+VnDvc/xbxrS3pmLaciSpc7MkABELalc29rzeXCX3es/DXzYgpe2/zOoTTEZLpip4+IwlOwSgItCdbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=flAEEaK4XQNLHwytWUX+r4JYOchpvmns7fG9ihVGgcg=;
 b=m7rZtWXfcNsD5l/Ps6ZFc5F/2Jk+4XDKvlK+lqMLIx9Axx8OFDTcWCTN3Vr+5h4zYCXXXUklcohESbyjZxGKiwCEA4lu1q9a0pZV5722XZvgwNu/50HPu5pSyxhSWP1BwuU+ESJUcooby/zvT5mvhGNRsNVzssuW96rTF9k2D44=
Received: from CH0P223CA0025.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::23)
 by BN7PPF39B20C1D8.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6cc) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 06:53:23 +0000
Received: from CH3PEPF00024581.namprd04.prod.outlook.com
 (2603:10b6:610:116:cafe::2b) by CH0P223CA0025.outlook.office365.com
 (2603:10b6:610:116::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 06:53:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH3PEPF00024581.mail.protection.outlook.com (10.167.252.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 06:53:22 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 00:53:22 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 22:53:22 -0800
Received: from xhdtongh40x.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 00:53:20 -0600
From: Tong Ho <tong.ho@amd.com>
To: <qemu-devel@nongnu.org>
CC: Tong Ho <tong.ho@amd.com>, Niraj Gandhi <niraj.gandhi@amd.com>, "Peter
 Maydell" <peter.maydell@linaro.org>, <qemu-arm@nongnu.org>
Subject: [PATCH] target/arm: Fix AT S1E*W + HD to permit writes to clean DBM
 pages
Date: Wed, 23 Dec 2026 06:52:33 +0000
Message-ID: <20261223065233.2571085-1-tong.ho@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF00024581:EE_|BN7PPF39B20C1D8:EE_
X-MS-Office365-Filtering-Correlation-Id: af9ede22-9a87-416e-fd88-08df60c16fc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|6133799003|18002099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: ytYn2DWIPnx38mX0jKhA26nozRgT84BXhM4cIbpPSyqk85tWrQAs2Om6OoZ+wTzilxlHHsDJi0QRnEavCS9E9c2QgPOIFFHdb+hTRme5rysxgXPjj0FRuAh1iLTA9GjyUK2KmctfNss+rgrJalJUiMkE/lil2TeV0sJ954bXgP2Ky6LHPVTCa5YJmQKTZ/zIjz1jxAYcvbyyFEFwVMKs7APZlCoGZ4PoeqtzWaaWvM/+gPuor23UnIqp9pvJxeOqXjEfsSqEVhKqvJlVaplv1v/seya3IRCwQoJY0qF4n3G2J+ZSa+SgeSLqYUd3WxLU9lGTwkFSJ79gyzF+iXKi8vQ/kitrl1l23jK3VOFMkMdErJ09NK0/xnuC7nw4AlEH0soPgTNQzfNSsWF9qaQdHZfUEkKTcpjdqMDjNXuWMaLHkvlQLxdFjdfm/+iAzEMf+FGjk7U29tiWtNQ+8b8tSpoAdORlzcu/AvUc22jTMrCnlJu9H17/MHnhCYtVIw4/tsBIhy6AsH9saKzVO6Kjhr5LnKRuQeQCCha+rKNLOcXh1UPzzaHklxs0Unrdy1DnFDASdfhuu9u1apEkojzpCPvnFusq2Q3F1qgOY0xUU2hjfQoX5jiLqL79Le09t+gcVgeDhj8Yc8Ltw25J3cxWtWnCWbiGKMaW2YEZdkbHtuT1rhtPG8mrBZ3P0exRs6/ZGllWdYuWExhJ5CFF67drBw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(6133799003)(18002099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ckirBm/2uwYym6UB7SXpONcd2X+yk3MXmKcu+BJ5TOZXstZO5Hw23td2BqKEaYFHFpRXRVN+PEgEIfdRqEcFbeqG6FziheyWks8zxBoxpqslpeHgb/DmAXH7lyU6GP7Syu75RmUQFulEXRIDMiHF1DSVw58wgMOHHiYDVNtwYHB95fTVVx+UlOEmwj1RggM9hv2rr3feLPhNZ3hLbxX+h5y4tkjeo8GQAhSYbAs+pAazMe80UTNMshB9pHGatVM6IuYBd0KktvPwPrTsND89C95+t7lRsU9jscqHYgnejfSN2pe7Aww2QbajNRkTfe389u5HPIaSLNSsDuoRreHFcyjU7m+wTXJTkuoNe4nggvtvEnkI5odKG3KYgSwuSXcydHffao/C3Xbt/ejpvHGrhEY5sn0QoFcM+gsVqygYNFPxxp99iek0KgBxoRoa+Gf3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:53:22.9591 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af9ede22-9a87-416e-fd88-08df60c16fc6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF00024581.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF39B20C1D8
Received-SPF: pass client-ip=2a01:111:f403:c107::1;
 envelope-from=tong.ho@amd.com;
 helo=PH8PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In FEAT_HAFDBS with HD (TCR_ELx [40] or VTCR_EL2 [40]) enabled, insn
AT S1E*W/S12E*W should report write permitted (PAR_EL1.F = 0) when
translating a clean DBM page marked as read-only, but skipping PTE
update.

Until now, this "promotion on write-check" is only handled when the
check is triggered by an actual store operation, which is required
to also update PTE.

Signed-off-by: Niraj Gandhi <niraj.gandhi@amd.com>
Signed-off-by: Tong Ho <tong.ho@amd.com>
---
 target/arm/ptw.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index d6ccc86113..64d3d52801 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -2290,15 +2290,37 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
                 new_descriptor &= ~(1ull << 7); /* clear AP[2] */
             }
         }
+
+        /* Extract attributes from the (modified) descriptor */
+        attrs = new_descriptor
+                & (MAKE_64BIT_MASK(2, 10) | MAKE_64BIT_MASK(50, 14));
+    } else {
+        /*
+         * For AccessType_AT, the same HD-qualified pre-emptive set/clear
+         * of AP/S2AP bit (ARM DDI 0487N.a, section J1.2.702,
+         * AArch64_S1DirectBasePermission) is still needed, but only
+         * for calculating and reporting of access permissions to
+         * PAR_EL1 and not for updating the PTE.
+         *
+         * So modify 'attrs', not 'new_descriptor'.
+         */
+        attrs = new_descriptor
+                & (MAKE_64BIT_MASK(2, 10) | MAKE_64BIT_MASK(50, 14));
+        if (param.hd
+            && extract64(descriptor, 51, 1)) { /* DBM */
+            if (regime_is_stage2(mmu_idx)) {
+                attrs |= 1ull << 7;    /* set S2AP[1] */
+            } else {
+                attrs &= ~(1ull << 7); /* clear AP[2] */
+            }
+        }
     }
 
     /*
-     * Extract attributes from the (modified) descriptor, and apply
-     * table descriptors. Stage 2 table descriptors do not include
+     * Apply table descriptors. Stage 2 table descriptors do not include
      * any attribute fields. HPD disables all the table attributes
      * except NSTable (which we have already handled).
      */
-    attrs = new_descriptor & (MAKE_64BIT_MASK(2, 10) | MAKE_64BIT_MASK(50, 14));
     if (!param.hpd) {
         attrs |= extract64(tableattrs, 0, 2) << 53;     /* XN, PXN */
         /*
-- 
2.43.0


