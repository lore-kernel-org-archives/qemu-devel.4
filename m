Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E478E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=rUbbnNET
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBV-00023S-Fs; Wed, 23 Dec 2026 15:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBJ-0001yz-RW; Wed, 23 Dec 2026 15:43:30 -0500
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBI-0002xJ-1D; Wed, 23 Dec 2026 15:43:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n7OEOsatDKElL3nGG1b1cHPr2xELcYtDCTny0hlIQWge1bex6j6xKPe0++4kA5pjrK8Cg/bPv9H10BdUtOMOVvjoWZgZq9kT0T+W4TKuORIouE10pHMoiTHCWqni74o6R+IVLNyIvLYmuxW9GFcc9QUYeaTi/Pmju0ObQmZU9+lbmT668Q9YozBdtpyEU/W0dZfWEUOTjXOOAP+qglMeuQSvqzu3N9hF7g/9VLFAb9IM98TzQmR5YpaPpdddXSEYTRv3EAHxwSsaVOGyuHULnUToK5fp84fOvdKlGDHkjm0fiyUtuBUKOBJJ4/HsT5I/IECaiEaj5y7RiWv+d2QBog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VnAFlgqqfdujAru6C1lScaC82QuftjWKSVrY5tyEpwA=;
 b=WsbMZdH1dQZn2jOr87H6cLadyD6M+BgF6Mt+8ECAiC0ybU0o4oIApL05bqFQ6fIop9Ey46A5is6+3x4fIdmkAYlmCr3RZSL0xSmiNFkrRB6xEq0jEnz80NIk1hKdJqFNnosJKFlcn07keadSajfeSzLzd9/lXlpt5RxH7lpaWl/aGAo5IDWDr2zs65P787REHi4XaPT42f9N8VGv+FmOm1u7nJwR6GvnJDHaQZoEpVouKhM23FRLJs/IQdQcBN1BJv1RiQQ7p0664/JV/gjWzljwLSdegGYe2vUJVTmF66jUrjd5puG+1f3q8C6MQeTRSRqvtQOQql6F8TyZTLacng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VnAFlgqqfdujAru6C1lScaC82QuftjWKSVrY5tyEpwA=;
 b=rUbbnNETz9a9Vub4HDhyOJNgCsOY7DMJJJbBo1lMiTde7E6e9vUDHpJcVEcKhopOJpUwrSE7Lf/rXWJ48oI2aAZGmnk584TvNw7SV/4kHkEhQnB1g3q8pj6wjRFP3BjjAFspvbM7y5ub6alvSWinXnVJtEyDVHswhZ5XxiUxQsSysVUi1b78KkSZm8M2c8N6meFYtLhS1O9KZ5y6RhVJvTtOfBHCamG8Tnt8J1TT+Nq019uc/LB95bPJHkbw6Gdgww7n8kGDDFXMqzVW01L+Lj1R8sW8dQyZiKaKSmFC64KEfFNHfQSCFmq0poQZd8dJqFvz10Z7H68El+ywcUlTXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by DU0PR08MB8931.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:23 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:23 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 03/10] parallels: mark a cleanly closed image with the closed
 signature
Date: Wed, 23 Dec 2026 22:42:56 +0200
Message-ID: <20261223204303.35939-4-andrey.drobyshev@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261223204303.35939-1-andrey.drobyshev@virtuozzo.com>
References: <20261223204303.35939-1-andrey.drobyshev@virtuozzo.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR04CA0045.eurprd04.prod.outlook.com
 (2603:10a6:802:2::16) To VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|DU0PR08MB8931:EE_
