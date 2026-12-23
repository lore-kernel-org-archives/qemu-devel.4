Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FC7606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=cIFevA/j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBa-00028v-9J; Wed, 23 Dec 2026 15:43:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBR-00021R-87; Wed, 23 Dec 2026 15:43:38 -0500
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBP-0003rZ-H1; Wed, 23 Dec 2026 15:43:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eoCbXWqB2pjSKcePA2NDuBHUciyeXIauNp7DdV6I0foWGro/TAAwexT/zJ1cCnVbrGcs3AUYVihqPFP4uRK+WJzFits2iydT4HHGW7QA2sirkLwINWx8ONCLm90Py5qt7o4Gz2lNgout/42oveFxZCyg17BKuYRWy8tmNOhIshp1tEy7iRDiJT77ziMvhJqVmTtMUE+YqyuJzVh2nSukhU3afcV/VoMGrgk6edl8W0DkasvXvqq7lVXZdIgD+VeU+PcZ3a1K+6gXfHRL0+yqsur1dnkchzUr3kBS75zmXBhp0kUCeykO4tPOViZQA7PqEx8S0edCGqpUJDsm0sFyxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=APbv1Ko3/DI0H8ocXTbmKLyB9DEzEoRLZG9BQB0klAM=;
 b=g5HDp+RZOnp6Idg79MYqjKU8JPzIu/rIkzyGQoQPwcBXk2O5zRJBojrrkV11qzgZ/42h/vfwGeiD3DejGt/JLfHBqaoIY3NhyjnUxM5732DXU1iyCaxw5uspDFzS6/5kEWfLKfgwMHnR1zfjbNglL1QJqS/LZlGjWH2ZrIrhYFM8SePLsn0/rX3Ynld8dz9PMWLBwWjvMskRkMGbl0s9SuknWbd5JTqMdI2C3/pilcvzG/AaZtEJSGISPt2ZkoUV7ricPvPHlMcUjqatw7sc7LohJz3GHh/agwvHrzhMROopunq2T8/QvMo52b3xVmQCK7sS7xxf65MGOaz1ZvP9fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=APbv1Ko3/DI0H8ocXTbmKLyB9DEzEoRLZG9BQB0klAM=;
 b=cIFevA/jyn0fLvLOTdHFJdjSs0/m5QPI9N9WdeKiiNbHL+ttdi4d33j6uZlGkxUTH7T5hK3Qd+seAgVOk3kGFz2sec8NTDsD4Q5ZGhK41JC74LLb2/e/F/uIACQeRY/hpUJAxOmHSgwqlI18UqwIitQLkS9wTob8gia8mzNqKsvlouKQw2VBBWnqbyttDx+/AGVx6GK2f5XCynnx+lzmSO9JbLqLvDklPBIiEI9blQgwoCMMlQPU+BatuyBqUP5ij7bc+yc4qrh/LyqOXlXmLpJ/zTyczRZdaFY3KFW27CdNK4APToGiBJ15OPRedDOvOMISLOuopnq25fwUQqMw0A==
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
Cc: qemu-devel@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 eblake@redhat.com, vsementsov@yandex-team.ru, peterx@redhat.com,
 farosas@suse.de, andrey.drobyshev@virtuozzo.com, den@openvz.org
