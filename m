Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919E8606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=iRy9ACKX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBZ-000288-O0; Wed, 23 Dec 2026 15:43:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBL-0001zR-S1; Wed, 23 Dec 2026 15:43:32 -0500
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBI-0002sc-3M; Wed, 23 Dec 2026 15:43:31 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qE9M4u6GtC9syxeSEN9K9zRbL6ijNdoGqmXfwVkx9O3sf3nMPAnocQgNQLSSBfDi3qH7prbpF0pSSfV4HKJ8kutaQ4Wj0CyOLp6S9deCAGOziTukug5FZ/51J5x/7B5ZkiwzIvRLoh85wpMZxXyK5r1GFDUj/1SkW3BUgTtgHZMLhpYOuPI2O3ER0qmUaRe2mvL5+Yi+oXL7XUc3PepebrIV7w9lpst4TvLEIdTa0/phOXrmp/nrUqkKz2gZRbgcsWNS8O+OZw9yuJDRSXSZ5O1GMfUphWkhXeM+X+FTfek0Vu6C1fM4QBPdl49vq+pYwRjAr06ROQRz56iaCBWMTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yZ5+oIriNMtTnYGlwAR2AqDW3yJKgUmRUlmPzffpTdM=;
 b=W6FWR+IfPH1gkUf7f/su/5RLKNZZpQoKoHXSZYf9ygUxnH2Pp+7buhaDlPfuLy0OYwRfacY7CuXx5jECDEnIs406eEfdAlG1fE2zRfvMexUo5N1CNMDldp1BDVR25WgiCl3SAc3Ix9o4jjjnabG7/tc9lEDJZ/WIac+bJOJy3Ua05ZJw2sHQPZ5Uw/smteuloD7E4NV8UkSznphWPxRoKW2/1yTjVVv09Oz+IRIqKRTUOcINfu8/ID/GxO9b9fmSAf/ic5atZ+LGEoE+ByonFq0p5Wmxe9f4IcbGNagFdjtqzlVl6NSK8bYW6VWgqk2kMUQSvT/d9oP259lcIspTqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yZ5+oIriNMtTnYGlwAR2AqDW3yJKgUmRUlmPzffpTdM=;
 b=iRy9ACKXstmlqYxkoYk2s/tkbIdy1o1w3aK9MLbmXPwkNtNIaPp+TNiBC9t3jd1iOth7mPkx5xg8mQ6AIMAEAQ2yprlCt5h+6212hlQ8FKqgf++O2NYxYzZeYY3z6itSG9x54gyKKn1hli9E7cQmy3uo+6Qftac+SE04L/S9UpXRfHqCl4V7HBKpP6D4ByunSIeXRCuxy1EWjUCaE3tS4SGgPwur/OwWKP9+mN1QUCnJWzBYOaL3zF1V8pVGNzPaKT1O8dtE4I9M5ONBZLHqk6Ax1B/l1fmARqDxhKy2yEXxXZcVKVnkxtRBoZux4XZEtNsbkNOvi3kDXRLXdHui3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by DU0PR08MB8686.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:22 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:22 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 02/10] iotests/parallels-checks: regression tests for reused
 partially written cluster
