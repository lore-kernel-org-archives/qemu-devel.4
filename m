Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FFA606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=gpf0gWps
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBY-00027n-Pz; Wed, 23 Dec 2026 15:43:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBL-0001zO-MK; Wed, 23 Dec 2026 15:43:32 -0500
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBI-0003FO-LX; Wed, 23 Dec 2026 15:43:31 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ot/L2gpTXm0tTdlPO9lRyvn6lKCsUqzdp5ZDGR6nOiCMnbzsixhjuUNDAnIeqOmxhROZ8PSfo0uhVaqcLB/oxqRKHpvldVGSZaX2Qbk9XVpqikn8AtwZa1PHoWC2B4HtA5vQe4zuXyTtz3iRo+quZIMpNM8dY50SKcSjdK6QE/BdtymEZJxnU1g6A5GjpVcHxrcpf5CZepRb7CqOhwRmoGweQ6WSjIe0zeMER+5LNrzvCMXE/vHDTUb3lZyuPDB7EoJpT9WsSNC1/eqFzsxeZTonybtqG8SM73soa02P9GpPx4/Nk4xE22BsKhYMx51/kFZRpj+NHw6MAdmY4QMLEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=of3E7fpc7Rh88sFP2iayMZWDT7Uol1c0w+8TV7r0rpk=;
 b=aWwsOkfIXRc4+FgdLHmSBXP/KRg57OlQcFph2oEjjn+Y3Ca809lwCk4Fv35pOKuDhERjbBGJ9JDN88yQpUTX3AFLR5WVWs1y41c7zQ9LRGOtHVeA/Ok5dx2+34kO/R0a6iIxQCIDqyAlb04bJt4SsZSTsWESYQZlVcLxPy1cKIEVM4FQohZP1pY2kUlql3GGa/tLSgLR78saL/WgC2/xmkHH/XdUJYG8DN3qy0PlWTVXej5uxpO0NDGrfg/u50Ylh32VZue7EHh4v8h7Xs10Y/lmpISrWEls6QtkxkFboWd9QUW/HcDOIX5oF0cXMEbizLEenrOfYN/2AbwXh3wIGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=of3E7fpc7Rh88sFP2iayMZWDT7Uol1c0w+8TV7r0rpk=;
 b=gpf0gWpsdkdJ34GfzkJbG5WYj5x8r6bcaUlX96umItZKOcYtK9knga4RO/BnsjLpoM5WnDWDVTEAlp116KqCPvWNUy4TGBggCJt/CJ8pyJcAa1N15xNwEEW7sYMadeoNhArmO1Qz5r8Pl8YqfXMIXPcEja9Vc3tl+H/n42IwAT/p7izrOF/46U09z1fenougepbTnoe/ki3SUrJJ25aO8BRmajfAZIuKVAGt/mcLqwCKP0WvAlrhoTXeGc0I+AI8cto+209380ecVQ87+KzTpccvpDRF8Su2db8EehSeksEIg+bwF0ewYueC51EzSX4VTJoEwG530+TcC6BC+VjlQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by VI1PR08MB10244.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:24 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:24 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 05/10] iotests/parallels-checks: cover a bitmap left behind by
 an old writer