Subject: [PATCH 2/3] block: inactivate the driver only after its parents agreed
Date: Wed, 23 Dec 2026 22:43:16 +0200
Message-ID: <20261223204317.36139-3-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|PAXPR08MB6671:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7e67c692-1b5e-4aaf-91e8-4cb4a2daafe2
request-id: 6b4ea375-dde6-4c54-c8b5-08df613564e4
X-MS-Office365-Filtering-Correlation-Id: 6b4ea375-dde6-4c54-c8b5-08df613564e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|52116014|10067099003|3023799007|261102130727099003|261022115727099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261026140227099003|38350700014|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: Q2r4wsqhIjvSKgVc6SO87RQqpXOAwG/SMSC0i/LzSkJJDp5d+zEWZ9l7G2FRznn1JIUQKJQoy5aGiEJq0ox+zM2rB7slu/7uSV4lDcha/D2/zQPEcX/4ZVHT2Hep3Abddc8BHBZnAhR7hR82d5X+3TqsWTQYTaFQrgtT9+LllAp+Gdaz3jEdcF5jmHrTsb94vacdEQelrMCQqjsYBVmuJysrlNFGN+JjT4VYAONDMLGwEiyZpVm3k6R/JB3B3Kc73DleS+fwqQI0iQdGd1K9hnmgP1Mp9JbCui2NuuFKc3KXlQHEVfu6C3mJw7NqWgRah6cwtaYRYkq6sar6pQ+sdvDQ90P0txk8banZIdo6qEHWlngjWj8/QAQePua67eAVVrsPLW8gDnQRFOzZtzJlRnyaef65xHG9TNSgwYN6knBn/5SrkD1vWL6CZ9gv/5ARM4ii2NbQMoFgenFQKnDMl8rdIdYolsXBhWvZ4k50lzE+gHNpYHh84OAnwBX8hSBIZy2kP2W1mVUkMRNYaKAmaH68QjrlhI/scJOKeL5X38QSXXdFeyPqNOji7UkO90JxohGy5b6nThNwdj6/oR0e1zRzaZNdFwLLT20d6i1rEksP2CBZgGG5Fa9dcrwOrrmzAqjNAI2DCDXMHretQJnT9WktM9Sq0N0tMDkGFkop9aUUxAg2hOaAKbMoi2vpGYEMEPjdp/EE7v90UDlzY6W7W+OjL4aMXoORh10I2Igh9es=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(52116014)(10067099003)(3023799007)(261102130727099003)(261022115727099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261026140227099003)(38350700014)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+S3pXKpwHgygRYz9q7cLpwK83ckVdOcsjw3mjl/8eWcRnCPQNBCWeKIKH/A0?=
 =?us-ascii?Q?+Q9WI3SVRD8PK4ZbCZBd7Ko1a4nxjGR6WG8eFb7aYG1yDbOAaVH0oRn+MDro?=
 =?us-ascii?Q?eifiQxW8wdICA4m65QKCT0fOyJ9rcvNIQhZRCT8Zvm0fDkKbW6KKV5ejjfIA?=
 =?us-ascii?Q?Uu0bhJZNP/23dX3Y9+lt0Diuwp35FOhzbMHZQhCz47zSGigFcabJMzzLd0xA?=
 =?us-ascii?Q?f1jU6GvJncD13A7yoq4yR4wtQvZyOebfv+tu6ID9Ly9xQuj75As8EjPZHn8g?=
 =?us-ascii?Q?mpwlfm2mmX124f3QiTcbRr2Zxht8PbQyKzL2RmLfIJLUAJNv5sxVMUYSvJZX?=
 =?us-ascii?Q?DTkF1nSULlQIX30QMyyF9yitIPYzA1PtWwurZPMYIdrHhScRHD9fD2DZWOrd?=
 =?us-ascii?Q?4LJMK8wensff5NzU1wt7RmKMSqT87zjbw4FK9am3t3XuqfnWWKQAMT6hp4h/?=
 =?us-ascii?Q?UpfyYFn8d0uphB0FeU0jF1ntnV9Wcd/xHIqfBNtM8Z8sLuhcfiDcRC7ZxVwb?=
 =?us-ascii?Q?n+jBSbmCzl7dGbPt4y8vgdysWyqYL7PKXaUpFquHAjPsL1w7JBlVk1RekkMd?=
 =?us-ascii?Q?1ZOrakbWV8RJ/ZRvDnt4gaGSPp5MxnNrHFx3UZU8BWk3Mt8f3krIAJodYkuD?=
 =?us-ascii?Q?8VOHKNZpI5DTtapZ1iwSaGqEU4Vbq59cZbOAAx8NmPMYsiI0iH2nTA8hX+Wy?=
 =?us-ascii?Q?hOFtvQqT27UQw4js0Lko9wBpWwM9ORH+f6NT/qQDBobLjLJZMwcFOtTW1d7O?=
 =?us-ascii?Q?Acoi+GLYSutaaVvsmeHbLdEt3wC+PmTzk2IjJACZV2LTGT2Sn6sZP8PRPY7v?=
 =?us-ascii?Q?SRJDCJyCCWDktvEhXGoP7z5Lm5rlCt72FgRTJa0t7gmGLPCaQq6hyFVKzL7X?=
 =?us-ascii?Q?lNt5pqSGqrHe6kPQJ6mi6GxAdqoQDhCBIx+Lg8armoqgf9cEnZYEa+sVRlEY?=
 =?us-ascii?Q?ewyQERvEx4MLwC8ODvReNiPSoEJdqIjUhE6XirxpV5xfAMpcMCQoKqttY7mI?=
 =?us-ascii?Q?wl6p0XGy+6WOHqFoUYO+2qXvNOs0CGCX6fZDOy0FscPVOtXZuCrMUrn2ODaS?=
 =?us-ascii?Q?EXIwpeQOjV8at+7lAsn/bDjDV4svTJBC/CgdhJk/+ktPKhyWDinqafHMf72H?=
 =?us-ascii?Q?TdCszcXNGseQQryiivJPoGoOrlo7aKnvQohcytXPnjbZFjiOL6O1Uu0p3Q2o?=
 =?us-ascii?Q?E8qOAYTqpIrfWq6SnLtpXzKcBi7Sii8uMDgMqSLjqU0w6q1IbPMFdt8KYVi0?=
 =?us-ascii?Q?YyQ/8/YS5HUOsXlKVka1wD4VbU/DqX8Ad5v5zZaL+6PxIpdpxrj6qm/XhxH/?=
 =?us-ascii?Q?V6S4crjTGvsA4iP/TjtbZX2cOxayLl9ijPp6WZSlny9r7bKhriuiZFl7lgqD?=
 =?us-ascii?Q?lhsDCDJI4/Bh/psiuQXjnfjU3rlSQqI6hnNyJHlH+m9CwYaKwhU0YbHo8uIm?=
 =?us-ascii?Q?SkZ+NIztg6OOqj3At41IUDg2Edrmf32p/30HH7bumUZsCwHUTIuPgvpEG6q/?=
 =?us-ascii?Q?dIuhcxr5Y0dOFLdg8bKALgDTXmrrlY/PbHP020PVoOKazTIPW4aWHdjiSSFx?=
 =?us-ascii?Q?4+wwY3aKOserl8tfNmogdF+hon+tnxO8CfGpJQKcUWXzvfSAlyQK5xRU73PJ?=
 =?us-ascii?Q?q3G14hwM6GX6GcS5egDizokaKlvHJzGEwrBCvVvATQqykrh88x6Zj6uvKZkN?=
 =?us-ascii?Q?ZvGDavQN4WpH6SWTdtoDRbuP7JFYXXoyS2h0wawIkpI3QyKqwls7faginJdm?=
 =?us-ascii?Q?T+yed3Q6gNlfy9EiueD8jJKK71dDqeg=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b4ea375-dde6-4c54-c8b5-08df613564e4
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:26.5372 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4mTnpQrLpvxr+LFm0ugzBlhI32NIZTw3nG7j6Q7JCba/Rky0bF+B2d+4ouTPJENb0FIBK/gCT3l2pzILs5Z1OXjcPl5xt1CmxG2ETFiR8k8=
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

