Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146E5606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=u4c+ZUhj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBZ-00027x-8B; Wed, 23 Dec 2026 15:43:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBN-00020B-JH; Wed, 23 Dec 2026 15:43:35 -0500
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBL-0003do-6L; Wed, 23 Dec 2026 15:43:33 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BKajxVyfHV/2lcym8Ee0PrqIk8F72KQZVBFdapbx/xr8W3PVh62BXAifklZRPcRsb7WRUmQVaI42aCLtqSt8zv9ifUCszoQcnSRylIYnJ6BMABHKamMBmgXTznxTs+Rj8qBZ58jcOtD1Q8gxIb1dhyhd9qJ9svhZzwQYNKEBwOhJahxklJZchSVAl11ZgAqQ+W1kfP5yZfuwprln9IbD8XYfMm/e+PwUMWNx0tjxL5wfTdjsPECZOR3GLW25y3o9DkDyik4WWbL5coZH6hyRiITJ++IUnyVNk+AydZlW8uDYWbMBdhzK0HgETZyZ2vOCPJVWheo75NrywTF3XFmPAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vnaZYs9PbSq9wviD9SPkOelOq+8MpWGDdeY1uLgXezE=;
 b=emAco04nSObK2ONvLzTq0ZyQiNaifo9c6x92UlixxAZ/o/KvEu8zbtFNZKaXIM7kg46szFEJQjqQauJeNzly2MMx4kcJhFbSYnfwwNdbZV9i0c/nOPJ/CqGrnwL4X/gMAqWTti2qCsK9HbpzbtPKLPk9XmP8dXruAAcJimNClblRcHRcgLEZcec9E196ozv+JtwW/6sqqRhaz3DevVwFAZIG+g5CcnmjqFcd5JSKha1WF1fcw7nGBG2I/wfMeu5Xmrk7xKytIISJEYilorSrh5P8c420bta7H/lDC5j9YcN07OysDxC7zKKKqPOYt2dtR9VG+t7+8T+Yw9tbAL/Scg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vnaZYs9PbSq9wviD9SPkOelOq+8MpWGDdeY1uLgXezE=;
 b=u4c+ZUhjSEFhxLQfTZc7CTNcmPdf/qwxF6bzaZnhu7LS2u5nxwyvgUtHbodXwdNZdM+67E4HDIEv456AfNORekEWXMO1zrQC1lrc5HROZkietUs1eNCKesIC8yjwbfu2hS5g4DUSUjyXgHS826f8w57sUAiZ6IfyJxIQ8ShjPlAqI1qI8K6oIHt8dF/tkpAalW0yqGlvUrMQT2jyKP8ffJ/Pum+wgPUsABAcUWAONWXjSLApf2JMjqdxA4Wt4f5IfU+yLucVA2UZxrCRvV6UfqEJo/Ncm4PhOkEM5IO201S1vpaWgD7dvhym9vbQtXUlZp2CKRmtyJTinDN08gKukg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by GV2PR08MB8630.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:25 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:24 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 06/10] parallels: accept a dirty bitmap with an empty L1 table
