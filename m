Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE17606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=QZ0aOyQJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBY-00027e-Mf; Wed, 23 Dec 2026 15:43:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBQ-000218-CA; Wed, 23 Dec 2026 15:43:37 -0500
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBO-00048S-Od; Wed, 23 Dec 2026 15:43:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L1nOW+9Q/cC/lwRvORg+p/AcIk3XuT2kIIBCxkvUVJx9FZoYkSRGHnQggKneREG9Pu84wcKW2Binxl7Fe6lCDWrPV1IKB3gtXjr3/D+fsFeJJhRXoKjAWatskUcr4PI0CQDQcZxC6Ckz0tyGpnI8hiTCxORBroGgZdYVm6coEhr3UB4g83SOtPNIjQMbgdpMfINuH70yNjcWddlSWFyjY9j2lXzTcH1lfA5RN1KB41vs6WtVZG8zAoRkTcX1+Is0+4xlehXc+sS/Ntpo6Iz7qjsKDHLYS0h/ccf+XNf+iWKKgG9Tdj6ujTTXaAF1YHwotOKCuyzWasdPPjSf3szsQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XQzNUv2lUUopyRqbUiwSK6CMGqQp97kjX34eozL+x+0=;
 b=OJlgm4NCmldROX7o0J/nWbs3zAh2yeuhTptm6eajVm4KkdgLZPKU+OmfitNB97TQwCAOPVlxfObS0bzZkkI161QZ2UURoRTd9mz2Dtm/ycGcwi/uK4SPR7+ZXPkiFUE8jJZCDi559a4T/tC8m0ILE3NWplaNuyC+aodeG9drMBAYGxs4gUpsEMBcdfuKMYaK2X8QrfMtxNsY5FzC0GiJuOmzT1a9mEd+D8sVbrqzCs9nwDkBbOR4uMhGsXLEMzXs92+Ys5aeWdlN+htHu3e9Qs3amTODEKJGFNaOEY0TkQ1Mq/Pbh1936EOsoSeUwKE5oSFaFWxVg5VUfTUpGH8oow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XQzNUv2lUUopyRqbUiwSK6CMGqQp97kjX34eozL+x+0=;
 b=QZ0aOyQJnAqJwTv59/2HGnsyxSnI8P+0CwHZ3U0+by4OP8YDVpbrY51fcwDP3LYesYHWW6+MR/4Fo6rdBwuyWsHO8vhHCd61mETucknuJ+eQd0MZj9wjh8FL0Eu9TQ8QKePJnzBQd4c8jpSaDQkpSr9usPG1fVtVc4o44z9U0nu7Gy9KEQx1pr5uPA8dB/kGwffILD6kFIEvq/pKIWd33vUttoZSlZW3LlPNaaXZSiVTtJqIBU9VP0vzWo4BudCJChuDJGZ5Uw3p+CrpIGpSAlBTJ1bBNb2rof3bPqu2sntYG4a+BEbe8cy1SyBXRuubAfajiXHXPfh/N0G/TxqfCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by DB9PR08MB9443.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:29 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:29 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 eblake@redhat.com, vsementsov@yandex-team.ru, peterx@redhat.com,
 farosas@suse.de, andrey.drobyshev@virtuozzo.com, den@openvz.org
Subject: [PATCH 3/3] iotests/165: check that bitmap doesn't disappear on
 failed inactivation