X-MS-PublicTrafficType: Email
client-request-id: 28a5baed-8ef6-4886-98a4-c862ce5ecb67
request-id: 9b08929a-4eee-4fca-08b6-08df613562a3
X-MS-Office365-Filtering-Correlation-Id: 9b08929a-4eee-4fca-08b6-08df613562a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|38350700014|261009223027099003|261021123027099003|261022115727099003|261022075727099003|261102123227099003|261026121527099003|261021121427099003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: f1/0lKTOPrYjHxNtCZe8Qxh9X+ZJrKCdip6vxz3chPmB535NcSgEtUC1guPOhDvSjLts/tHLMDBAUgaoiXaFGx4LJnoa5LJ+6iIArh2F/uxdGVvrNodx1omgRsG/Su4i35nKihWz2ix9fNoIGhFSWMW/7FNBkImrw4FfmwzGY9qIeAGaUU0IpQXQAoot8b3LVnJ5jT/UbFZI9flEQRA/ry5W3qZ8YpkgBL8CJyjm+UZn1aAX2mvzwxuUr2HBxK0mooufXhGE9S12O37dwrM0vJmDpIW5YChh+CJI9f8BulXsCl67uG/KW0AQycZ+nbExRpQezdpg5JxfOsSr4ARX1RA2YKjG1fSECawT6Q34H+vAosX66ZwVBcMac+y5l770cczQxyoAzXOHXrei9opW2CJ/Sv/YPWPR9AOfIN/EmNZrdYrUPcR9E+ZRC2aOEMsvLY+Ht6msOLFgj/n7OcFo07swP2lQF45U/emeRdbMwGOrIAd5R/O/QbmDoBxaAHw4Quggg+KEiXjSeM5jVuEbrT0Q0WrTJE1rvE7PweI+Shbzn0FTY28aWSNQGwvbQrjbSohIHMjK1+4ggcJwdEsZY/lfbG6ndP3sllMS6oBRAkXt8GYnvmZQy2CzdGBqrqsAxZv0lKvTSesnoDhTQMHIAJvTslRRgE55MQvWsxEcjyY90Bnc+Kh7/MsdjJfGwcwkUAu/0BjslESLsyz9TUgbjQkMhMBsC1ppfLU4Pednack=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(38350700014)(261009223027099003)(261021123027099003)(261022115727099003)(261022075727099003)(261102123227099003)(261026121527099003)(261021121427099003)(5023799004)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GxPOfvBZeNur0nQWPTby0sRpmB3HH6buV+oooaU8qR+6ul2A6nH+LxiRk+ld?=
 =?us-ascii?Q?wcrxKWxw6vudjdOGV3xV1cdXbYkWZYFEJ/CdlHt1InksrbYXw7KfrHjPlDPl?=
 =?us-ascii?Q?MV2pCw0edfZfYUaVIY4W3xusHxROSz8pFymOHQe1H9y1CAKdAXmnalalfuke?=
 =?us-ascii?Q?XWRueYY4TP1JlzTYGA8ClondSFDXlYpux2wM39CcGKqvzNEfo6TkRmixKq/C?=
 =?us-ascii?Q?8DJmbaOFMYq1cvi4+qD120fMDalDLdgPAUbHDiMWk2jjYVNnXg/eiQmYinkl?=
 =?us-ascii?Q?RbKzWp+NJPVPXczGucRu/VpIsGZVsMWLYihr6KpQJA01VHSNed1WEbrDq9L4?=
 =?us-ascii?Q?UmR5eUawp7K8hzsJHOPqJ6laPq/3UEVPTMplMERIK9lyZJxOBqQuNaij7ma+?=
 =?us-ascii?Q?n6hUt6xkcfu1wfy3fVzW9k9NvyOV20BRt+hWsHTsetRhdadONl4/+UWyT9gB?=
 =?us-ascii?Q?ydwYCiMW5AOIY/s7LzD6TGDB/NGyETcFvGkBXc47PWlZFM/l0ghEUe5SHj1A?=
 =?us-ascii?Q?1JX/WB5Vxg+PJq2CO/6JS/HYLRhd8OCBODAozHIMIMAlcKl32K8WJ3RlPb+d?=
 =?us-ascii?Q?bdBAg9i5pz78jcTY0RTvW96iX2NqrrRhodkCKqutLFzlqvj80L1SGKv9BIOh?=
 =?us-ascii?Q?2Vfdru2htj55XL6t83OHOH+xnSu01vPdC1njWfzFASCrqHWz7MrRspGnK0t3?=
 =?us-ascii?Q?n8tbC28K8qmvHZH+34/shb3xKTBwwLKM3D8YlEIzu2nDPC1Xc0THKRU1y/R2?=
 =?us-ascii?Q?D89tAC0XtuIWETvcBsRCqIcuArDOq3mcklpd2UD7AMIc7jLvZ3stpaULwUMA?=
 =?us-ascii?Q?33yHWckYOgG25tXNJch+wbyK/O5PDjUbDH5w6w4SbtKjC9iwB4jYiHcQOBor?=
 =?us-ascii?Q?CKhZsLWro6pW7nsib7WeCgRtK8Sy0KcTQE0MyE3SkGDV/YsJxVzVkazo1cno?=
 =?us-ascii?Q?COk0/YXgNQOF1uvAahCzWXDoue2fdCifdEZf6p6kbB0cM9zlc4MuJ4feizJW?=
 =?us-ascii?Q?aGNc3+7w4Eq4NZPJ5USJKk11xVsEhcvoY9zjlfpamB/u20cgrrjPP4MYAcYU?=
 =?us-ascii?Q?WnlnEmk5d1P3ijxvGvyhfzyZze/u7n5OuPPib2mdcPg/OmWqdSh6XelW4mFK?=
 =?us-ascii?Q?WKGTyMSA3c3H50M8VVyeoPMzLlQkaCJhcWGkahgR9mddDLEllsn/TQyCJzU8?=
 =?us-ascii?Q?VxGOVGARSh9CYzU3N1gl5Hlfjs1KGnT3tlNM2cp5H1Ks8fFvigS5pgYzCuSG?=
 =?us-ascii?Q?sds57JMkFZ//Z/IUePZHj3FQ3kRCp9tVmJgunRXm/CFNirZSjaq0yUlOQsF2?=
 =?us-ascii?Q?QlazjobTK7/1TStE5in8WdVyu+JTuao8wskNxkjcP79pAYvmda8dU1Z1nwJK?=
 =?us-ascii?Q?aWRrQRSf7tpeWMyEXlsOqk3idTXW0/LI36Hbz25DcSfWNfs1GgsOcLvEPHrr?=
 =?us-ascii?Q?sNUvQRdXZTkARu0VU1/u6IfeZx9A6q8KLtIEKskxRh6c1vBOZRCj8xqPmW/z?=
 =?us-ascii?Q?FJqEJbG12mxv6ZiUKnlGYWAnZ3jV2biUQQFFmX2ehFNvxb3AMuZ77DpxHF1p?=
 =?us-ascii?Q?bO7mLpnGIC7VobrrBJDWACvZMqAfFWDjOTNUf5t3LwG4/2bF0ktrJmIk4BrI?=
 =?us-ascii?Q?mmoR3tRJUCzGY9b043dxfTZad5b/zPQC8ej6y+wts0hhx8EpX27f248j/shU?=
 =?us-ascii?Q?laf3x1LnmWzeT703h4/7u+GcGw++BJtiOqhQ+xNCTiLfU1CMIyvDFIWrkvmH?=
 =?us-ascii?Q?5qIn45XiOh0yE7roZnvlmfL0xT7Wvcg=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b08929a-4eee-4fca-08b6-08df613562a3
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:22.7402 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /raTDEZs0qvF5+MWJtwHSagcskHptsL+KRqzIG3pve1Ii7jH3Kv1NFZl/oMJqJK7v2h2i0M/of5pn/fl3pjGJxA3T2yzeKZZJCwyN7U+5go=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8931
Received-SPF: pass client-ip=2a01:111:f403:c207::3;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=MRWPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Ivanov <alexander.ivanov@virtuozzo.com>