Upon inactivation, a block driver may store the dirty bitmaps into the
image and mark the image as closed. After that, driver assumes nobody
writes into the image anymore. E.g. qcow2 driver even forgets the
bitmaps in memory at that point.

Currently, driver's inactivation callback bs->drv->bdrv_inactivate() is
called before the inactivation callbacks parent->klass->inactivate() of
node's parents, i.e. its users, such as an NBD export. So if the former
succeeds and one of the latter fails, the node stays active, while
driver has already done irreversible work. For qcow2, the writes are no
longer being tracked by dirty bitmap.

To fix that, let's do the following:

  * Call driver's inactivation after parents' inactivation code and
    permission checks are done;
  * Re-activate parents again whenever any inactivation failed.

Fixes: cfa1a5723f0f ("block: Drop permissions when migration completes")
Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/block.c b/block.c
index c3e7059556a..0533a6d0248 100644
--- a/block.c
+++ b/block.c
@@ -7048,19 +7048,11 @@ bdrv_inactivate_recurse(BlockDriverState *bs, bool top_level)
         return 0;
     }
 
-    /* Inactivate this node */
-    if (bs->drv->bdrv_inactivate) {
-        ret = bs->drv->bdrv_inactivate(bs);
-        if (ret < 0) {
-            return ret;
-        }
-    }
-
     QLIST_FOREACH(parent, &bs->parents, next_parent) {
         if (parent->klass->inactivate) {
             ret = parent->klass->inactivate(parent);
             if (ret < 0) {
-                return ret;
+                goto fail;
             }
         }
     }
@@ -7069,7 +7061,16 @@ bdrv_inactivate_recurse(BlockDriverState *bs, bool top_level)
                              &cumulative_shared_perms);
     if (cumulative_perms & (BLK_PERM_WRITE | BLK_PERM_WRITE_UNCHANGED)) {
         /* Our inactive parents still need write access. Inactivation failed. */
-        return -EPERM;
+        ret = -EPERM;
+        goto fail;
+    }
+
+    /* Inactivate this node */
+    if (bs->drv->bdrv_inactivate) {
+        ret = bs->drv->bdrv_inactivate(bs);
+        if (ret < 0) {
+            goto fail;
+        }
     }
 
     bs->open_flags |= BDRV_O_INACTIVE;
@@ -7090,6 +7091,15 @@ bdrv_inactivate_recurse(BlockDriverState *bs, bool top_level)
     }
 
     return 0;
+
+fail:
+    /* The node stays active, so the parents which agreed are active again */
+    QLIST_FOREACH(parent, &bs->parents, next_parent) {
+        if (parent->klass->activate) {
+            parent->klass->activate(parent, NULL);
+        }
+    }
+    return ret;
 }
 
 /* All block nodes must be drained. */
-- 
2.47.1