Date: Wed, 23 Dec 2026 22:42:59 +0200
Message-ID: <20261223204303.35939-7-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|GV2PR08MB8630:EE_
X-MS-PublicTrafficType: Email
client-request-id: b0d51847-68f6-4689-a049-36b79d78493e
request-id: 4cb78e58-2c38-4a3f-4919-08df6135639f
X-MS-Office365-Filtering-Correlation-Id: 4cb78e58-2c38-4a3f-4919-08df6135639f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|366016|23010399003|18002099003|22082099003|38350700014|261022115727099003|10067099003|260925021911599003|261022075727099003|260925021311599003|260925022911599003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|56012099006;
X-Microsoft-Antispam-Message-Info: QWVtcNvKxPN50pG55hjjUvHkEvHFIt9aYTWgsAGUq93JdFgx8x0/RSL555tSRaHmBZsPnGrD79yIFiTM851fpnMtMb/pczpfKQCo6Net95r0gyFSnmIlodccOMAKvISqfhJNZdxO07eAgoLMdmBjCdoV3FqO6LIjkFc/hd1BwUdPJ2NnwV/sQjyMOJkzYd4xN6wW1GFxojwivhGT6UkzTkvYvGrliUScjFNLffky0hW9ZpDslJW5awd/7AN0AMsQwWds1jRHCH1eqrrnapMeKd/ZwM+Jwy0bvUmGII9jOOrOwvHnaXsDALiV/ELVFlDWRE06+q9FWNUgumC9ds3E7a4V0hGatuBNFDDJPdxGitLNCaX6ufIhBFv5PckRLBKKOMvFOr/+HCbalUQT8DTW5K2O665AoqFitOZhE9Cdk4uO6nJGjVnI7Ab5CddCxIV3Igz6o66TSowEFBj/1MbBN658llGSegu2o2UCceSQBCC1wgufsIpKH27IGWxZQs5zu4w8UH8+QFPQuNM5JnukyWqfqqXLekgHieI2Q6PLhyq0lGXPOdjQa+yS3OSEXMis4N6XzYl39ZqJzFb0CA0+yTbTgCpwCncpoLjEqvIEIrnJyAzM9JJXtpr9IB87DiymlEQvOh6hxQ1//49IHgZsYWekYBzel6cMJpvYvk1gZeN6LaLFZ4QvxKk6FdPKFUID1eljpyxGUM1UgxWNB5pyHAeOX2kG+ZeipYYbnQHD3+w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261022115727099003)(10067099003)(260925021911599003)(261022075727099003)(260925021311599003)(260925022911599003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ay3NIWYg5grsUsDgzFxFUH9iIxPdJMjUR5niNAtQ3QSqCijhA0R4S7qVDfLE?=
 =?us-ascii?Q?DFE4XQ9qrTDq5kHyG4KMwW/L/zyBHESazaZ602UUSZwKG/zvzhb7Wi+9bN0g?=
 =?us-ascii?Q?Kv++L2B2SpP78t9nPKMtFmePKPe0OdPkdWE5dDMKGjXw4CoA+4MDAM4ceT/d?=
 =?us-ascii?Q?Sn7ZvKsNxEJsEKxCnYR8HPlhFWQoVhz+VrIPql6TrAMfAuQ7lwcbpqg+K6Uf?=
 =?us-ascii?Q?qNOZpFqXp9BK6cXTFcnLZ9PS504gnreGhZH92/W2P0Y980d9t2KuURLhTTVD?=
 =?us-ascii?Q?9UiPvsN4valys7/UesnjebdV7eJnXpeO8e5Fm5ZS5MOFZghdS/XRr/YXyqUQ?=
 =?us-ascii?Q?5FHXipIUEQOeDsqi2Pc0rQWuPN6t14b3pckJ5kzFeThO1w3fSvYlvNiwf/oY?=
 =?us-ascii?Q?I8BltQF9uywqHCoG0aAOhZuQaVyh875Bga1mh5P/H8QtMMd3nCCzrnilNTVY?=
 =?us-ascii?Q?r2/OWIudO2GpBFiXDyomzamBfIMDW/Z6/nlprPOgD6zcZUdjO4oGfFvdb9rF?=
 =?us-ascii?Q?T6Wwnt2C7232Wnnh65X+RCacYk9lfIjrI7hPu2BIlp8xwJDeKQ8dNMEkW22M?=
 =?us-ascii?Q?5oo2/tb38wUC02gx60vECFkqal9VZf2tTtlqqa8wdaApCvlFRVZPK14ljiak?=
 =?us-ascii?Q?HdtXzkMQADCTt+lXY59salpXK0mSD828CWFfXSZQ2i1SRa6BlR8wfWp7Ju/N?=
 =?us-ascii?Q?HYn5R4ofnFWHjooANUodZopxEnzormu0jonbGvFWWzTSEp82HBPooLPVQ65W?=
 =?us-ascii?Q?EVXNb2kKVyNlUhfKCsNO20s/DM+q7XMzkO+O+d0vQWUr6W4o80WHNlpJVtTH?=
 =?us-ascii?Q?Y7yRgwJXmXbfvz/n3/DBFp7f0ed56k4H/n7gNTvBjRgWECY3nbCi5jWo6Ib1?=
 =?us-ascii?Q?pYTlmo6fppnmiJvcezEg0cAbVBphtpYOU2T/7d0VBVt4aKV7aFyrM1R9p3k6?=
 =?us-ascii?Q?3VdMOX17DpATSGzX7ktsK0nYCNI2/z+F/b1ODbTb7rpv6MQhkSE++v8rvHPG?=
 =?us-ascii?Q?PhhYauWfYMxXFZ9jo4FYEGGmDoyUiRy+wJKjDo/sCxbx5An2MKKMu8bIlhFw?=
 =?us-ascii?Q?QtA+Zh4uqLOsC8tAV7yk9ShfnNMYK3+k7mQZzBlNLNi2PxNUSaGqStoeYRbH?=
 =?us-ascii?Q?5Gcpw2zvrHMvA1GTycOrqnC3jQQZ5gVf7SfP94w/8RAjU3Jorkg8ysjQnyZX?=
 =?us-ascii?Q?CBaB5atgyZb2B1vC3E5ALBf4cXhM6s0/2agaEKcsR7JXkmElxh3mk/ESAFwt?=
 =?us-ascii?Q?gEtF/EV32+6xEGsY3cIquyMvR1kleOfvEL9UdP8iKSeq4rFNj8wvdBuoem0v?=
 =?us-ascii?Q?BlMGG3d2QTmEOl1gKdlQAmI6QxZGOzjhOkdd6TRyfqV1qLmGiq9xPp5au6Kb?=
 =?us-ascii?Q?HZ/AxUWuKKk2XZ+CsCOmzPuhBjVt57NUOpARNi6qo/EHme7ybORC8o3tay8M?=
 =?us-ascii?Q?5y6HE6NuetLd70ZYJMUkpQoQhU9OmFpvjV74Sd1asPcI/IS2W/cCZgQFXKKs?=
 =?us-ascii?Q?v2RdYDTqzYb9FA0Flmxzu+4X5yXLayYvv2AEO52A1K+p4SKH9gj2UzOKmoaM?=
 =?us-ascii?Q?PAW18ZHHyAx4jio7P3Iz+To6RmHzDvlp+PUex6wUc7HhtAGd2ufaLLSpXVPX?=
 =?us-ascii?Q?yrYQXCnNlc8Y8+2BJSRuU4yJtfjsnI+htgwaDkU7qOgWxH8GbkmTCKHpe4pf?=
 =?us-ascii?Q?4v3d3VJ8FaScnNf0ybirPPjO4kG6haWUry3hVdN/h51Y3j859eyLy6wkPjg2?=
 =?us-ascii?Q?KSm3PAY6kf3qBuucXRb8SeoZo/S+izo=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cb78e58-2c38-4a3f-4919-08df6135639f
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:24.5917 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yLtq6fyFZuL5l2bn+QjVUQG7AVfMedzmn1zkz0VS5o7bl8T4lXEeNhuM991b3BFlD+sW1ym7Gkjl8Cc6JFYpCh3LAqDRYnrqxjJaqjzmhF8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB8630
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

