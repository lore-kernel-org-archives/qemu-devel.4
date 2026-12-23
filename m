Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7A1606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=tqxMIaX3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBW-00025a-Vq; Wed, 23 Dec 2026 15:43:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBP-00020u-L6; Wed, 23 Dec 2026 15:43:36 -0500
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBN-00040g-Vp; Wed, 23 Dec 2026 15:43:35 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WfB3AyiZwIix9roTOEQeeYJITrP3/L9jWmXoOz3Oc6nZ/JQG80eUC/9wBO1B2Vwu8WaUx5WvVitPVC9FTPTi1gicjAI6A5IAuVu9dgdDUqdt6CNkMMOMmXg72dCTO+K2iBTFh/8qf4HZpWphkTm/obVG9m1SlzwRQhyDPUweYptylQSw057ZVsh7eIrTL84Ubi/lFOEj1w1ZTx5Nfim4BSE6OxCDrjerpcez3ibYGUP7atvbfEm+ePr6+RtlZWQVApRpwvxkyUSrWiOJA1Ql2O/YreqXmtpLv9TeSzPdZ5QcgBjbmxbIVqXelwJk90TH19/JcWpaahSj3qi8TTYC+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dqKdQu1qPS631EHAdSOnvVncGfHkJKVu9f0CuilqgAc=;
 b=CAhuok9oHdvgC/oA6DXNxXzqMgGRukAX47VljbDYPvIZ2WMTHMwILJHnKjkonkpo9sTOgmWRWG7Gx9KDACElfFKcopf9U4CyHOP1Va3IFat+vujr+21Q3jTrtwutiCNzxYZFSCe1sItFmRaRVxubowcilKVY6LWE8kg3H9wcHCtQEzOjqSghbBp3NU410eQGn85mAogQF+nATy5QHEUxjBqgxn32p+AEhQDTkC2uCrSgkJ8gu6+ZXXcnQjRboK3Ml4UBWvy75GVJchV/dlcUS2GdEB++4inFX6VvyaMCLEFtrXLLcRzTtA2V+M7sx0FGJdtJAGmj3J5iTcEh/8Pzwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dqKdQu1qPS631EHAdSOnvVncGfHkJKVu9f0CuilqgAc=;
 b=tqxMIaX3prWdXTzS1u9X7ATe9BWPvsOeUYQ/v1sar1gmRLSMH0XJ7+7y5cmp/7sXwYsV+hCyopcAjIOGImjFqDJOc08UpLsOIg0QUvCHp6LsdOWt51U1tlwQk+meoWLDUR0Ql48wEZXc7SgKU67YghtqYPeshTD+U0WZW7Mfy0GC//dCytRvduOx63iObmn9/RXRwEanImiNv4Ivu9OCNFXxmg3ZkZN9yYd+qhyLZs3/LCMTVCFRt9QQC2zmSHGpQIDBeMPPZhyi6PVnmp/KdEwHdJ6+ID+2Fz5PMli6/vOWkqJqvNRnk5j5YAAvDDpI2/tX7Ue5toG3SzqM6Jg3bw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by PAVPR08MB9064.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:29 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:29 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 10/10] iotests/parallels-checks: add test case for storing
 disabled bitmap
