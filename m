Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81F2606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=fowo4UEU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBX-00026N-EY; Wed, 23 Dec 2026 15:43:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBO-00020H-OJ; Wed, 23 Dec 2026 15:43:35 -0500
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBM-0003rZ-Vc; Wed, 23 Dec 2026 15:43:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GVe+mTzzuNu1a2Y7aUeiUFMLtAmY6dYocjYJzIMdUSf8Fn0EsZ7EvDT4uQln8+wweXtWAVzx3cnkk31Bm8MuXW1Sqlqf5FmDQB0T2AgytveOUDFoMrCEw2yfPj4iGe4/Wy7zdcdG/qQ7IovnG+OwLp5L7J7cRlf7bYUZQ00Z/mSHJi3S+K3hlCQjlsU7ZgnNOh7N7zcyosazm01LG2UqCu4R9mk4oB12MOMYwfUctOKFIWFHDakAqvM+tRS7mLI8enVFFY3HOVz1QJ7AStb3rLu17+KW7/uDq3v6AEgJwIs5+PitBkw/QtPGJTjX3WsRxfI2bjaSEx82P30SzTGWLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FGisMmEtuQnLMWgI3jQSHIeoFHXuQ4thUuyeWLKjcGM=;
 b=s0OdPfgc5Ji+h0gh0ieHLlkqB9N+jDiq2MzDqby86p+kaU9gjt9NRBxRuzZrOH15MsEPhmk9RBKDOTJyHGX888JspQ6l489XuEqd06U3KIG8TWUo2kTZ2msQTBBv7sDEvGJA+QhG/LYKMz59+BO9xKB9i8xrfiE8Kzaq10cQsVQMOv/ZiT4mY4J+73z8QzDPy+8NyzpgWB4+RfNlGefegm/RclEFMdAVW3ijKqR+xSOUqBSz8daFV5JQf5JJwW0LmRPwLZJ9WYSEgqVLxzfhJBEK1PS3PcHhfYUtOcUyYCNLqSv0QnOkVoatw/NSDkcvONRvhx3huLyDksfQDzhQmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FGisMmEtuQnLMWgI3jQSHIeoFHXuQ4thUuyeWLKjcGM=;
 b=fowo4UEUxUWRZJvqUKHT0WttiPey3Ke8gUZZNB5g6ab5pBkcTnB2Lu5t5FHIy8e38Jh49SIMUg8W5AKMaRSGNDQWH/7AcVEr5huugc5JVsilmpJlE6hjROp1BhW/vQqZgrm8wxRsWNnghl+I5MzbKOF0jw0FpNeglhv+nF+QFk+uvhK+1TNxuboDz9JYcse0a8fdNyF7QASFJGzRipFd+8x53my9apbhfr86Ypk1mAj8nSZq52c1GMPxUkbU7MHcCJhaP+hKboY8Oz0WkkFtR2+AqJG9QusQMeX8f/0zykdkpifUe5BAm9kqKO4O1zv5lO9RzKNreXY78cYaiPVbCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by PAXPR08MB6671.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:28 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:28 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 09/10] parallels: report a warning when saving disabled
 persistent bitmap