Date: Wed, 23 Dec 2026 22:42:58 +0200
Message-ID: <20261223204303.35939-6-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|VI1PR08MB10244:EE_
X-MS-PublicTrafficType: Email
client-request-id: f32ca23e-4bf4-434c-abb5-38267be29c86
request-id: d84deb48-6f4c-44d8-1f26-08df6135633e
X-MS-Office365-Filtering-Correlation-Id: d84deb48-6f4c-44d8-1f26-08df6135633e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|366016|1800799024|23010399003|5023799004|56012099006|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261022115727099003|261028144727099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: Xw1IV/zQcNf8U0K9OQjkE3NxqK0Z3kQR5or/ZLkRqYt5a2r2qnszEH+4z43sIODrhetaQa1V51g1Z5StMq6dq9Wb0ZqWd49c/tztiLdjMnjny6j4JqZjM9MMg12XA5n+G/RUpCRtym25MgU1ikScv85Skf9OF1CoYbPN4RtzPEwXceWOKrIAmFn695T04ZS//AS/YzZn8KXL8AmEbg5qPfUJjRTGo7KM3MeDtl8EScfPLJwEkFVy4Qswct/gSC0dBa5dmTQMji4YbNezAfIXdx4AiV9Cyty0a9HerpzDriJE9pAOoMjzZR7pzbdw3ckBD1DjIyo25UOFAuzjDOviGvBcA/iMQYc0YLSaH9sZJ1Xsz3NIjQaGqH3dBYl4J+/RnN5gRs2DiepzOmPTSaoemrKzutBQDYgw+Mx2BlDKqlhr9G31lCKche1oCELeC60QPyMxuizpUvVv0c5KG3Xw/Yl1IZU+/oQctqMppUiR/OHR2jG/S5zXWkZds7//ufxllMQuAbxgsSYtJCDiBMycamB0MG7mCvwEXFUyzVc/I39jqrodb1+D9BjdTxdggy/RmeH1nqZxNmvWlbnhM1259K6+8uZKDWmDCBb+FXhGgPuOMsDLoCSXl9P8KETmxxjh9EYsueT1zFTEmlSWMmpwDjFr1hnByxEpENxI3I26eWRdC+WhW9hree9hUNtqtPfg1WQiaU20wFaFsO/MW+kYJFwLCayMo5mSW7ewgoDD34U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(5023799004)(56012099006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261022115727099003)(261028144727099003)(261026121527099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?i6WB3cZ0216Kz9KHD/nvsMeVYtHGeDvCAxjumJlUOQjHg005H13dokzAKr2j?=
 =?us-ascii?Q?SLndXZxRO+9+p55VXnh5flZHw/uy0lTdGFmoGfratV7RCZa8RDO2Q+4a9vNL?=
 =?us-ascii?Q?JE3vN2kMq5Gh8P44nErNhvVFcQ8fPEbi4lysWkS8fw31/HhTxamsW/v4WdHh?=
 =?us-ascii?Q?KNHr8qfFs7kqo8qTmxIlR1llyDxjN4ySMrQUSbRSb1La38iCH8ygq71gsAyA?=
 =?us-ascii?Q?mb/x8rIyIWLNkkMyRWLjLFrsitHr2iXtVIctlS5p20DWlzzwOkTau+wwzUgx?=
 =?us-ascii?Q?sTlflcDFcvbvzCdyhT7jZSgwy6j7FkpjNaeacS4ctxNohNT+lGip9xMUd4ja?=
 =?us-ascii?Q?EMybjZ4pWbdVQCzs0I1uKvtGp7ZvwcS2C1iEYeoSnp51s5ZdDKjTubjeEXJx?=
 =?us-ascii?Q?1ZCgZ5Ss//sng4PMm/pKOQyOe5HeJgYXFuT3HVtUxLdalfC4RnnEstJo+vZ+?=
 =?us-ascii?Q?gdYVUYDxLcfmpSQzUb6lqERsK7Ljs5f7TxZVrbcwmO2MtfdpA7puHHnajjuo?=
 =?us-ascii?Q?fMZb3oQcf2/pTnNh+87Dd7oJbDCvVOp/UChYTj5PyJQMCtEydg2M77gFFnQu?=
 =?us-ascii?Q?IDaMA9kf+vdTnSlTn074crzXE0QZPl2VJnkz8S7zJUIDS44998TsRbfjvVkU?=
 =?us-ascii?Q?IxkGrQawg//f7bpNikT7tKOhgQkKQXfkyeZWax229mJrcxnwjnRYhi+kIAXh?=
 =?us-ascii?Q?IDxlTor1NVE6U+urqG03eOwh/+ztnngKAYYQwAk9ixk6Pjg/gsgzPfHSafPM?=
 =?us-ascii?Q?4IqnE3sHpHQQ/tOVe7Q4ffoSYT7kd1LgZITx9oswS7dyDc95zFV9JVORgcRZ?=
 =?us-ascii?Q?bOBzx53aFow/sy3zjF0Omn+AgbqIaNmPxcInJl++RaoFrBupAqABU5z1Pt8K?=
 =?us-ascii?Q?ZrfwmKHvphTHvC9SW2q9ukjbXDQlBVY14HZoUpla5U+o5u8c3oG0ybMQprHC?=
 =?us-ascii?Q?QQ7llnRmj8Y+bZDlQmGDW+hUmbrHkwbdH1qlqjWk7oOLVSg1Hcajvv0YXC5X?=
 =?us-ascii?Q?OCiw+61E7P59fJ10dhllhH6NuBoKSCvKaGDg3LHQg0+kFs47RNKaYi8HCm3W?=
 =?us-ascii?Q?yzLPs6SQbj7id9nEZ/nMyLwT+sSG95HDyW3ICdin4xQYKBwYxZzsf/Ca0KnH?=
 =?us-ascii?Q?+tja9xwgxb9y/x2Eo+1Hp5jsawuMdm4hOGnKMT2mgQiwbrX78OFzFDxni1UX?=
 =?us-ascii?Q?HNC3OvF2k7speAFXkuKGkwb9I1DEcD93SjYk001hhbN9UQR29NwLsliJlBDT?=
 =?us-ascii?Q?64XM91sFliCBaJDAPnBwDZ3fzsJd1VqpkkU5tt+oo/tUxLq0JnCVHucd49JZ?=
 =?us-ascii?Q?775DpQvdF35eZLFDxG2zSuYR2PDbrnuwg+/JHjrlvAVpqxIHt8Iq6GT7QFDo?=
 =?us-ascii?Q?pSfEdZPElBzMK8d+tALaaH0iZs/OJQ3vm2IiTGCIAZamX9rFUny042hVDdcE?=
 =?us-ascii?Q?7yV6ZqoXwPrhHRGrqgXjwgCUJTyCU+nPg+Aruj15eUiUv6y07nznHhSF6NoQ?=
 =?us-ascii?Q?ulnxARTq9pUZqHTQ3BZd5sxZPgL+AZ0iHNCEsjSeO3cxxEqpY+HPQIMoMCXq?=
 =?us-ascii?Q?bhUE+5vjnRvccQ/ErZDNtdrX4NqvSwm9lMVmyzSUj4vIz4EataU/nfwDYr/4?=
 =?us-ascii?Q?C8rxYE0AVhWQ8UQSUtMJrZN1X2mItU1Q3LyQt4uNMyC3zsi7RIt+ogO2d8H8?=
 =?us-ascii?Q?aRGkHvP5S3UI1m2hVHhLBCYZS72P3vyIHCIRHezMCiRxoB8PvoGE9NpzfII+?=
 =?us-ascii?Q?fb8xS4pryIotiDSZmdRpJXIE239llRQ=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d84deb48-6f4c-44d8-1f26-08df6135633e
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:23.8459 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IcfwieQsqHKUjKD1g0ev375fjoQY/FxjLOjgqpChsKqNTCM1Gr3LRUCMrgRhxkwvH/WG2EH3iKNNJSULhxPSE51LKCB1NdsAPRJGHGI0Jek=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB10244
Received-SPF: pass client-ip=2a01:111:f403:c201::6;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=AM0PR02CU008.outbound.protection.outlook.com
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