Date: Wed, 23 Dec 2026 22:43:03 +0200
Message-ID: <20261223204303.35939-11-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|PAVPR08MB9064:EE_
X-MS-PublicTrafficType: Email
client-request-id: 71a35796-4152-4921-8bc4-1eb59de2fd71
request-id: 1625529c-0d50-4422-c082-08df61356563
X-MS-Office365-Filtering-Correlation-Id: 1625529c-0d50-4422-c082-08df61356563
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|52116014|1800799024|23010399003|376014|56012099006|38350700014|18002099003|22082099003|261021121427099003|261026140227099003|261022115727099003|261028144727099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 3cQuFieXV8JjBy5LbW0Ho2KLvAS5tmHur+95cD4Z88lTVpYARNpQqjvxC6Ql+2aGCN+k/iap4Ajp5Pu0JlPNlMFBn6rtcyQ9I/rVGar9mfdmFr+zNYoht+k/htxP/AYzvU2PTPz+XfGNlRJ/JkXOhccu5hppLqrNEdmtLdGhcJBHl+ve+me+jcjknQze5U/ZpyVqJ87AGqv3QZLJzkkzvMWXub82Zn8IAMhgz9vS1X+5zsMe4CofSXKFXu0eEggpuquye5y+fS39zBWQ3H9W27LxWmtnI05A4Q8pKPgDbcpU9Sr80789Q19gTTngUqqQnEytTQ5319K35PLqtK+RYRtiV25Chzo+96XC+mYNQb5dN82fldNQyRp7xO0ibfFk8YD4SAslhhyxUk92z2CeeFs9HIsgRmLju91sMVgZjxhA3UrYCKrdop0+rNEXJS6+tHwVincz2MSK/Ir5g7aO7DgKsFTMU/3An2dyH0a0bHxIj4SmVppVYiLs8hiCIMIcYRIoHmOL2fTstGOCh50D0ryWJsfJKYGzpqtcXbvEydTJ3PNnWYylYPT19iuiqivHGcltxcZ7wY+VQJ6lLibG0w+d9LtCqzWRIubP6TqIDdPimGQPvGEmkV5SreGFw8R2vWCyeV/7JZVt95dHWM6PuU65cHNHY6R8lRKtC3RNyUyyivvjzzGT0a2wlaz1UjXlQ3MtCko1Vz3PuwA/aEYtmcsJ0hOoxFjiaPpmyWwRi54=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(52116014)(1800799024)(23010399003)(376014)(56012099006)(38350700014)(18002099003)(22082099003)(261021121427099003)(261026140227099003)(261022115727099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?X7ALYGqwlTH2n2JSMFYA68akK1s7LGOYWQXAzAkNouvJkKePBj6tKhwepG75?=
 =?us-ascii?Q?JKqXrCR1UKTx66bCkCco2pro5fmWLS8MHaw5ap+4C+TciYHWMXA5ZilVvljM?=
 =?us-ascii?Q?NM8/Vf49tYJ+O8mKF46k5cMxk9c9n6GQ0xKX6q0OygYTtB4Ou0orqWotBgN2?=
 =?us-ascii?Q?Hrrf6mlLp9E0FO7XbF7I2UB92p7zBwOEdFk3SPt2GNUTTESQhQX1sdJ29KcF?=
 =?us-ascii?Q?mvT0vFSH0HK02gvwdjY4cIsB8L+frK7MYUPX4gnD8A+rK9sJF6XYdgq6XwKn?=
 =?us-ascii?Q?SPdqZ+1Qkbc5EFOcBEgt7KobihmSvmGGtHG8fD6yQ5c8BePX8OfIVPhlsobX?=
 =?us-ascii?Q?/3qzaXfKhkXpqnC2jAs6HkkKFSk3FuO0xuAjyULrEXXXNWBMmYcbPJSqUkLc?=
 =?us-ascii?Q?0vrJy7W2bQLWfRg1oLXGvzS5mkFE9hJGWyXb9ghukhwZcvdGcyz5hcJtZEI3?=
 =?us-ascii?Q?3a/zB8QQGiKDqpWVtBUr+WlGVLpxBLyNajpM0rlSyANZD4/cDLOwQz9UgtkT?=
 =?us-ascii?Q?oq+RyvE10Ssvaov99Og38XbB5Ik/kNntcJb61/lvrrTnhWx5VXi3k+5owGQH?=
 =?us-ascii?Q?19r/yoSVsTwanCg2ehFvurl5llqyMfJMY+7F6BYtvy88wTHKLyzkL8IZKaKz?=
 =?us-ascii?Q?0BudpY1tXv4MJrJNB3LgpE6KmIwE0O+BJNp8Ig8duqlYGX5yOp5kbwKi7Egd?=
 =?us-ascii?Q?rvgf32ooflR1VDCl5EX4vEGXk9xMOxJK/yPdwc2muCcrvJQSwwjZ1zUh2y5+?=
 =?us-ascii?Q?eKNifNNkPIcGHgGi+XPZpMoFyqSGP6BFE7bQn3t3DgJDzD/llnMcN+jXGI/k?=
 =?us-ascii?Q?5zQs4FdC3WyWg31x50CegP1AIuMXjsu1K3WnXLeYM6gwNF00+61NK4mmD8es?=
 =?us-ascii?Q?idc8qTflYvEbntcqlzTAxgZW9kwspqtMCzpA8En55UxKsol9e+ZBZsflYJZH?=
 =?us-ascii?Q?j+t379GH3+8soNuAF0ExOiV7V0qttmcwr3pPDb3F0WjeqY5x1LMqBrI9aJbi?=
 =?us-ascii?Q?QQmfXZRLYTrnBv0r57HW4j08QCZFuWaTgkKZkNIBtp3JL1erzbMpp4Nn8KNn?=
 =?us-ascii?Q?ksFzDZrIs35xoyWREq5iS3hCnSdlSc8iicED614M+546poRasraAKahW3F05?=
 =?us-ascii?Q?Gq49QbMSlm5XtiL9qs0squsH2XUda+Q+l4M1HVd0haOt6bgyJWBIWQUU5Ehk?=
 =?us-ascii?Q?B6WqEXmwxVuEs02qxc4JHbh7x+0RaC0ebwqhzmDEM/wdbfdJdt+0AqxaWGkM?=
 =?us-ascii?Q?Opbst8ZPNXNFWQhnxfZEBuZKsXJdiNsgauHDr16zUpOfIibYxTfpknvcxCI/?=
 =?us-ascii?Q?i7kZqpNFyWxbrWpCZu129mk6RMNoDDQhqo+jRd8oHAKRKu79fXm0VTdpBiXB?=
 =?us-ascii?Q?1BPKqL0RL+3M7oE+zlQcGdbMVGBWW46+r9FLkkHQ3EoL5ZahObt29oOnRBBA?=
 =?us-ascii?Q?642QhKyrNG3jY8jE4Zjg1Ch8Vi+KWnjePNqASaf4DXJ/wZfEEPySLRYbQvQj?=
 =?us-ascii?Q?9xDnkdIwqaaZBLIIFnbOzA1ZvTk8HuAZFr9zefHTMJFkCfnofFt8oNreGVjp?=
 =?us-ascii?Q?gZOK92mO792jV+RwxoRvi6vtW+3bJO3L4jNJ2AD2aZFznKAE43pSs3EOKz2H?=
 =?us-ascii?Q?d5QRcJyaHZlQsGnqUtVC+sDcAcPAnpyBMYrPRdeYeCoLX45OvNTQ53OVxHrf?=
 =?us-ascii?Q?pwKKhbALovSHSMnnvWiHFyU6wV1SwVmXx+l5dU6yPYRxVZd0TITysi/2ozp5?=
 =?us-ascii?Q?QdqDr2j7ATHQOb789Wn6EHTBBU1E1rc=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1625529c-0d50-4422-c082-08df61356563
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:27.3602 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WjUpZFjZmp8S0RU+B1gCnvY9IK/1Tf5+JglZQ2Xo61rj35NCwbwpsXUBig5v+axR3hh4SUtsHj5NGUQnjSnisXjFXJ9CjcmRDo1lFy7y1XE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9064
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

Parallels format doesn't support marking stored persistent bitmap as
disabled. Previous commit adds a warning in such a case upon saving
image metadata. Let's add a simple test case checking that.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 tests/qemu-iotests/tests/parallels-checks     | 11 +++++++++++
 tests/qemu-iotests/tests/parallels-checks.out |  5 +++++
 2 files changed, 16 insertions(+)

diff --git a/tests/qemu-iotests/tests/parallels-checks b/tests/qemu-iotests/tests/parallels-checks
index d48813b2908..1862a95a903 100755
--- a/tests/qemu-iotests/tests/parallels-checks
+++ b/tests/qemu-iotests/tests/parallels-checks
@@ -605,6 +605,17 @@ poke_file "$TEST_IMG" "$BAT_ENTRIES_OFFSET" "\x00\x00\x10\x00"
 echo "== open must fail instead of reading the missing part as zeroes =="
 _img_info
 
+# Clear image
+_make_test_img $SIZE
+
+echo "== TEST STORING OF A DISABLED BITMAP =="
+
+echo "== add a persistent dirty bitmap =="
+$QEMU_IMG bitmap --add -f $IMGFMT "$TEST_IMG" $BITMAP 2>&1 | _filter_testdir
+
+echo "== disable it, the format can not store that and QEMU must say so =="
+$QEMU_IMG bitmap --disable -f $IMGFMT "$TEST_IMG" $BITMAP 2>&1 | _filter_testdir
+
 # success, all done
 echo "*** done"
 rm -f $seq.full
diff --git a/tests/qemu-iotests/tests/parallels-checks.out b/tests/qemu-iotests/tests/parallels-checks.out
index bf3ef40bd4b..00be901f093 100644
--- a/tests/qemu-iotests/tests/parallels-checks.out
+++ b/tests/qemu-iotests/tests/parallels-checks.out
@@ -437,4 +437,9 @@ Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=4194304
 == advertise a 4 MiB BAT table in a 1 MiB file ==
 == open must fail instead of reading the missing part as zeroes ==
 qemu-img: Could not open 'TEST_DIR/t.IMGFMT': Invalid image: Catalog is outside the image file
+Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=4194304
+== TEST STORING OF A DISABLED BITMAP ==
+== add a persistent dirty bitmap ==
+== disable it, the format can not store that and QEMU must say so ==
+qemu-img: warning: Bitmap b2c9e1a4-5d3f-4e8b-9a7c-6f0d1e2b3a45 is disabled, but it will be enabled on the next open
 *** done
-- 
2.47.1