Date: Wed, 23 Dec 2026 22:42:55 +0200
Message-ID: <20261223204303.35939-3-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|DU0PR08MB8686:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9bfd2a15-10b1-4c12-9fd4-7e056f0bb7e5
request-id: d1d56a17-5a9c-4691-aafa-08df61356257
X-MS-Office365-Filtering-Correlation-Id: d1d56a17-5a9c-4691-aafa-08df61356257
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|52116014|22082099003|18002099003|38350700014|10067099003|261026121527099003|261026140227099003|261022105027099003|261022115727099003|261028144727099003|261021121427099003|261102123227099003|261022075727099003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: 8NdfJu7YsgtpYRBsZeaXwHhSWx4nVpZQsysKg2IMESN12TINwkcntylq4wT/O+F3vsG2W2AvcfHAeTXMcB4p91tfJLbZhEj2NjRzdK7LFsgC6i2YwKT5k1GQM3XjqG6TUdRC6AYbH4Oj41f7/Ci8NCt/jLe/tN1Gi9ipnBUueMZDIcG8+8c123bAtcDPdKewP0zxyGbfzqkwp3edAphhuFZT+Qeu0Rm9qWPiWeTc6QZUcGGFcTU53OpdFuW0P+IjOJyBNrMdpcR3r1edpgysW0R3OknSxEr4nyYJlufZs2B2IjNEhPtHlqbiDc3RYcRhwO23dmpcnln7++vV/14Lai8F49P0/ER6/LtUn3lxSBFolOsf1NKOaqRR8oUT6JKlhGrF+9oCKC0Y5xsk4ZZe546t7FX/MGyiey2s5JjZH+B6G9sDRLABcjCA7cns9cxAtVeX5Jso4dQHFi/tzA8ocCmIPGJ0Pf1yJ+aeKSY/UtLHhEqYCKV4lQShzNcNdKqoRoXHanxp6qEI0LV6kROkEXblio7TUbf+BYmg9oDD/5Sv6iv9z2jJchVPz1XPENLojTRrYlPT06ZIetl5DH/qbsTvpzOSbcUIlLje/z8zP5PuLlt5Q75p/2EhKF90VCRizsSF/DPbUTekNyyveJmko4ObULtmyndF4ge3pS2DtuWc906cEdA0UP3ck3AlKHk240ZLxjbuq76qlDpZvZfCrTyFboDCJ5IySUGhCDtJccQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022115727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022075727099003)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wlukK0QB37WR+EMoD+tq34Ctw5RmtDkJNftyBi0BAx2bHE8b5i59nDfuCerm?=
 =?us-ascii?Q?hHmcncWpMd9g+ab8/QlI0Qt1OIHm1cmzry0VTeLqFkVRFcZlU4YifUjkDzzN?=
 =?us-ascii?Q?2ZLdRAl3l4cGWyhP+6treG6OocU5avaJElu0WOXTjlrN2QZqQ56D2ddJ6S35?=
 =?us-ascii?Q?gbxac39bfNLn0HlpSJShC4xpmTWRh6CfyqBmEBuNy9fCGTGxIzpON/SVDmOt?=
 =?us-ascii?Q?H4xTfG6xRaqpoTSLH7XbyStE6L1LY6YdpcKW7gFD/BZHmEvujytSz0flueD7?=
 =?us-ascii?Q?oP81K+Dhy8gPwD117L5w+06C9ITV6SaLc1a5oY/ZxS8GroVHgKuS75ZGrB3C?=
 =?us-ascii?Q?YCkFMkB8BXr4sMgIpxlIs3Ps+3j5H0BcmowKi1xpZiWMzXIohz/m05LMQITM?=
 =?us-ascii?Q?7/nZi2Y1wjcmwXk3+7pPhLwlrI/PXl0HJiqHA/7R43vsxQO0Xvx6kFk1S9/T?=
 =?us-ascii?Q?6GN8/H4AHvRFCYlHJdambvxiUIWV4wAAI7XGCPhd05EOm9oxo0Nf1eumwVo0?=
 =?us-ascii?Q?WBKSjsoFx24tCz2O63ACrPMuqA1HZZs/JimudyCUlL8sOAojP4sM4xkRtQ8g?=
 =?us-ascii?Q?7koNvxy/E9htFzy0dSQ1GoEqnrMDezt1qgBLpg+Uh7S1r3tZMY1g1spmoRQM?=
 =?us-ascii?Q?/w16uQongsGuPnbWPPbFX59jLNC2ld53/UgU3e7Qx82WU7xrFDSUOuYjbv5a?=
 =?us-ascii?Q?DGjVTJE5CgO9MeNZBdExNvEdCiLLPcsK7CnJZmNFsvxlEWolOPk337fF8Hd+?=
 =?us-ascii?Q?0XVvvqaRIwSjy1pN+AqXQnCtA+eUEZRlu4nvN20mNKN44znpLAA44uGrkIs+?=
 =?us-ascii?Q?cs420IJ01DJwZlMi6eXy7tlgzaLK8MyKy5bqevwXpfXQlH7DMQuKWt5pWw0u?=
 =?us-ascii?Q?OG5K/7GgaFdTZR2aFHllo760ejMFd5uRwXPDuoptdChF5fZUXFnghnJnaD2E?=
 =?us-ascii?Q?4vWpJPE8GrdhRvj7u2dYVMqCWilO2o9tYv6i5GWnmPvNFb/MXOBAd+zZU1nf?=
 =?us-ascii?Q?KKXiv74UMf72sIdzWjwo1E6jLOlr9D7cTPbZnyEYQ+i22dOE0XXuc90mK3mI?=
 =?us-ascii?Q?iTzVEdT8oguqY01/tWdyUtElch3d2zOZjZ2UZXlJYdrNMggLQ0DBj/Z+xu45?=
 =?us-ascii?Q?xZem2b3ABxfcru/tQvvzl9S28tS7IhExr9gCdi5VkfYW0Nx6ZfUJ+55xMCVb?=
 =?us-ascii?Q?IK2hNALww1hwHRnVVz1BCHl3yXmE3lpVegrJ+9RKcaI3AYFPjFytYkdVPp8t?=
 =?us-ascii?Q?2LWIibpm1k81Yl28ONBPKeEybhPqCVfp+WENqSnJ0FaFfIhixU7WYUzw63mf?=
 =?us-ascii?Q?QXdkwYsu1x1j5rM4becFHrIZ/+kZWOLSmexpI9xMVAKDnaPSHm5eZ3zKECjX?=
 =?us-ascii?Q?drDTlLllwOmW6L9KnrBXCQCf83e5xfH/78ml56OQLg9CIYXs90Yr0zcXlL6V?=
 =?us-ascii?Q?9ASkR4k5p2DptQJxsQKbul4HtAh2ZzZYn2gKWQuwHFXdTwQrZTWVJkhDzq4Z?=
 =?us-ascii?Q?60BhRGAFQKynSWcihetVzmbCjnAkugp5IdsKws5pqLUDmjdQE3UjqsNeFAxT?=
 =?us-ascii?Q?E3DYtYj2n0+YScqjlFUfTUh/WD5m993PvpRbED3svUKjP85NhruR5xMkOgsr?=
 =?us-ascii?Q?nlC/nrb6LqYohWA2SFgteeqLar8Zjpdp8FMu/+fg5sdufTNywb1z+hlPjnVf?=
 =?us-ascii?Q?chhyZxRNaM0NJnijZN+d0cYV7OD53yge7vPS0O1/JD8RzSqNo0qkWI6AG8Vd?=
 =?us-ascii?Q?3y7aS/rABmgm4SF3BYYd3cddS6SQGmA=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1d56a17-5a9c-4691-aafa-08df61356257
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:22.2575 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1osLAtAZEKVWjBbIe76cnk6jcxIHfRz4DPffHRpH9OGrOfotZzt73tsZ2n4yDsJfFYIqKnfkQ/eUA/cuW5yq4uGR3Pzw9OqBFIsygKfMOzY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8686
Received-SPF: pass client-ip=2a01:111:f403:c20f::7;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=OSPPR02CU001.outbound.protection.outlook.com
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

