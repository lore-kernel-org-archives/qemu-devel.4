Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D506D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=MY6DHX9v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBY-000275-2p; Wed, 23 Dec 2026 15:43:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBN-000206-4n; Wed, 23 Dec 2026 15:43:34 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBL-0003dL-0e; Wed, 23 Dec 2026 15:43:32 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ErRArIVOV1xyhLpZhX6FVczKyrQOo+0U/uyaVcvAtxWsO214wcDKeBj/xI61SUWFucQwjoU08kagnL9yV01YeNz7I5mFDaPIqZ5+QLiAXaW+aK9xzITOP1MViMGOHCTHTV/aUFFZ/R/5IujsC0DgdqPtFyNsMIqI6Rg8jxzN9HW6SHhIsszaAxBLxh+ufplibggN/oKR1NWj0XgC4rppwjl3zNIH/tHCJszQ7xejrbYmEotb3Fjh/OnxqcOmMP48Sxm5peSop1DFkcsTx7bGCtcQd4Q1pf5CR368nRji+T5YBbyozr7lFlsthY7E3SWFyWi6ECI9uuPuc6b9py0TgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/WVrixZmWDIH2fvplmzhVvdHRViZy3XW4+LH+iU6Sck=;
 b=lOxqKVPaIRdVie5SXLtgPgNNybRRPpBqkn8tnqAVMHhL6UAuQhHXRzpICA8VYaigGutPHUys8eCZsgAcpRvGEtL8XQOwxoPlGs1/dZVhNI9vcxpBiewWXseOmEbnwhLtS1zMg9Cg4SmXDYfamIKAJRJ/NNZFHO47jmZHRHGp3aeNoLCZK9sP7+aEwyVdu8i0LlDnWlMn8nt1SA0ZNuidLjEFJf+R8xTMBrlDKbMfrqN0wQKyXZODXwTXvWRWZ9sLKZntZ4+LVp/oE8FqchFKuCkKJa1LjjlhiNNwi0kU5+6MuHcT10nvw0vHcct09fnhALax9kGEsKe9ytwj5ShmjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/WVrixZmWDIH2fvplmzhVvdHRViZy3XW4+LH+iU6Sck=;
 b=MY6DHX9vvEesJ3PnU/GARCA81QvnMfnn8NeyJNIkYgNbielDxdOJoPQGSFQvwj3FmdEUO9Wx414jh0xNihNkQLpDHxx3Fk9JhwVKNHVeCteYUXsi8QDcnLLGZzQIcJ1eUziFux6J5+YxBQToF7VBztHs6M7VT/SqWFm7NmRSkcmTCIBoiZ1ME65a2EwE79/Rj8dQ/EsxcveLvyBQmABE21mUZPi2PnGJIIrv0Fmex0HlpZrz3NgpbFbvK2+cz5agUEW2AY5Hq62KcUKxl610eNnU48zXHVesgk1uLnTVj5atCwmETLwRE0RmXu3JIckWmGkrPpRGxWugWB3G9FS76A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by AM9PR08MB6226.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:28 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:27 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 08/10] iotests/parallels-checks: add regression test for BAT
 beyond EOF
