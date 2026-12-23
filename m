Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C75606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=TU974M9v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBa-00029f-O8; Wed, 23 Dec 2026 15:43:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBL-0001zK-AM; Wed, 23 Dec 2026 15:43:32 -0500
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBI-0002qr-3M; Wed, 23 Dec 2026 15:43:31 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QMhM7e5VvFzBfSCHlxX7tFB17oztGwY8Be4HV3IuUmqVjuPvL/Qhbfbl9B0fIMtNHq1K47L92yE9wtYrO9N5NosoGXlQTbPhLSZwbBIyAUx8Br03cGNaDZtekWHtCuReOcpZdqFpd4yKERKQeRq9Uq6InXVwSLVb/QnhMkA3sQlMGwnhdj2TYy1RmdNOp/L9hQtjW65tbbc3Zj80jF+VcqiMAbBIp76Ppzsvmw0F8IMRycHtARoogS0lY1zpPPlBxA/dzBMBe5icYX12sOipYcPSiLSviB6yXc360FhZrP5VvphrD324khtHmL1th/0XQrYELmXyfBz7cakg9O6HlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FL45a3+WMppueyPoDjD+o3cGpgpMTa6fF+wQTxvARes=;
 b=OxyLFd2MXSOBxRu9WxKGidl8S2IdhpdtQzj2cQvfmhCHEEz7FbL2+gIJVgWcDliyqxCcZul211zcr+PNMgWXqnQhJ+VyAca8JF+j6yBWxMmUBYqE91s0YbOlFCy7uQs8DoyqyGiZeevt3jBaSR+xbFGfrUY/e0fcyvuA8M8GOlgRBI+kTt5BXUVEArJNzucwrke8CRe1EwhCngLDsEMfn24sKguj/EfrAzxOd9Goobwp60Dfg+P8UkhofimKkCrrDoun8h/m1q6bmTyt6ac+nbmdineLOkGH8yHWimcdFLc/8MZSFBvnS8cQn3eaQ8GDhH+xI+PdUOBjRCf/t/htqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FL45a3+WMppueyPoDjD+o3cGpgpMTa6fF+wQTxvARes=;
 b=TU974M9vFE1U3zOlQyWQzxvC+aGm+z2Kucrp2S4fGdOmHbYa/BSWmsNp8yg5DjoeAm3UIwe0lJ5H0HWqt//fiV/8MAMVsRRargibXVnz+iRKmQMA6g5c7YHB+RgfCBEPXDlLN6yR6TZ+ikwOevm1ceQb2m+kjxVrb0jIt6OS0844UcmU9P60yR6mtn6/FKRhwOTBTewuVFKJa94Em6scgiYKM3OsX/2ftTRjD7jZVs6wXTr2P9GQUnT4lP0O/Bp/qfrYmXJHsTTBPEVLQ1bvnVRJ+hKIgymb/7/JpDd33lLZunYYBftM6aAC7NGJXC5n4tJ9GDrcQ/j9ZVQUBHfK1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by VE1PR08MB5582.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:22 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:22 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 01/10] parallels: zero out a reused cluster to prevent data
 corruption