When the image is closed, parallels_inactivate() writes 0 into in_use.
The format says a closed image carries 0x312e3276 there, and 0 means
that the image was written by software which knows nothing of the
Format Extension.

ploop goes by that: it does not load the dirty bitmaps of an image with
0 in in_use. So once QEMU has had a ploop image open read-write, for
example for qemu-img check -r, the CBT stored in its Format Extension
is lost at the next mount.

Signed-off-by: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block/parallels.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/parallels.c b/block/parallels.c
index 3a6b98b7d38..66584e7afe2 100644
--- a/block/parallels.c
+++ b/block/parallels.c
@@ -51,6 +51,7 @@
 #define HEADER_MAGIC2 "WithouFreSpacExt"
 #define HEADER_VERSION 2
 #define HEADER_INUSE_MAGIC  (0x746F6E59)
+#define HEADER_CLOSED_MAGIC (0x312e3276)
 #define MAX_PARALLELS_IMAGE_FACTOR (1ull << 32)
 #define PARALLELS_HEADER_READ_CHUNK (64 * 1024 * 1024)
 
@@ -1597,7 +1598,7 @@ static int GRAPH_RDLOCK parallels_inactivate(BlockDriverState *bs)
         return leak;
     }
 
-    s->header->inuse = 0;
+    s->header->inuse = cpu_to_le32(HEADER_CLOSED_MAGIC);
     return parallels_update_header(bs);
 }
 
-- 
2.47.1