Date: Wed, 23 Dec 2026 22:43:17 +0200
Message-ID: <20261223204317.36139-4-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|DB9PR08MB9443:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5c015180-fbd0-4220-93cc-1cec2c0f46ea
request-id: 562b88d2-d7dd-413f-60e9-08df61356568
X-MS-Office365-Filtering-Correlation-Id: 562b88d2-d7dd-413f-60e9-08df61356568
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|261022105027099003|261022075727099003|261022115727099003|261021121427099003|261021123027099003|261009223027099003|261009221227099003|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: DoFaqDmse7s+0deNN2KZ+7jmSg+LhnecwQ3vbEwDm2roHw9ZY7lum/61XJh0japYSojn+s8seA2Hu1XZcQxN5/eRsMhIa/E0zRCTmudJN11+81KVK8ybzNm2ha33hyukyTMKQEf1EjRADBKD12XW4LZCFy4wAKWjFMj3uWFJ2TIiyByFYoS8yQFLUiiQJ4RdylXQWHThPBTcCWCwJZiFsK6dw69S8yB+8UGxvJsH3qRViFP9XNQs6NRCfpaV7HQm5c2MUX+awjRnO3HyifjQBGj+XVuDpTBoypWNAP+v72lNgJPqZvPS5JCMIQjPpkiuWgYft1oWAvtjGCemArhHM0UFBsHEHMw54dVsLGJfkXh5FIuz8kEBDBidgQcpwVpNZXNMiMGStHhwX2LXcpUocLCFhGMhAtyD7TOrQ06g+7fgmEiuwnva/sWQ2IQRudySwZfHLAyDS1NrDjHVEiUMq/RLTl53QFpnE+uVnhc1xmrrQs5ty7gXJXRcN+CB7qYUe2W7Pkx0AfvqsB9VkGVU/IwnQdJbzfoWQ/wrSb04x8HPTWqlrW5yO9GoGAO/9Tz2hdDlJEtzzouvMQDGNPXO+0m3XYcuWP1iLbwa7Yaq3iNR3u54zdD4mn3x0m4+rSLgnzQ8o5JCqDCudnZspgc/sjBPnGDyxgiXaZO3KgT8Qg0isjHpOOH1OOtBDHDudyVNcb1Y7xEdAjK+au2QuF2k9K+HZXDqceOquj+sBE60f5c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f2tixmkCwrnDMOXesJ26pt1ASm72XVDhSiWsO9TnzDheW3cwG7oBjrhD7iwN?=
 =?us-ascii?Q?0Nx43+wgRswgels3UF/Qm9UGFdkFy/qrYputCnj+Jw1+b79umBf7o3cqh/P3?=
 =?us-ascii?Q?QE9Bjndu2xAJPb9CZNzMQKKy3bgBPogTtjX8TnXLX2fYUzZ6LgYutYU57DEH?=
 =?us-ascii?Q?1X9RQbsi6fmiY+IqrYIxfRr8pPxKTmxS/MdCSHuWM5PpkNkrIsdtuoY7Azd0?=
 =?us-ascii?Q?tY8Nliw1wvyltM8+jdFB12hHZ1lUsvI32vGQngXGrpiJ87tQ4j1o3DQ0k0SM?=
 =?us-ascii?Q?CpqugNZCWWUTM7fK4iR6b3g34k3/AFehH2a15pwSw4TTTX3Kzz+LNz92JTso?=
 =?us-ascii?Q?OWADmr+wXmVS9vlhLeQqAAbCWIe8t9ofZBiWj6Y1MhmY+c9i8DNQ1JuNohYY?=
 =?us-ascii?Q?KYg9xfUlmqY00a5kdwjSKFp+ePW6PD7mb5L5L4Yv4uS4+XTxkytpP2arLIQ2?=
 =?us-ascii?Q?v+FBDUYV+tZdblgS+uOmHv6c9IkOcxXgisBWPKU81BeE2vII3xtT41fpfhjq?=
 =?us-ascii?Q?gGukojCOBBb+iHioC4urFnlQPm4h6J2HKtdDb9CPXACNT23YGCGLAP7yLMOM?=
 =?us-ascii?Q?f6ijq+j0/KEYpcml14wbMYfVHgKMEtGviKk7jhU1xtr92/A2ok8kJPPqaoKf?=
 =?us-ascii?Q?DWvbaKOibOTufdB36bnszxBtrP+5v7ED8YYr8P/aNiTfxzvqsi/wmBziWytc?=
 =?us-ascii?Q?/CNCeQlkMUSx+M/EnB81UueVY2npKAAorOG3jBMON+7d0AmYplRyK9UHbEDd?=
 =?us-ascii?Q?P7tRTltcnzu0W9Ea/7waMk4WRFK5+sPrFssihAr7UEVs5HYY43uE4W63nfdB?=
 =?us-ascii?Q?OBpjh9E27e0VQXsljy5H1inpanFWR+0G0nn0VHZbItMRoBW9kz/cEmskK5lv?=
 =?us-ascii?Q?Or0TdEfKqWQbBxVQK/cs4iYOkyfk8HqX8euwejSo4kgvVhlLGh+npm0hgZOv?=
 =?us-ascii?Q?Qm4vKpKMi03zS58c0hIB7CJ1oXd6bn6DYPHDdLRd6GK7oWZAX5CqckK6pmic?=
 =?us-ascii?Q?b1UnuFYoqIDafGQ/DVrwOb8jlmgUxEWmrusqa+YwcuSw/19wS9W665BwqLE+?=
 =?us-ascii?Q?AFJTD9SyDCh4iG3Bywxjsc686/HBPkDGGV7CSCrUcbs5S8agSJQncBCpM+h/?=
 =?us-ascii?Q?yV8pQ/dvHrS+DbJy2f9xBL12TAwm82Lde21dNTv+aMAbJNEs4cJEFFbQH9s2?=
 =?us-ascii?Q?kz/zIP0vPPwVFIrmje0x4/0wL7q5esRhl8ebW1b2xvKJP9iQK/IUm4ri2T1M?=
 =?us-ascii?Q?PRevLyRHuPHSNXxY4ETsKY2MvDsxN7Bd5LxQQJ32xMo84YAL7Huqj4PPfkoo?=
 =?us-ascii?Q?fHf1d6AVlwKhoU5ECfrjXmAuFwsNOCemF2+NarpL1yLtWmAzQiH3Fm6GVuF3?=
 =?us-ascii?Q?nlcczPVeGaiK9C4W2MwDsu5ak8y4n/i8iZVrp2ytYxitcfRH1WH84v/eT96M?=
 =?us-ascii?Q?pqAXjOUTyHQtX0Gcq+IrV6HFLIkcf4RBW/6sIb/Tz2JmbllqR5d/uaUhxuw+?=
 =?us-ascii?Q?9gXmzq2H2Tm90LysXSBl/eRNl5LsuoNk0+xCl43BJQyqhwMdrJqB8NcFj+Dq?=
 =?us-ascii?Q?+8YhE3VwMehrM3qazPqAKylr6t8g0fVy000SzWaO4ifSm/NaxJZ2kCecgcUe?=
 =?us-ascii?Q?zxDHtd1rSgoCdejhM0pogC2bxwhi8A3pdMVZo6wYy9sImSPDDXogMnZeV48p?=
 =?us-ascii?Q?g4t2MeScM86XoSrLkdpPSSfAEXDH++G26HAGG333+KoadmDtTuktJc98DBKY?=
 =?us-ascii?Q?wuQFmvdeylMI2txcy4Q6s+AmFNmX5xM=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 562b88d2-d7dd-413f-60e9-08df61356568
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:27.3988 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1hjLXLHbT0m8VFwvaA65WvwRGECc9LhIIV2Ia8Nwgdt8LGeM5kHspqhJgPV8K3kRJrqL1SplnsQ1iAihpxcNXhdGkUaldbVclfQ8b5sapE8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB9443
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

