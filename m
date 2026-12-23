Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B445E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=QuNbSfbU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBZ-00028B-QN; Wed, 23 Dec 2026 15:43:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBO-00020G-EC; Wed, 23 Dec 2026 15:43:35 -0500
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBM-0003m3-1h; Wed, 23 Dec 2026 15:43:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c3VQbScDMUZql8ILYWVDXaoAa386omJjepZqfdUqTXwqPNzEPDnrjNz8/xkIM4aMrbZZ1PKMavHGOpsTwTGDhbbLWlQCYABpUA4suUEpKod0iCq2TJXzaJ+Gl5O+Dg0DxHNzSNo8UN8B/rz20HtuaKWPdz7+uf+mKpvsDvaG+1KIgYwLmTuy/kGQ/f1PgHhohZqCld9VikWzIM4IRryqonQgA42NOPpaX01p8liCOoWnAAES1bEfeRYPH1a19Q65ZCs0q+exOX6a7thRbfkmAshV+Vd7fziha8CbvTqLRkZ2+Q/Qt1TqQefuNP+xIWSBe09OFvGbb+iqo5mFy8GzPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6CI+b5k7i33XjRUqaOkqakwEvhoj0vVrAjCfiRPN4vE=;
 b=Qol3hJZwgf/jHAoJ7Dey/d8b92vz7XHvOAjrlOkos6LeSazOXPvhhgvpGxkcPRnPcpbQOvBQgoZEkcBmcf6auwmkTgzX1mIUQToEQxEUKHFp0lNl31voVCZDy/owFHVQYt2chV9tjCIoYJ/6FP2+ep/t6J+u/TxISGLckSjksk6ttSBFaI1LHPrBr/I3Nfdkse0qsIasiasSzQ4EoKTsMV3AlDLTIUGxqj2rktVMavlVsq6t68ZDxc7Q4UXsKu5eGUTSPg0mT4ujveuJ6ZcJ1pclGbByCTO0ovPYhpu2GA1Oe8Xl6HwRK0bZoPofwj6MkT5birDeXV1pMnHGdXAXqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6CI+b5k7i33XjRUqaOkqakwEvhoj0vVrAjCfiRPN4vE=;
 b=QuNbSfbUdq5SaYpXuyjI9OADgHiUq0/682G3VtPcmGENm8XEXSyGlE+o5bSEETPYiJfSuV0f1hhUfV98/uCefpSNkf2MBep3SMR4f4wpstIYiHT/TCKZ4PX8P3JCUBshK8pLPzO7Jj/selQFddiZk8dmxkKDg29xFTA0UVq0+irSBkeTOuS+gf+/MZz+DtbFR41SemvzKCoC58lKjvEdQkuV8kqeirEUh4RQjbTEVRF5kbvIO9ZBrw3GNmfyA63+/mIN4VuSI261BY9DEo/GjTcWpEQthMLJdlAy9IcImZVALxvBNzL0KvK6j8phpwLEYgSSiGIWZY+OVPGwnVmnQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by GVXPR08MB11209.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:27 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:27 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 eblake@redhat.com, vsementsov@yandex-team.ru, peterx@redhat.com,
 farosas@suse.de, andrey.drobyshev@virtuozzo.com, den@openvz.org
Subject: [PATCH 1/3] dirty-bitmap: fix multiplication overflow in
 serialization coverage
Date: Wed, 23 Dec 2026 22:43:15 +0200
Message-ID: <20261223204317.36139-2-andrey.drobyshev@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261223204317.36139-1-andrey.drobyshev@virtuozzo.com>
References: <20261223204317.36139-1-andrey.drobyshev@virtuozzo.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR04CA0136.eurprd04.prod.outlook.com
 (2603:10a6:803:f0::34) To VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|GVXPR08MB11209:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7e697bc9-14e8-47e8-83d9-31c2a851883f