Date: Wed, 23 Dec 2026 22:43:01 +0200
Message-ID: <20261223204303.35939-9-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|AM9PR08MB6226:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0b18bdc2-b9d4-45bb-adde-38cf7856febe
request-id: dffbae9a-b02d-45ab-da3e-08df6135647d
X-MS-Office365-Filtering-Correlation-Id: dffbae9a-b02d-45ab-da3e-08df6135647d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|52116014|376014|18002099003|22082099003|38350700014|10067099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: 35YJwx7yvpLHMZFLPgKMXoaOXxl2JsCWDlRxGMVZYkGaIso5YPFORHLpyUt0z9CrccHjNhhAi/8vlZWvXwtJp+lgRx7B2Zj2khHEWzlMntkyWYSsGeht+17h/R44+Ziwgyzmxgr8wtcOp0Egg04ecVxrJpRimQ35F88gLzxwoWMyTHScoa5mQ7UxxNWmJSaGObkNIaTyi470ADdJbs0LObqqMupKwAl9e6SoEpD5kOMxwEtorF79QZQ8qoDeTw4nh2DkOrzS0n3v2cnWGBugVH2tE7tK5HYP22AQS9InLvCXzcaIxF5BW+c5aXRZ9n104cexPOzvGTKlcIKpGrSBtdHfnNMhEKsUAt7szDUahom+pTyuojXG2l3s/aXqPxuqW63/l8JFe8bnnYvM2nXDYb2BsxEFSgzJQfUz9g9rDVnFipOqC4/f/mbqJrqSyfpmj3Gb3PMMH2M3kFkgMAhThAhx7jMirZBEyt5VEbSjGY1Bx/+5//XfNg2c91RjLkyZjoBew0HmkYByVWHKGdLSTTYKTX7IuLWf9kBqr4u88Xm6yrZ4T47DNVhno33wzP3VfN0bxYUH+5QSqow9Wwcci2VZjsfHiUagLGy5aBpD1qDuxOh1bqDeWLTpuaQk6wGtoRLsPs2Yaq1m3aFi5MQ7xhetTJwL8XLLp+oNQqCgQxy0HyuMXVEUbPPV59YrsDwXRk0XXGlFARcb+WPBY/b8p/jrBHnoXHw+8PSke3i+hqg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(18002099003)(22082099003)(38350700014)(10067099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/cyJ8I0iXQLvPGKpFxRdQpZGFQeUp8Zv6nTlZOFotO5YBTnoQqQkNBKG9Ogh?=
 =?us-ascii?Q?Tb3cQPfd4AMuqXqYpwIsNtsl0ByZYbJNAUrSA4K2V58yWg3AW/l9vEZxUPVI?=
 =?us-ascii?Q?LGcz8ASftzWme3NbF8uQLMe0dZRXyHXSiXV8Dzmkd81KAGWvTw3xYXzk6Y4G?=
 =?us-ascii?Q?aZrQ3qN3JJL1mD+shCwq7ZJEwgV0vstcxqqWKu5HsP198h9T7QttlC86Dv1r?=
 =?us-ascii?Q?Ay9/prnTYcmOHkJuVIjyVq32vfdqTSLU332bA+E3SBHZZCbQJ5eVMPug7oYv?=
 =?us-ascii?Q?wgHzaOEPe9tc7GLSGQMCgjse9/joCVYMoHKgvO4LhzZmFo2HZ4jNkzJVca9r?=
 =?us-ascii?Q?m315zX2i8dGgYboWYnco+RYz4gwCPnheOPsGQMcgqp0sf2K7TgSkqwxbIFzk?=
 =?us-ascii?Q?dXRScGJkEOa/IktzeU7b1Jr+PDL7rCURnSuzdipKoMGFYmQ/saOtAjRHAugN?=
 =?us-ascii?Q?Z1cSEEj5Oq7a6h7Twg0w9YPc96pIiWC6X2LAilTllVqmtw9qG0vEhwjLTR8P?=
 =?us-ascii?Q?JPY8BeJ8PwfzgDOVYeFGh3nzhiX9ekpHhT2EQ9PjaQsDSVHSvCoCEdACNpv9?=
 =?us-ascii?Q?Ut6Q1CeDziygpcv2PsOfQO33jIBIFt6GPJgE/j6nEba0IUuvg1kcEef1HMRR?=
 =?us-ascii?Q?pNR+t9F8eSYiK+Wl9gqJAW2suS3JVOXHgxmVk0t32qaeLUHgN6q1MFNM9tn9?=
 =?us-ascii?Q?Qjfykgqnh01M0cMBuqq/04tYNH8JeSqnxVef7OPkedtd7aTZRotFMNFslSN1?=
 =?us-ascii?Q?g5NOEIL9RTkC8dXukMKHhd7W34pqfKMi80Z7SitpXqpdNsbBn79YqH7oHKdD?=
 =?us-ascii?Q?dQoEqUC/Exc7ds3Ybj9XgBC0jIdRozUGBMripgliDmBPq6QzU+eBBh+BFzq/?=
 =?us-ascii?Q?9YQyPOZjNp8la4quV4luaZBtGksRyngaQYq1O+21r//va/uRfbkdmdxwkOoK?=
 =?us-ascii?Q?AIgNZ4XMvYfsWyvngfnavutgmmxDt8G1bMPKY9YkgE9ll0UZq0k2TuU4CkiB?=
 =?us-ascii?Q?IPImuwyVq5dXQC5w75lz5W64WhQ9X2SUIuenjFX+atdMWVTgm+3ayBuLUXp/?=
 =?us-ascii?Q?mcmpnV0XY49qJ3oCMspJ1KFhd+oRyakQwDVRDBuskXJAbKkZW9sYuf04C222?=
 =?us-ascii?Q?giE1ti2zRi3QHcRCGzejFO23TBbjrnArYHQdHujx4Piwu3WpD7+iM09yHPm0?=
 =?us-ascii?Q?Kpv1GahuPAExBdY21EmU1ZUae9QYO798FR2CqrnU+FB2HGbMr9jZven5Nn2Y?=
 =?us-ascii?Q?B6H41OAmHg85UkqNgM+9ZkXMUiBess94WMqZwRvqUrClp3ZtIFHmNMJMNEbU?=
 =?us-ascii?Q?mfOPhBn620Z/ZFf1Pgin4QInXaUz1Gh1n8EsKMd53IwZ0Vl0sdhvyoLWRl9R?=
 =?us-ascii?Q?WNYtThicVPmKy5kYGe61+SdlsWHb3nbqxy+uyf42700bmkbv+I8I2JB7Jt31?=
 =?us-ascii?Q?tfNjsoYhRNgco71Blb+Hep2WCBxUwl4B9NTd3QnPLUwPL+T7QAqsmZwQeSnA?=
 =?us-ascii?Q?FgI5SK5zuYmbr/mGZ+5YKwD/i/ca+5Vk1+qQFgSS0gJt3DFrbC9YMJbh00cz?=
 =?us-ascii?Q?x4mkd4Vjkkfz6S7NhAkiIwNrLcbqIfHbtyk6kluzw3l60BkFa4MVwRHLEyqB?=
 =?us-ascii?Q?LpHzhC4h/LeDn5Xcw/6F4TZ/lVKqxGIG2nQ4McMkD+fIj2p1xyP2YdmrPqJj?=
 =?us-ascii?Q?LNM06Yx6zEEaiYg3FcDhbTBR8trby7aVxajj5SAv8DDrAeHwc8CnSz/LhCin?=
 =?us-ascii?Q?pO5ehMwfh0wbsPG4Q097Md4CiJ2yPgI=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dffbae9a-b02d-45ab-da3e-08df6135647d
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:25.9025 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kdy0Eyy7QOp5qh9A5ocfjC4vKMF6M2IjnQKeAfKKOvXRhWaGSOZ+kQbnETNe2cimruib6uqXxVdQ4BVNJd3jKnMaYDV02pio0bm0lqEjeTM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR08MB6226
Received-SPF: pass client-ip=2a01:111:f403:c20a::7;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=PA4PR04CU001.outbound.protection.outlook.com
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