Date: Wed, 23 Dec 2026 22:43:02 +0200
Message-ID: <20261223204303.35939-10-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|PAXPR08MB6671:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7540492c-d2c1-4cc0-93ad-96c4b167ae46
request-id: 8479c720-27ca-4102-5530-08df613564ec
X-MS-Office365-Filtering-Correlation-Id: 8479c720-27ca-4102-5530-08df613564ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|52116014|10067099003|261022115727099003|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261102123227099003|38350700014|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: PcrFmWk9qbaDcsTJVZ0looy+HJVWtDLFZjoZUC2FMMLRlPn6bymkL1+o0inwINTkOuZqrab8uDcaC6yRR2xT5F5mnOWRcbWjmw9IUIHC/FfnZQL+29WdVn3PcpniiPJVIJt6GFEkdGUfuwmVwoQMvACpYVVbQQSvjr/qy3JY4eluc3dE+U+bOJWmBc6UBvUT0VrkrUjxCzNIFYtheitTR7xC4gSFaHjTM3BE0kB5/GneoVb5b+qwH7msgwCPFTlYqyV1N12WXvupM+Ag7B88JTuah7QM9J8wmARGkwcplK9uUfkz1kK4SbnUxXJGroL6rb5y9g1NQp2Gc3ylAldvZ2FnYo0o8Xo7olMbbeZ6J5UotH9qLKKmaYH43qMDmZAqk4/hklnfTmU/T9x2uVOqlaRE6qa1JPJSufG1y4C/bZzL1HUiv9h71wqhwIA0Bo0qiVpoPv9OCYMvauUpV+KZBjkxRf6+v4zAZAYfz2GsmRCk1/Zsy5f0YpfwBke6xh3KOikYw1SLQaJh+J2M7QnJlAlxDnt+P0ccN62EF4vg12yZ/ejmkNuHOn1aAAUJcxs1xbzdCy0fIyYLBx1/htbNRw7Fhnb+wdm6/xTRiebl17mUbI2s1j7O+ck9HEe2bKZ58GrKayYwShzj9ef3ZWrNVOOcV+OsRyC7YW0OrAuDqAeH/6Qwmu/IF3E709FX9Emv1wMUBR7U0fkgynbZrr3jEWKsr2If1tmxQfFN3OtV3BA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(52116014)(10067099003)(261022115727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261102123227099003)(38350700014)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sCgMIPvyN76rem0CwN3unw1O+i1wzUsLNePszN7OlxxFAcNFRXKU3x3vsC3J?=
 =?us-ascii?Q?ux2xzLSWfGXNcMRv04Kn6T7GNPDEGowJ3LAsyty6/N2UjscCB0wUXGBk3lSc?=
 =?us-ascii?Q?NTz4BbcicN5oSEuAM4ihCW+elRlWO1+qpam5l+xnzB6MgMLznAz/l57yGrws?=
 =?us-ascii?Q?NQ+QAAwISrjIlCFnU4Wk0wH87G73mfz7WSzILdAN3/GSUsQ9z96RUhHjjasj?=
 =?us-ascii?Q?qYg5FyqeTYYf1oV8nbD7F3Fgh6mNr7yWXBl5fSIL46C/QMPmZ5Hyd2ryWwit?=
 =?us-ascii?Q?hzEPLX06+4VcDuxsczue/LiUMzDI/JoZ+bCx4HhmftaENIqMukahYlljDUFo?=
 =?us-ascii?Q?z+q3Chqn0HUQpCtgmhOcGxVI4dB3lAR5wLzkeyCWtyUpUbgIkUeHTlB/nzCX?=
 =?us-ascii?Q?ILOzrOxZojGoFxbh1lx8pBdnzqvuvMHRW/+GWrlYLeVHIN3JGiRNCmMpYRli?=
 =?us-ascii?Q?kvqs2WNW0RbNfIlaZMTTQ3qo5qBqXywsDz9uvxuM1TPLN+MYJQEdCec6kMzR?=
 =?us-ascii?Q?QUsqiRSCrBk/xdP59Nl3P3snM+yqQguE/HF0EEaQW6vCWQjheRiew8EfbjIE?=
 =?us-ascii?Q?Z1+onb8kq5ZJkL+psncw+hCrCFQWzEJ7QWApm5wEN80+k/VsGf9nhhwmQ8gF?=
 =?us-ascii?Q?/3ojdb0yYoQeTtj/mAlsiLAGyxQNCW0XXMPESfPO0WFm8tmLR0bZ0XNBJV4w?=
 =?us-ascii?Q?uR7EG79i6aW6oxc+9mEEiy+MNNzanGXtG1I2IpeWNcDcO2qr3bAEnk1D7TUL?=
 =?us-ascii?Q?bl4oYAlIVbA/gVE5NoMW00YNnwH5WkyVo73cif2Bgz52bAGnMCA18zdo7EOo?=
 =?us-ascii?Q?tayF4O6Goh7mv7Nnxxkb4h8rC+e4NKi8e4oN908tF+LH33apHsrS2IduJnvl?=
 =?us-ascii?Q?MEcoCv0PVEHwmgcNNuchAK51qV2JBO7JTtlQ76SGlWHqH1H9uCXo5/nMU5hP?=
 =?us-ascii?Q?NWlAq5LJpa4ZfVtaGVriZnUGMxpZfnP/Bg9T8IXRi1QF0JyP5slPaAtrZWQh?=
 =?us-ascii?Q?c+m5Hnum89FDmkoI53UHYrPfiNTHUyScPwywAPz7+HOjG3r9p0uqUxkY7sc6?=
 =?us-ascii?Q?fnGkjq5H1Wid6jb9BD0SxKIwfPZE9lxGgSyWAQhuJcgSGsaLNEOI4KN2xA4Q?=
 =?us-ascii?Q?6DvcrVa8jmObZ7UZxCYVS7RGvFUUsFYa6smieJmRqaeb5Dcvb8AKm7Z3VUW0?=
 =?us-ascii?Q?BX3XWEnTh/aIj3A0Onms+r/qXe+g5Fo9Rl/0OuE7tKfV4uZMovphmLc/RWXi?=
 =?us-ascii?Q?HiPyrqN5nRi5cmJfOkU6UFr6CqQPK8jc6r+6XXOepGiptAyuzflatsN/4307?=
 =?us-ascii?Q?cxQV+KnostpkFVL0A96ti+I13tTtpPP6PN7a+2Wv9wdVPBzs91ms+AlBh+So?=
 =?us-ascii?Q?SN+Vp850CQpHTRrYjncf+NxNo6IDyPMGBLFLvuiQs0PiyOkSGGIYPoD4rUOA?=
 =?us-ascii?Q?Woeh0UqQHqJmK6rbaJzM25MyzE0TEzoUAyd9bF2TPeg7KXUwwD8Da2peD4kC?=
 =?us-ascii?Q?nB77kYML+ykCfPzoLNv/G3YLfJfQYl3GiP2AR/jsukkL4TX/9HZwqR6cHOAB?=
 =?us-ascii?Q?SG5E7Fifh9VIceUjC4WJ0bKSZXAnRjaPLehp5TOYKgnuScFBNzIp5wi0TDCH?=
 =?us-ascii?Q?zHoB+4lNunePMAiWXwEJnMlWSRoqTKWYvYZbeZYcQcZlCfRur39e0kuIjznF?=
 =?us-ascii?Q?XsgEzHbOht1ycdLcavNhUFTX2M1cyY4wqYKlPXArCUVMgcFyGhz+3D76rKbs?=
 =?us-ascii?Q?PgOOjyUQKIO5vm3E6wxeBgT/JNHpDWg=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8479c720-27ca-4102-5530-08df613564ec
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:26.7348 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HSkJKgUdBnh20edZ4IhYaJ+5HOM1Qk2bIkD6zE/pmHeaGBPlv9tLEwPNbaqwZrZoZ03+7q49cCGJTeuW7OV5vvaMHC12zlPIv7kQqHvaSTo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6671
Received-SPF: pass client-ip=2a01:111:f403:c202::7;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=GVXPR05CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Bitmap can be disabled in runtime, e.g. via block-dirty-bitmap-disable
QMP. In this case it stops recording writes, this code is generic and
driver-agnostic.  However when dealing with parallels image, its
specification doesn't allow specifying that a bitmap is disabled - such
feature bit is absent. So, when saving a bitmap in a parallels image,
there's no way on the next open to tell whether it was disabled.
Consequently, such a bitmap will continue be enabled and tracking writes
regardless.

Let's just report a warning directly before saving bitmap into the
image. This way disabling bitmap in runtime is still allowed, but user
gets notified that it's not disabled persistently.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block/parallels-ext.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/block/parallels-ext.c b/block/parallels-ext.c
index ebc5b9e668d..15fa02f90a3 100644
--- a/block/parallels-ext.c
+++ b/block/parallels-ext.c
@@ -431,6 +431,12 @@ static int GRAPH_RDLOCK parallels_save_bitmap(BlockDriverState *bs,
         return 0;
     }
 
+    /* Neither can it store that a bitmap is disabled */
+    if (!bdrv_dirty_bitmap_enabled(bitmap)) {
+        warn_report("Bitmap %s is disabled, but it will be enabled on the "
+                    "next open", bdrv_dirty_bitmap_name(bitmap));
+    }
+
     name = bdrv_dirty_bitmap_name(bitmap);
     ret = qemu_uuid_parse(name, &uuid);
     if (ret < 0) {
-- 
2.47.1