request-id: 05c57963-02d9-4737-fa04-08df61356462
X-MS-Office365-Filtering-Correlation-Id: 05c57963-02d9-4737-fa04-08df61356462
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|52116014|376014|56012099006|6133799003|261009223027099003|38350700014|22082099003|18002099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261022115727099003|261022113327099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ERmU/HyUb7rmB95WPCgTJQTMdC6uLRLhZqskKMA7dnxDgMPrUfl+nmTXchJQgIqJI+kqfLcfs9qA4t2bDq4a5OK9U+Gnwm7zPF9DTVi0jPGRk03SeL3PWzqUY9gfYvn7iPbMwm9Ri80whZ7tN3H1Qc8/tr0gn3c5Ef6LgADCs815PY02/V6L7SeRenjwlsPoYfX2fFBm1HZthzXLCI/smuhnKaQLap0Thkj+KJL7FG0Xc2KSOeJw9ZYJ8AoxNPeuM0HK+fwDLEBAO0w1aQgNx7M6QbooAKSxaBL6r8vgGkYbpc501VBofOi3RrWghjyXdF0GWLYBU93tuTyxisXfTdAbLHR0w5kaSI6vBiT1FKyaTiZOF0LimZtbo0iYkTCP65LqRkeOA4yJOdoQzWlTW3xFjGArcmhwZhCnvgYLz8xRHu+HyXAp3C+o/dmstaqcc3jO1a5bjiBsxToTDkuOseb7zmNAeUUj/tmFSKRWjDr+Sp4R6rann6W4v15l4WBgv2rK2XA+ZC4UMrF/q16t37UyQTp6qScPjs9NxUDWGz1G4bZdrqzSpvD3x6v9i/ySQzLdPzedGsjjdqJ68ZBOlF92b0R8UWpyQWjNEetYecw2zfp0nom2ZpgFCcfzZh8RQE+4Asp/TY5PDsnc5nfiINmK1rP8oMEohOH2AcBu0nRlgC4VMSCIH245no5rV74gfWhO2F0XKQQaDdrsYsEbUy2WaoMbxpqD8bqzgtUsBuQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(52116014)(376014)(56012099006)(6133799003)(261009223027099003)(38350700014)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022115727099003)(261022113327099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cjzPcmStAXIZflfHvVBO94Slke5iCTKWFD9GAFm3OFEh1PHzfLDqUmaIVUYc?=
 =?us-ascii?Q?9GBHYPtjtc078p7dbmfCrvdYhDjl5pULGLLdr+9rMdemgkquHu79fIOePWkc?=
 =?us-ascii?Q?4Qc+3MUEEmkzkH7ydoo/6ZhkVaLdMwVhrdMgdx+MVw0V5ibzHkjDhc3Nl6n1?=
 =?us-ascii?Q?BKr3727lU4YitcKfJ8eRE9xtgnZ61Eym5ZtyoQGFBYwmHJtp39dvdxvymoFT?=
 =?us-ascii?Q?TZRvQenMsIkXWnNtWCeFVc76PzgEQc7wBCpAR55UQRgF9/u4eT641WOd/lnJ?=
 =?us-ascii?Q?cNuSlC8S+iLRtIRvbvAIaRhjWHClom7AQSKBAF+WMmHAItfV5eBOePXAKOAa?=
 =?us-ascii?Q?T4l4mPAESnsJ7FLOgZxSxAo4CiHgp/JzMu5pQxXz+bcTmSV/eimWMkULy+9i?=
 =?us-ascii?Q?9AlvU2fVSiFPFnuhaN4PUI/1GOLrU/0nnkKaUXZhp+ll4ZkCs00QEKNlmkK4?=
 =?us-ascii?Q?b5jgMTOuyOMtgYpBZztDRequbY9KOX7rbgfSbgHcZVeHdnOdwn1SBDCB8com?=
 =?us-ascii?Q?BPwqkM1UVf3EvZkpmCD+/j+bMgILYWmwA8y2hqYGV0qMXQM9hadMk8Q9fhoW?=
 =?us-ascii?Q?tdfLWjwW7MIvqDeOPDOja2mRdtndJwu8ZJRxXQQoXpmP+LFikXXllLZzvGkK?=
 =?us-ascii?Q?Nr8tpbDgt7dNQp0AU7lSyI79tM3L8hN41uBLD9V7mbOg5FFOeSaAadGOG7zb?=
 =?us-ascii?Q?JUP6FWIrFBftWrcHWU7JV4/zqIdBiHMS7vELoAsN/f/+70WcgFikyCLkvi1g?=
 =?us-ascii?Q?iosSJWSq7YreryRFQxn+ujA1NFMCCyJis280zR8jNSqYo1U5gJSF9RaGXscK?=
 =?us-ascii?Q?yfHC6tWHelym5pXbRXEJHGgfsuakNbF3y1lShzsZHr8Un9XVzNwy+k4l5A1C?=
 =?us-ascii?Q?xH4KTgU62WssAwmaMgZxFpV8NDkWixJxkSQ1HwzXNoIY9cPMCLYVC7/6F9KH?=
 =?us-ascii?Q?Yno9+qXV+hbpHg2zeBgXUXDjAtTF8kvR4G3fd0xG7sSXUiU2H9g3roHWegdR?=
 =?us-ascii?Q?qzi+4I5OwzILBnr6pFRlVYEyKlfThiKbGknYKIyuJ7+/qnQvvfa8LLZ3Qf0e?=
 =?us-ascii?Q?DzOkZJ8QVfVdn0gA9azkZVgLtgmfh3x7eW1F7xuwJB1A+gm59MWKF2V28VPW?=
 =?us-ascii?Q?lbW73gTmPA/UX41K0mlmKdADpSJ7SUo8QpIfDNNhf2WyDLlUQU3LzHw9VVpT?=
 =?us-ascii?Q?K+a6sMdLkOrT0ND0+x3MyAHNB45wDbgvgfjLt5tuzx5Pz6u2OAsxLkMgsZiR?=
 =?us-ascii?Q?NgrlcXnKtyw6An0u5K7D04El3nPKxwiq1mJ6yrxA3dTU6h105tv0nFAeL2m0?=
 =?us-ascii?Q?bjqNl+2pZLmd3xmdY3OkgCe8qwGYm6f2KiDF4Oi51NaCn1vKbU7n1t74CTpe?=
 =?us-ascii?Q?7hhEU3POoTiqtaHtMiXF2nt4xOroWRPIrek/fzN8ntO8Q42VprTf11CBfvkr?=
 =?us-ascii?Q?gmEMjKlJR0aoGXOLwqYsj/OBc7Tlv7ZAp8QEIiZra55xWAqqTiohISrNT4dR?=
 =?us-ascii?Q?tmQS7jToKwob3TCZ9hynn82R1C9kr4bns2zMConjwzkPkNdw/UP4WO/IIPYj?=
 =?us-ascii?Q?XeBY0xk/MSk01tBpDWC82yAM6TUZcC+DrANEKgiHdu2Rr2GfEXVEBEClx4NA?=
 =?us-ascii?Q?V+O+ui72bYmDj08kVbdfPb+dr5Ne+53ijWF43jBjr1lNe9fZCpJV++aH0p7B?=
 =?us-ascii?Q?YxaQJSNQIq6RSZTTcih9nFPL+II0ghVff0hDAvRq1e1bdARiImHK8Yo0bjVK?=
 =?us-ascii?Q?UIS4X1wfb07GTO1ght5/X/FuUdgSvS0=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05c57963-02d9-4737-fa04-08df61356462
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:25.7127 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pj5WywELjcSp6S/XL0KQ22FauEvnptsnVRAq5CW+jqqgDH6jZE/FEnuiyOzi5Rj+ZG8iy0tOnKIf9ibTWIdYyAWG8UiitfGWC7hUWyRXaAM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB11209
Received-SPF: pass client-ip=2a01:111:f403:c200::1;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=DB3PR0202CU003.outbound.protection.outlook.com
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

Commit dc04053687ec ("dirty-bitmap: fix integer overflow in
serialization coverage") did fix integer overflow for a shift. But
multiplication still contains a bug. It's currently only reachable with
a parallels image format, with huge enough cluster size and bitmap
granularity:

  qemu-img create -f parallels -o cluster_size=1G big.prl 4G
  qemu-img bitmap --add -g 2G -f parallels big.prl $(uuidgen)
  qemu-io -f parallels -c "write 0 64k" big.prl
  ...
  echo $?
  136

I.e. QEMU dies of SIGFPE. That is because function
bdrv_dirty_bitmap_serialization_coverage() returns limit == 0 on
overflow, and that limit is then being used as divisor in
parallels_save_bitmap().

To fix the issue, let's just add an overflow check, and if it triggers,
use 2^63 as a cap for the limit, which is enough for any bitmap, as
bitmap sizes are limited by INT64_MAX.

Fixes: 35f428ba3971 ("qcow2-bitmap: make bytes_covered_by_bitmap_cluster() public")
Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block/dirty-bitmap.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/block/dirty-bitmap.c b/block/dirty-bitmap.c
index 9fda3a4b983..513d008e22d 100644
--- a/block/dirty-bitmap.c
+++ b/block/dirty-bitmap.c
@@ -612,7 +612,13 @@ uint64_t bdrv_dirty_bitmap_serialization_coverage(int serialized_chunk_size,
                                                   const BdrvDirtyBitmap *bitmap)
 {
     uint64_t granularity = bdrv_dirty_bitmap_granularity(bitmap);
-    uint64_t limit = granularity * ((uint64_t)serialized_chunk_size << 3);
+    uint64_t limit;
+
+    /* On overflow, 2^63 should be big enough for any bitmap */
+    if (umul64_overflow(granularity, (uint64_t)serialized_chunk_size << 3,
+                        &limit)) {
+        limit = 1ULL << 63;
+    }
 
     assert(QEMU_IS_ALIGNED(limit,
                            bdrv_dirty_bitmap_serialization_align(bitmap)));
-- 
2.47.1