When the BAT size in the header points beyond the image's EOF, we end up
allocating an overly big chunk of memory filled with zeroes, which leads
to memory over-allocation and wrongly reported BAT entries. The previous
commit fixes the issue by refusing to open such image. Let's add regression
test which checks the open is indeed denied, with a corresponding error.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 tests/qemu-iotests/tests/parallels-checks     | 11 +++++++++++
 tests/qemu-iotests/tests/parallels-checks.out |  5 +++++
 2 files changed, 16 insertions(+)

diff --git a/tests/qemu-iotests/tests/parallels-checks b/tests/qemu-iotests/tests/parallels-checks
index e42abce5e65..d48813b2908 100755
--- a/tests/qemu-iotests/tests/parallels-checks
+++ b/tests/qemu-iotests/tests/parallels-checks
@@ -594,6 +594,17 @@ echo "== write one sector into a cluster which is not allocated yet =="
 echo "== the rest of that cluster was never written and reads as zeroes =="
 { $QEMU_IO -r -c "read -P 0x00 $((2 * CLUSTER_SIZE)) 4096" "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
 
+# Clear image
+_make_test_img $SIZE
+
+echo "== TEST BAT TABLE WHICH THE IMAGE FILE DOES NOT HOLD =="
+
+echo "== advertise a 4 MiB BAT table in a 1 MiB file =="
+poke_file "$TEST_IMG" "$BAT_ENTRIES_OFFSET" "\x00\x00\x10\x00"
+
+echo "== open must fail instead of reading the missing part as zeroes =="
+_img_info
+
 # success, all done
 echo "*** done"
 rm -f $seq.full
diff --git a/tests/qemu-iotests/tests/parallels-checks.out b/tests/qemu-iotests/tests/parallels-checks.out
index 4224d3689c5..bf3ef40bd4b 100644
--- a/tests/qemu-iotests/tests/parallels-checks.out
+++ b/tests/qemu-iotests/tests/parallels-checks.out
@@ -432,4 +432,9 @@ wrote 512/512 bytes at offset 2101248
 == the rest of that cluster was never written and reads as zeroes ==
 read 4096/4096 bytes at offset 2097152
 4 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=4194304
+== TEST BAT TABLE WHICH THE IMAGE FILE DOES NOT HOLD ==
+== advertise a 4 MiB BAT table in a 1 MiB file ==
+== open must fail instead of reading the missing part as zeroes ==
+qemu-img: Could not open 'TEST_DIR/t.IMGFMT': Invalid image: Catalog is outside the image file
 *** done
-- 
2.47.1