QEMU before v11.2.0 ignores the Format Extension of an image opened
read-write, so its writes are not tracked in the dirty bitmaps stored
there. It leaves a zero in the in_use field on close. The previous
commit makes QEMU recognize such an image by that zero.

Add a regression test. Check that a clean close leaves the closed
signature and a valid bitmap. Then emulate a writer which does not
maintain the extension by zeroing in_use, and check that the bitmap is
reported as inconsistent.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 tests/qemu-iotests/tests/parallels-checks     | 19 ++++++++++++++
 tests/qemu-iotests/tests/parallels-checks.out | 26 +++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/tests/qemu-iotests/tests/parallels-checks b/tests/qemu-iotests/tests/parallels-checks
index c5493a577f7..e42abce5e65 100755
--- a/tests/qemu-iotests/tests/parallels-checks
+++ b/tests/qemu-iotests/tests/parallels-checks
@@ -441,6 +441,25 @@ echo "== guest data was never in doubt =="
 # Clear image
 _make_test_img $SIZE
 
+echo "== TEST BITMAP OF AN IMAGE CLOSED BY AN OLD WRITER =="
+
+echo "== add a persistent dirty bitmap and dirty it =="
+$QEMU_IMG bitmap --add -f $IMGFMT "$TEST_IMG" $BITMAP 2>&1 | _filter_testdir
+{ $QEMU_IO -c "write -P 0x11 0 65536" "$TEST_IMG"; } 2>&1 | _filter_qemu_io | _filter_testdir
+
+echo "== a clean close leaves the closed signature, the bitmap is valid =="
+printf "in_use: 0x%x\n" $(peek_file_le "$TEST_IMG" $INUSE_OFFSET 4)
+_img_info --format-specific
+
+echo "== a writer which knows nothing of the extension leaves a zero =="
+poke_file "$TEST_IMG" "$INUSE_OFFSET" "\x00\x00\x00\x00"
+
+echo "== it has not updated the bitmap, which is marked inconsistent =="
+_img_info --format-specific
+
+# Clear image
+_make_test_img $SIZE
+
 echo "== TEST BROKEN EXTENSION OF AN IMAGE WHICH WAS NOT CLOSED =="
 
 EXT_OFF_OFFSET=56