Date: Wed, 23 Dec 2026 22:42:54 +0200
Message-ID: <20261223204303.35939-2-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|VE1PR08MB5582:EE_
X-MS-PublicTrafficType: Email
client-request-id: e4366994-df7e-4efb-b163-fe70743395ae
request-id: ec25a4d0-b0f5-4257-0991-08df61356212
X-MS-Office365-Filtering-Correlation-Id: ec25a4d0-b0f5-4257-0991-08df61356212
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|52116014|10067099003|261022115727099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|38350700014|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: juDtJ4yj1C1RfSXfk6jCmI75OqbFRq2dawImWAQtyCtSAeicq3mll8s8ik/W1giZOTt2tud3j5Q7s0mKcYXVn5OcCNyDzsdAl09FN8UAJmmFc4d2aHgAvH2bv/Vkcj/W/UEwiK/jPDiq9OJ0dCdi0ilOCAQTrpBqqo8jgVizWoNoGFMyqQfYfOoegzw5em1lUIB30wh0/x7moBBiK+5h2S5ermJL01KbjRmbJefi5fXOiJPOTMd++e40OD+QtW/Vlm8Ws0xupRe79BXYUbsyNahQrrvQx8o4Y6QCh4e/0hL+HsWb5ZakQpdzFCptkAhpAKpDngfw1jicH4TYjx9TobGsycLK8LMSZyluF9j8Q98STugA+XgNYI+kJfuLVBlJhYJwA9zSEQyQeA1JEPK8odqc+IipXtObMZu3DDhMEtnwVgcGm10Kvhw44PRZDIgsoQRd8pp94yLHdau5esKdC+pUdM1NGFUdvaLXCTiU8Oo46h8S4fwoBVwYy7wwgr+2OYYKAr4IhVHpk0kogXxlLO5q1KV2X72VXAsFR33lH6nniHOEB+ugTmHDhFDdZDUxrm4FSaaGX6khyhzKHrRCiW0eqYF83Edu1gGXu/IucTrF69rYlJczKMPK52a5NafCS1MygnpMCH0wVWjrGHG/FJXbsLcEsuYbY9UD0fugRLGeMowz0z7Y7ed9muiypS/IPevFJBJ42JR+TgF9IoqXBRorz3ARTFgS5VO+JCTwtdY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(52116014)(10067099003)(261022115727099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(38350700014)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pkyhanIuE2m88eYxHA9rZBCPrU3tlyET/7dwH7xU824/Fpu/pGXSxMvtIIJQ?=
 =?us-ascii?Q?b7GMYFQgebiYczBM2HlO1DuTUX2TMz/ekZaujbs89fjdlLlyLedfZXnmc+zI?=
 =?us-ascii?Q?8yKxRm+WPg48xPxyS4dr+ZX+fxbjFfU6ptj1YpFCMebq+iZ3cd2AWsiyJAoa?=
 =?us-ascii?Q?gfIdwQ/xiIEtgCgcn9PcKhmAR0Zf6ha5dUjC01UN6T5bJYao8Di+XxGuRo/N?=
 =?us-ascii?Q?mRmt+oOvPzhjYYedJlCO3+lQVfzSehyvrIkOblxzIL5KN2zj9ct+UOk+znCO?=
 =?us-ascii?Q?lLUo6OcW2JpOCAuM/T7o7yGysCLH8PAH6zWfeo7WcnZp5aIPrICSEAmdeue6?=
 =?us-ascii?Q?29S6WdJ7OgnKDTTWa5lobgOP/1+NGwDLFUIinlYefG7mO/jfKssEsdXB+bHh?=
 =?us-ascii?Q?TgJpkXss9t8TQaJGJyt9cPiRpCFGtfrhBZ+sQxVwCRpxqJRDLlgO0n7hqQgQ?=
 =?us-ascii?Q?peyaKaFfyFl8MXmLeLcEbiSgJKP/uBNztPqg9PQOFrRvW94AxgVzq6HO2mfl?=
 =?us-ascii?Q?TFfU9vyi23CWm3opIWsjbxa1yO8K5xXdE1zLuJI9CmePQM2a/E2jj7nly+wp?=
 =?us-ascii?Q?QFgu3ibCUyp7IfIZn8eY2Wlj54JTlWW4BIAPKGIlCX+5jOTVk/QuXkm4L3Bw?=
 =?us-ascii?Q?TqQQ506v3KucUgGaRMIqsG1mYIEkmxNAaSmICGeU8XI5mpZNGryY8iAFQlmt?=
 =?us-ascii?Q?rXmcQ3y8qnlX7nq/WqLXzHigubHtqzRzGciLpntT8SPPlXd5acoLrTIxfG1g?=
 =?us-ascii?Q?2q1WofdszNjBPjOt63YQZDmp16oQRWkUNrr4G0LHfFJt6PkNALyQGsVcSx6V?=
 =?us-ascii?Q?6Jr+ufmOTYOmshnzQl/sj635W22OemlLgjko+yEpDxtvHnoioKtMAldv96EF?=
 =?us-ascii?Q?6nWlTIJMWthqiaQGwZEdpdbguVMZHKZQPoz2oc2nkRxxNZgkl5in08y/tv+k?=
 =?us-ascii?Q?U/igxpttpawcFSzpisk2vNOG4Wtsmmp518LQ+gVLAdLFnAcEkIWjaO0iP5n5?=
 =?us-ascii?Q?jVYc9RnkV/RevmdhpoQVt6KdyOsAfenaQujkRiRSrXLequ+2BF+4xgLmW5zg?=
 =?us-ascii?Q?NoV2JUPPXKAC4QULW9Rr4sWutWhMWGNAQYwsmh40hGlqODPbhYwZ72M6X1TK?=
 =?us-ascii?Q?+EHNU/yXrtDOaKUGTNblVij4em6mskmb6/e+KCj6sjQHVwPoO06y7tmNFfys?=
 =?us-ascii?Q?nEDjCZXVFN4u5OIpOoNEOgN3yQ90PWyeTouIM80Rkc/kxxdxb8jUqpTkMfbV?=
 =?us-ascii?Q?VFzqoqHrEoP2FQlunCvJFukrnj+Sic4J/szgp8b+1rDKOanaC7XJVaxvlJtf?=
 =?us-ascii?Q?pr51i2QSGDLz/oTjZ4l38tnSD3rtBjo4JgHMrqyqBAYWC2LPni4ZPhdF7Jh8?=
 =?us-ascii?Q?aZUv5i4vvc91JPvST72wVcAqRwMuMJed5hEaosblLv7KOQ0PSjE3CAlsUzDQ?=
 =?us-ascii?Q?UeL8VX7OcvOIgqndnCNS6rz1Om27nl88wnHjTF7mAotAXqf/yktIDnhD4Clw?=
 =?us-ascii?Q?f9D5+p280DAKAjK8bXdCuNhSuy/Ekqkf2duWzknFKoOtqJBR+kaBqtR/m0HM?=
 =?us-ascii?Q?B0KNOUHgGbezVNZU44eo/XMqPH/Wnb6VmthWmtGYG7+Jxld9mbSVZtITFDG0?=
 =?us-ascii?Q?B4GD6EzxDqO0ramUniwK6jmx8t9L9/PRKZ/nFG7ovxmFUwl/P2OJM/xmcVJg?=
 =?us-ascii?Q?I+RXmpXrg1QJEOopbsVMbNTPUaZEQ+5GgqYHh9tkxU0eTk7ZsNYPPQsOoEwn?=
 =?us-ascii?Q?okAuA1V5xLA8D0rIKlUgze9WzN6Sf/U=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec25a4d0-b0f5-4257-0991-08df61356212
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:21.7655 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PZxSjt2Ni8s9Na7t67Kb29NDEcZMVDHxrtbTA5BSQ75gDa3AnKJQy5nl0BzrVlzL23Z2IKZpxiruwFA0tB9KI8po7h8qrtIuKJeCtMgha/o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5582
Received-SPF: pass client-ip=2a01:111:f403:c201::3;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=AS8PR04CU009.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

Commit c4e2b274236 "parallels: Remove unnecessary data_end field"
removed bdrv_pwrite_zeroes() call on cluster allocation, for both
reusing freshly allocated tail and existing hole.  However, for the
latter case this isn't safe. If the existing hole is a previously
used cluster, e.g. it used to contain extension data or was discarded,
then it doesn't read as zeroes.  If the guest then only writes this
cluster partially, it'll read stale data from the rest of it, which
means corruption.

To account for such cases, let's add a 'prealloc_start' field which'd
mark the start of the area we've preallocated during this session, and
which therefore is known to be zeroed. Hence, whenever we allocate a
cluster before the 'prealloc_start' mark, we explicitly zero it out.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block/parallels.c | 15 +++++++++++++++
 block/parallels.h |  2 ++
 2 files changed, 17 insertions(+)

diff --git a/block/parallels.c b/block/parallels.c
index e7d65d04582..3a6b98b7d38 100644
--- a/block/parallels.c
+++ b/block/parallels.c
@@ -255,6 +255,7 @@ static int GRAPH_RDLOCK parallels_fill_used_bitmap(BlockDriverState *bs)
     }
 
     s->used_bmap_size = DIV_ROUND_UP(payload_bytes, s->cluster_size);