Previous commit fixes the case where the block driver inactivation
callback has succeeded, but later the inactivation of one of the node's
parents failed. In such a case, qcow2 stores bitmap into the image,
drops it from memory and doesn't track dirty blocks anymore.

Let's add a regression test: an active nbd export of a node with a
bitmap, which prevents this node's inactivation. Check that bitmap
doesn't disappear and is still active.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 tests/qemu-iotests/165     | 30 ++++++++++++++++++++++++++++++
 tests/qemu-iotests/165.out |  4 ++--
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/tests/qemu-iotests/165 b/tests/qemu-iotests/165
index 13b784fcc64..bd289afe9dd 100755
--- a/tests/qemu-iotests/165
+++ b/tests/qemu-iotests/165
@@ -25,6 +25,7 @@ import iotests
 from iotests import qemu_img
 
 disk = os.path.join(iotests.test_dir, 'disk')
+nbd_sock = os.path.join(iotests.sock_dir, 'nbd.sock')
 disk_size = 0x40000000 # 1G
 
 # parallels stores a bitmap name as the UUID identifying it in the image
@@ -54,6 +55,11 @@ class TestPersistentDirtyBitmap(iotests.QMPTestCase):
     def mkVmRo(self):
         return iotests.VM().add_drive(disk, opts='readonly=on,node-name=node0')
 
+    def mkVmNode(self):
+        return iotests.VM().add_blockdev(
+            f'{iotests.imgfmt},node-name=drive0,'
+            f'file.driver=file,file.filename={disk}')
+
     def getSha256(self):
         result = self.vm.qmp('x-debug-block-dirty-bitmap-sha256',
                              node='drive0', name=bitmap_name)
@@ -158,6 +164,30 @@ class TestPersistentDirtyBitmap(iotests.QMPTestCase):
 
         self.vm.shutdown()
 
+    def test_inactivate_fail(self):
+        self.vm = self.mkVmNode()
+        self.vm.launch()
+        self.qmpAddBitmap()
+
+        self.writeRegions(regions1)
+        sha256 = self.getSha256()
+
+        # A writable NBD export does not let the node be inactivated
+        self.vm.cmd('nbd-server-start',
+                    addr={'type': 'unix', 'data': {'path': nbd_sock}})
+        self.vm.cmd('block-export-add', type='nbd', id='exp0',
+                    node_name='drive0', writable=True)
+        result = self.vm.qmp('blockdev-set-active', node_name='drive0',
+                             active=False)
+        self.assert_qmp(result, 'error/class', 'GenericError')
+
+        # The node is still active: the bitmap is there and records writes
+        self.checkBitmap(sha256)
+        self.writeRegions(regions2)
+        assert sha256 != self.getSha256()
+
+        self.vm.shutdown()
+
 
 if __name__ == '__main__':
     iotests.main(supported_fmts=['qcow2', 'parallels'],
diff --git a/tests/qemu-iotests/165.out b/tests/qemu-iotests/165.out
index fbc63e62f88..8d7e9967009 100644
--- a/tests/qemu-iotests/165.out
+++ b/tests/qemu-iotests/165.out
@@ -1,5 +1,5 @@
-..
+...
 ----------------------------------------------------------------------
-Ran 2 tests
+Ran 3 tests
 
 OK
-- 
2.47.1