diff --git a/tests/qemu-iotests/tests/parallels-checks.out b/tests/qemu-iotests/tests/parallels-checks.out
index b2218ac52f8..4224d3689c5 100644
--- a/tests/qemu-iotests/tests/parallels-checks.out
+++ b/tests/qemu-iotests/tests/parallels-checks.out
@@ -302,6 +302,32 @@ qemu-img: warning: Dropping inconsistent bitmap b2c9e1a4-5d3f-4e8b-9a7c-6f0d1e2b
 read 65536/65536 bytes at offset 0
 64 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
 Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=4194304
+== TEST BITMAP OF AN IMAGE CLOSED BY AN OLD WRITER ==
+== add a persistent dirty bitmap and dirty it ==
+wrote 65536/65536 bytes at offset 0
+64 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+== a clean close leaves the closed signature, the bitmap is valid ==
+in_use: 0x312e3276
+image: TEST_DIR/t.IMGFMT
+file format: IMGFMT
+virtual size: 4 MiB (4194304 bytes)
+Format specific information:
+    bitmaps:
+        [0]:
+            name: b2c9e1a4-5d3f-4e8b-9a7c-6f0d1e2b3a45
+            granularity: 65536
+== a writer which knows nothing of the extension leaves a zero ==
+== it has not updated the bitmap, which is marked inconsistent ==
+image: TEST_DIR/t.IMGFMT
+file format: IMGFMT
+virtual size: 4 MiB (4194304 bytes)
+Format specific information:
+    bitmaps:
+        [0]:
+            name: b2c9e1a4-5d3f-4e8b-9a7c-6f0d1e2b3a45
+            granularity: 65536
+            inconsistent: true
+Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=4194304
 == TEST BROKEN EXTENSION OF AN IMAGE WHICH WAS NOT CLOSED ==
 == add a persistent dirty bitmap ==
 == a guest write may reuse the extension cluster, so clobber it ==
-- 
2.47.1