+    s->prealloc_start = s->used_bmap_size;
     if (s->used_bmap_size == 0) {
         return 0;
     }
@@ -283,6 +284,7 @@ static void parallels_free_used_bitmap(BlockDriverState *bs)
 {
     BDRVParallelsState *s = bs->opaque;
     s->used_bmap_size = 0;
+    s->prealloc_start = 0;
     g_free(s->used_bmap);
     s->used_bmap = NULL;
 }
@@ -333,6 +335,18 @@ int64_t GRAPH_RDLOCK parallels_allocate_host_clusters(BlockDriverState *bs,
 
         host_off = s->data_start * BDRV_SECTOR_SIZE;
         host_off += first_free * s->cluster_size;
+
+        /*
+         * If cluster is reused, the caller may read stale data if it only
+         * overwrites it partially.  Make sure the rest is zeroed.
+         */
+        if (first_free < s->prealloc_start) {
+            ret = bdrv_pwrite_zeroes(bs->file, host_off,
+                                     *clusters * s->cluster_size, 0);
+            if (ret < 0) {
+                return ret;
+            }
+        }
     }
 
     ret = parallels_mark_used(bs, s->used_bmap, s->used_bmap_size,
@@ -341,6 +355,7 @@ int64_t GRAPH_RDLOCK parallels_allocate_host_clusters(BlockDriverState *bs,
         /* Image consistency is broken. Alarm! */
         return ret;
     }
+    s->prealloc_start = MAX(s->prealloc_start, first_free + *clusters);
 
     return host_off;
 }
diff --git a/block/parallels.h b/block/parallels.h
index 012f47320b5..0a2479b8a17 100644
--- a/block/parallels.h
+++ b/block/parallels.h
@@ -75,6 +75,8 @@ typedef struct BDRVParallelsState {
 
     unsigned long *used_bmap;
     unsigned long used_bmap_size;
+    /* First cluster of the preallocated tail, which was never handed out */
+    int64_t prealloc_start;
 
     uint32_t *bat_bitmap;
     unsigned int bat_size;
-- 
2.47.1