Previous commit fixes the potential data corruption with a reused
partially written cluster. This commit adds regression tests reproducing
this bug. Namely:

  * Allocate format extension cluster, then allocate data clusters and
    write them partially. Before the fix subsequent read gets stale
    extension data, after the fix - zeroes;

  * Allocate data cluster, discard it with file.discard=ignore (that
    skips zeroing it out on discard, but still zeroes BAT entry). Then
    allocate another data cluster, write it partially. Again, check that
    zeroes are being read.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 tests/qemu-iotests/tests/parallels-checks     | 41 +++++++++++++++++++
 tests/qemu-iotests/tests/parallels-checks.out | 31 ++++++++++++++
 2 files changed, 72 insertions(+)

diff --git a/tests/qemu-iotests/tests/parallels-checks b/tests/qemu-iotests/tests/parallels-checks
index eb0a32d636b..c5493a577f7 100755
--- a/tests/qemu-iotests/tests/parallels-checks
+++ b/tests/qemu-iotests/tests/parallels-checks
@@ -534,6 +534,47 @@ poke_file "$TEST_IMG" "$(($BAT_OFFSET + 4))" "\x01\x00\x00\x00"
 echo "== the check completes and reports the duplicate =="
 _check_test_img
 
+# Clear image
+_make_test_img $SIZE
+
+echo "== TEST REUSE OF THE FORMAT EXTENSION CLUSTERS =="
+
+echo "== store a dirty bitmap, it takes two clusters behind the data =="
+$QEMU_IMG bitmap --add -f $IMGFMT "$TEST_IMG" $BITMAP 2>&1 | _filter_testdir
+{ $QEMU_IO -c "write -P 0x11 0 $CLUSTER_SIZE" "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
+
+echo "== write one sector into each of the next two clusters =="
+{ $QEMU_IO -c "write -P 0x22 $((CLUSTER_SIZE + 4096)) 512" \
+           -c "write -P 0x22 $((2 * CLUSTER_SIZE + 4096)) 512" \
+           "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
+
+echo "== the rest of both clusters was never written and reads as zeroes =="
+{ $QEMU_IO -r -c "read -P 0x00 $CLUSTER_SIZE 4096" \
+              -c "read -P 0x00 $((2 * CLUSTER_SIZE)) 4096" \
+              "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
+
+# Clear image
+_make_test_img $SIZE
+
+echo "== TEST REUSE OF A DISCARDED CLUSTER =="
+
+echo "== write two clusters =="
+{ $QEMU_IO -c "write -P 0x11 0 $CLUSTER_SIZE" \
+           -c "write -P 0x22 $CLUSTER_SIZE $CLUSTER_SIZE" \
+           "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
+
+echo "== discard the first cluster, the image file is told to keep the data =="
+QEMU_IO_OPTIONS=$QEMU_IO_OPTIONS_NO_FMT \
+$QEMU_IO -c "discard 0 $CLUSTER_SIZE" --image-opts \
+         "driver=$IMGFMT,file.filename=$TEST_IMG,file.discard=ignore" \
+         | _filter_qemu_io
+
+echo "== write one sector into a cluster which is not allocated yet =="
+{ $QEMU_IO -c "write -P 0x33 $((2 * CLUSTER_SIZE + 4096)) 512" "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
+
+echo "== the rest of that cluster was never written and reads as zeroes =="
+{ $QEMU_IO -r -c "read -P 0x00 $((2 * CLUSTER_SIZE)) 4096" "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
+
 # success, all done
 echo "*** done"
 rm -f $seq.full
diff --git a/tests/qemu-iotests/tests/parallels-checks.out b/tests/qemu-iotests/tests/parallels-checks.out
index f6806f82fa7..b2218ac52f8 100644
--- a/tests/qemu-iotests/tests/parallels-checks.out
+++ b/tests/qemu-iotests/tests/parallels-checks.out
@@ -375,4 +375,35 @@ Data may be corrupted, or further writes to the image may corrupt it.
 
 1 leaked clusters were found on the image.
 This means waste of disk space, but no harm to data.
+Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=4194304
+== TEST REUSE OF THE FORMAT EXTENSION CLUSTERS ==
+== store a dirty bitmap, it takes two clusters behind the data ==
+wrote 1048576/1048576 bytes at offset 0
+1 MiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+== write one sector into each of the next two clusters ==
+wrote 512/512 bytes at offset 1052672
+512 bytes, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+wrote 512/512 bytes at offset 2101248
+512 bytes, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+== the rest of both clusters was never written and reads as zeroes ==
+read 4096/4096 bytes at offset 1048576
+4 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+read 4096/4096 bytes at offset 2097152
+4 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=4194304
+== TEST REUSE OF A DISCARDED CLUSTER ==
+== write two clusters ==
+wrote 1048576/1048576 bytes at offset 0
+1 MiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+wrote 1048576/1048576 bytes at offset 1048576
+1 MiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+== discard the first cluster, the image file is told to keep the data ==
+discard 1048576/1048576 bytes at offset 0
+1 MiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+== write one sector into a cluster which is not allocated yet ==
+wrote 512/512 bytes at offset 2101248
+512 bytes, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+== the rest of that cluster was never written and reads as zeroes ==
+read 4096/4096 bytes at offset 2097152
+4 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
 *** done
-- 
2.47.1