Other parallels image writers, such as 'ploop' utility, store a new CBT,
which has no dirty bits yet, with no L1 table at all. Its l1_size is 0,
whatever the size of the disk. ploop reads it as a bitmap with every bit
clear.

parallels_load_bitmap() wants l1_size to match the bitmap size, so the
image fails to open:

    Bitmap table size 0 does not correspond to bitmap size and cluster
    size. Expected 1

'ploop snapshot -b' writes such a bitmap into the new top delta. QEMU
then can not open that image at all: qemu-img info, check and convert
fail with the error above.

Load an empty L1 table as an empty bitmap, the way the code below the
check already does.

Signed-off-by: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block/parallels-ext.c                         | 22 ++++++-------
 docs/interop/parallels.rst                    |  3 +-
 tests/qemu-iotests/tests/parallels-bitmap     | 33 ++++++++++++-------
 tests/qemu-iotests/tests/parallels-bitmap.out |  7 +++-
 4 files changed, 40 insertions(+), 25 deletions(-)

diff --git a/block/parallels-ext.c b/block/parallels-ext.c
index 3da3383746b..ebc5b9e668d 100644
--- a/block/parallels-ext.c
+++ b/block/parallels-ext.c
@@ -212,18 +212,18 @@ parallels_load_bitmap(BlockDriverState *bs, uint8_t *data, size_t data_size,
         return NULL;
     }
 
-    bm_size = bdrv_dirty_bitmap_size(bitmap);
-    tab_size = DIV_ROUND_UP(
-        bdrv_dirty_bitmap_serialization_size(bitmap, 0, bm_size),
-        s->cluster_size);
-    if (tab_size != bf.l1_size) {
-        error_setg(errp, "Bitmap table size %" PRIu32 " does not correspond "
-                   "to bitmap size and cluster size. Expected %" PRIu64,
-                   bf.l1_size, tab_size);
-        goto fail;
-    }
-
     if (bf.l1_size != 0) {
+        bm_size = bdrv_dirty_bitmap_size(bitmap);
+        tab_size = DIV_ROUND_UP(
+            bdrv_dirty_bitmap_serialization_size(bitmap, 0, bm_size),
+            s->cluster_size);
+        if (tab_size != bf.l1_size) {
+            error_setg(errp, "Bitmap table size %" PRIu32 " does not "
+                       "correspond to bitmap size and cluster size. "
+                       "Expected %" PRIu64, bf.l1_size, tab_size);
+            goto fail;
+        }
+
         l1_table = g_try_new(uint64_t, bf.l1_size);
         if (!l1_table) {
             error_setg(errp, "Failed to allocate the bitmap L1 table "
diff --git a/docs/interop/parallels.rst b/docs/interop/parallels.rst
index 7b328a40c80..2deb2ebe3b5 100644
--- a/docs/interop/parallels.rst
+++ b/docs/interop/parallels.rst
@@ -214,7 +214,8 @@ of its data area are::
               a power of 2.
 
   28 - 31:    l1_size
-              The number of entries in the L1 table of the bitmap.
+              The number of entries in the L1 table of the bitmap. Zero
+              means no L1 table at all: every bit of the bitmap is clear.
 
   variable:   L1 offset table (l1_table), size: 8 * l1_size bytes
 
diff --git a/tests/qemu-iotests/tests/parallels-bitmap b/tests/qemu-iotests/tests/parallels-bitmap
index ecf91fe57ee..6e8d94ca1d7 100755
--- a/tests/qemu-iotests/tests/parallels-bitmap
+++ b/tests/qemu-iotests/tests/parallels-bitmap
@@ -34,7 +34,7 @@ nbd_sock = file_path('nbd-sock', base_dir=iotests.sock_dir)
 nbd_sock2 = file_path('nbd-sock2', base_dir=iotests.sock_dir)
 disk = iotests.file_path('disk')
 bitmap = 'e4f2eed0-37fe-4539-b50b-85d2e7fd235f'
-MULTI_L1_UUID = '5f2e1c00-0000-4000-8000-0123456789ab'
+CRAFTED_UUID = '5f2e1c00-0000-4000-8000-0123456789ab'
 nbd_opts = f'driver=nbd,server.type=unix,server.path={nbd_sock}' \
         f',x-dirty-bitmap=qemu:dirty-bitmap:{bitmap}'
 
@@ -115,6 +115,15 @@ def write_sparse_image(body, tracks, nb_sectors, bat_entries, ext_sector):
         f.truncate(ext_sector * 512 + cluster_size)      # sparse zero tail
 
 
+def crafted_dirty_chunks(bid):
+    opts = f'driver=nbd,server.type=unix,server.path={nbd_sock2}' \
+           f',x-dirty-bitmap=qemu:dirty-bitmap:{bid}'
+    with qemu_nbd_popen('--read-only', f'--socket={nbd_sock2}',
+                        f'--bitmap={bid}', '-f', iotests.imgfmt, crafted):
+        return [chunk for chunk in qemu_img_map('--image-opts', opts)
+                if not chunk['data']]
+
+
 def report(name):
     log(f'--- {name}')
     try:
@@ -155,6 +164,12 @@ good = bitmap_feature([0])
 check('well-formed extension',
       extension(feature(BITMAP_MAGIC, len(good)) + good + feature(0, 0)))
 
+# ploop stores a bitmap with no dirty bits yet this way.
+bf = bitmap_feature([], bid=CRAFTED_UUID)
+check('bitmap with an empty L1 table',
+      extension(feature(BITMAP_MAGIC, len(bf)) + bf + feature(0, 0)))
+log(f'dirty chunks: {len(crafted_dirty_chunks(CRAFTED_UUID))}')
+
 check('wrong extension magic',
       extension(feature(0, 0), magic=EXT_MAGIC ^ 1))
 
@@ -241,22 +256,16 @@ def check_multi_l1():
     ext_sector = (64 + 4 * bat_entries) // 512 + 8   # past the BAT
     l1 = [0, 1]                         # first half clean, second all ones
 
-    bmap = bitmap_feature(l1, gran_sectors, nb_sectors, MULTI_L1_UUID)
+    bmap = bitmap_feature(l1, gran_sectors, nb_sectors, CRAFTED_UUID)
     body = feature(BITMAP_MAGIC, len(bmap)) + bmap + feature(0, 0)
 
     write_sparse_image(body, tracks, nb_sectors, bat_entries, ext_sector)
 
     log('--- bitmap spanning two L1 entries')
-    opts = f'driver=nbd,server.type=unix,server.path={nbd_sock2}' \
-           f',x-dirty-bitmap=qemu:dirty-bitmap:{MULTI_L1_UUID}'
-    with qemu_nbd_popen('--read-only', f'--socket={nbd_sock2}',
-                        f'--bitmap={MULTI_L1_UUID}', '-f', iotests.imgfmt,
-                        crafted):
-        for chunk in qemu_img_map('--image-opts', opts):
-            if not chunk['data']:
-                first = chunk['start'] >> 30
-                last = (chunk['start'] + chunk['length']) >> 30
-                log(f'dirty {first}-{last} GiB')
+    for chunk in crafted_dirty_chunks(CRAFTED_UUID):
+        first = chunk['start'] >> 30
+        last = (chunk['start'] + chunk['length']) >> 30
+        log(f'dirty {first}-{last} GiB')
 
 
 check_multi_l1()
diff --git a/tests/qemu-iotests/tests/parallels-bitmap.out b/tests/qemu-iotests/tests/parallels-bitmap.out
index df6f6761062..1e5cc0c4074 100644
--- a/tests/qemu-iotests/tests/parallels-bitmap.out
+++ b/tests/qemu-iotests/tests/parallels-bitmap.out
@@ -7,6 +7,11 @@ Kill NBD server
 
 --- well-formed extension
 image opened
+--- bitmap with an empty L1 table
+image opened
+Start NBD server
+Kill NBD server
+dirty chunks: 0
 --- wrong extension magic
 image opened
 qemu-img: warning: Dropping the Format Extension of node 'NODE_NAME', which does not look like one: Wrong parallels Format Extension magic: 0xab234cef23dcea86, expected: 0xab234cef23dcea87
@@ -45,8 +50,8 @@ qemu-img: warning: Dropping the Format Extension of node 'NODE_NAME', which does
 image opened
 --- bitmap spanning two L1 entries
 Start NBD server
-dirty 32-64 GiB
 Kill NBD server
+dirty 32-64 GiB
 --- three separate ranges
 Start NBD server
 Kill NBD server
-- 
2.47.1


