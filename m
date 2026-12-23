Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91204606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=z0axhX4U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBZ-000283-KB; Wed, 23 Dec 2026 15:43:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBL-0001zP-Nc; Wed, 23 Dec 2026 15:43:32 -0500
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBI-0003Db-A8; Wed, 23 Dec 2026 15:43:31 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IjAb1swGZGDGYfwJyLIyRx5Qv7+l0eIMSiLfprXOspRgZ8F/bxut3jrpDHAVyNYcKe0g2sYgPkZLZPi/mZWOGeIeIAWFossur05AlgG08MNHwHF5/OwzIflSu3bBiMm9I38MZ+eCCOoj/ChlXXjKhQx0TiRJ/81crEFIwextMUB9xvfs/rkanSyB6h3TRCd/xYv9R8eI+wyRuHklS0SxVmXTk63goKDBzZ6hLUVHZA+r/1a+q5tj+H6eRkaTLe5Er/Z9YzasFyODHEsaGp0Ey/6U6W7mTeIyEOwAK4cI2rt9Kr0TaKpxRYmH00UjUsBLEvT8QgOO8pzf2oi0nw26eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XEEh6RzmseH0JY3zBPPQQHvn3swDKO1KYwnOwMIonvc=;
 b=gUJ7DCy86wt+i5TdUo+w1gbGTqdzuL2XlBIu54tdJup9mLF/32V+uSM3gtHedPISprbbfsGtEGB62rcCvSc70Uzs9kmkqbV3UfOUlICElnllpRNEZZIihFOblVxFa7x32LLZLsZf+W05yqqie3ijjwVAaY1JrAHclDs3jtoM0fpZO3Ex4qrnu72rhmj+QAEm7nt6lX2NfJT1Y/QQ+FHeYOh/CW65bseE1jQcK2GmCYagq8ldvfp/06kWW+pUafo1yhaNqB7dxzQKicOzMNxLfHHKwuQ0Y6X/k2Bz70fSs3XMw/JGwb1KiU2PhNohp9O+FnI6y7KCE0rJZjS1uhdKPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XEEh6RzmseH0JY3zBPPQQHvn3swDKO1KYwnOwMIonvc=;
 b=z0axhX4UvKmv15Ch74DN8U5j73rvnlaJIWptAq8/qvn9afkGjGXr6/nIi7hknx+fSyFGzf8KJfIkhHH/mwOHcLGF8pkm4weavZfZEinWkbaKl3O2K1W3wmHkLwC8BQYmRirOWKg3GRi0OTH5Xn8REkIeNH+i5XlawJhXAV4XjYH8ZwBM6cWKYEpzdfo3Cd52CcEo7LloTWWj+G5STa0WC2sS4KFCRZG/LSUSDfXND/gGNIb0+Z8S/5hEGV6O34rQA4iJrXQuEhpQp9kpw/MwtbMrMqx13xkqDEY/jopjc2LG2p7CsgrGWgdc9iQHI3BGLZVolFbvix9aIcryQj6xFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by DB4PR08MB9142.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:23 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:23 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 04/10] parallels: mark bitmaps as inconsistent on mismatching
 in_use magic
Date: Wed, 23 Dec 2026 22:42:57 +0200
Message-ID: <20261223204303.35939-5-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|DB4PR08MB9142:EE_
X-MS-PublicTrafficType: Email
client-request-id: 99540dc2-439d-4a21-a2b7-f38923f532b8
request-id: 39192a2f-b75e-4fec-1242-08df613562ed
X-MS-Office365-Filtering-Correlation-Id: 39192a2f-b75e-4fec-1242-08df613562ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|23010399003|376014|1800799024|366016|56012099006|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|22082099003|18002099003|261026140227099003|261028144727099003|261021123027099003|261022075727099003|261102123227099003|261021121427099003|261022115727099003|261022105027099003|261026121527099003|261102124527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: A6xvvymU81c3kelZXkH/ZjxQH9UbfySWcLZoB21JoEW1rlFfbl5S/4Ex9KlvxHelGEk8Vq3seWDZPcXTyWOqzSkqMwLOc7N5B0ADrdTYq04fGKw4GhFodLWRdFlr60ls6WeiPxfeQX7rcLpyvetALof3pVt1ZVFs+OxOHRokMRaamz2x5ql2Ua5esLfaBG8C4235jlVlwkTdFLB/Ko/zKercM0ltHtV5P81rwhEkjSchfn8/KMxkGiq/oSoRV0rRFBYkE1UBAo+GPknnZMSZf1aiwwpQ7yJbgE2lSeZ/ijix/xywc/tlrvREAslVjroaQebjgdQhe19mviKBtyaavtkou6A/VvTUyOzdtqKtiSe/+SxUaHjvCJXIS9itVARfRl4VvsIH6sbzXubg/3MvBk7syO3sWM22gFqkITcXX8H3oOQNq6CffGvpXtHsRoc3kObXnYBNMufrlNraLIcB8b4GMo7XbIv0pWkH93cLa39KqmxN1AhYowqsHX8OYYTxin3iiwsgmJ2AzkVUzwMQrQWoUH0fFiy/KmBa2grxFp6/eEctFjp7aggfxnCle+NuxT7YUjfQDwAtaUjiLcB3hOrtXtPZgK6SCW2Q4e4GSY2JEdAwRta0QshN730uqZMMtbUrQGppyVwF4b0nysusUphCStgtBArPDUAFrdUWOjpFT0iHYidTdmHjVP3a9WqxdqsqEShgATGKuwAGuVxG5w+ISh0UIWGwxv/GmHVZlGI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(23010399003)(376014)(1800799024)(366016)(56012099006)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261022115727099003)(261022105027099003)(261026121527099003)(261102124527099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?z7bmlaibnzTuXWLFeXLrvLQB/fzRsZ1b+PEntgVGYUieAwHx4AV4OZEOf0Nq?=
 =?us-ascii?Q?xAJOJ6V8XbT6wyrOE3wswJPO0Z5kFkKWAzS/Fey0cFMg9mw1cRWHxOVxIAjk?=
 =?us-ascii?Q?Kx9GSE8rJJ0PEiscQE1pWRdMvtljOI29m3Qa+a6EIzvXPOCFnP+36R2DrMd7?=
 =?us-ascii?Q?Vobw+TXhqcNRP1CPVWi2PJ5Sxt3Uz3HD/W+F0eBXgASNPqu3s+mbGg723jkm?=
 =?us-ascii?Q?yKWwYj9yK1fVED3ywyuWfq2ggU4P1pViY0YZG7MSI2jWM9Jdh46oeCbCRsTQ?=
 =?us-ascii?Q?CekzrX3aKbnrD2ylV9qn+X8a7ei2o2H7gNAQ7g+SqZO4E1K20U0XhTv/xfMr?=
 =?us-ascii?Q?Wsz/AKycife67T8QL3Nrl05sT8uJIDTXySGI69vwEuRFRfvFs6akHW8g8Rf+?=
 =?us-ascii?Q?lGbk6AqLxCx8cEyrTnnILNZc0uWbOrko6aTGGwuJsb+1bkABq+72TySwdBEJ?=
 =?us-ascii?Q?WwX3blKnhIXZJLZ6bVJkNri8XL7b/RFdSwib+02gWCxyQJ26eBeLsV/I9zTm?=
 =?us-ascii?Q?lt01DQ2QhRF7MVz+gKhe5fPmSuVNTOyAEnZ9ubpxg17u3zeM3tCVwJ73YFay?=
 =?us-ascii?Q?z6zC1/xLN4ckIVRhQy69FRAfIHNMq2Z0AOoAWW2M29H0kIi88Ow5e8XFgBsV?=
 =?us-ascii?Q?L1AB0I/2gLG87ioAxJlHOHhegS4dPe7UuJQGYrsp6skYKwM3PG1Me4RcM5Hw?=
 =?us-ascii?Q?lKYSeEq49KJkXZTLWSyCn5zeNGj7RQo/8yqndV0qxcmyaJF6MvVeunfbpzYU?=
 =?us-ascii?Q?XDFcMDlV1gMTnIlQu9zR7pt+XzvFkEq+u07z7v9vfNxfa/7pPdkXNZJH+4lB?=
 =?us-ascii?Q?+EuB+jDfwgNJ0HxK8Mqdi3U7NXzzyDnjWl6/wY/XBmIksu97eIOUk4u+kLfQ?=
 =?us-ascii?Q?sRUWfWCVtUWae96JmVHoEQVWutttwHoiNhrX1tLiM3UJXYNmkyHlpoTLppdr?=
 =?us-ascii?Q?6uzjklU/wTc6lpMSWnNktla/dS2DJXt089ON2gXA3IMcF2KPxCyhh9A26kl7?=
 =?us-ascii?Q?A6luZj4yoXEei3ii3s7LqvRWg2qSTN8esPTjaNhhqZMsWnIIkNFrr2tPkX9H?=
 =?us-ascii?Q?f1kBd9riQNQwEEuAv1iVHLkupRKG/7zmwQzz7fN+ZpFjtcOCcR1vr6IHzWuc?=
 =?us-ascii?Q?yQ4xtdSMsRRD4Zi+qunK1KyYAwEQjTSKwPki6Vxh7ATgmeEb4gg4gKzirA6U?=
 =?us-ascii?Q?WPRC6+OhMg/26MC172I8x1NJf9vEw4mGdZy1SzSN3MzbrJdAfp7tbiTUGTTf?=
 =?us-ascii?Q?H4J9RrYdcVuqF8Fskx0RH/aQYZyTw3NgfCxdCGFXaNHZa3toJjRLdq8TEOm4?=
 =?us-ascii?Q?E2OUDMnYONfSlQJmYpmfYyDvT8trk3gEsM0jt1W82YkrpqZnOCsZeJxWHnAS?=
 =?us-ascii?Q?ImIgoLiQo3XPEMO6T4M5CQA+rqDSELFBJNPj8mp6lQb7SmkrNqnuB31ax9h3?=
 =?us-ascii?Q?X+JnFceXY1BIKMd8mW5ndfBA0JS3udA3NOxEJwKN3i5ofRvhohXDMz7+2z97?=
 =?us-ascii?Q?tpossnpAoj0FHrPBLMbD6RHQRIQWWMBv5nrgiyjhcLC7QqcuzJFHDDjm21uB?=
 =?us-ascii?Q?h146AWGrlOYBjpN+KFTGvIMja2iOtgXkyJQ2TQZmd6iE7NDWIBFlKG/oG4Ov?=
 =?us-ascii?Q?cOxg+uR+GPf6D/AbdMpofeRmM271kla0NXL6d/gS36vEGGBUmzR2LlaIxyH+?=
 =?us-ascii?Q?FjiKgP/tXTeSogQDHrxlWezlNT/t1kDi6x9Vy1815lafYLlWkzllHgb8F63j?=
 =?us-ascii?Q?WJTXBjFPhdN+nrrEMewW5kwYlCBJjl0=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39192a2f-b75e-4fec-1242-08df613562ed
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:23.2300 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aXZEvGosFiLN3tmc3zaDTQdu4UAhzYv8NKDPvM1fPP2TK3Qu3jzLVilZgmy5TEkg1EEdDE2Athe9ruefvX/9ekg1vKO9t8tTF0b5KQQEDxw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR08MB9142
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

Starting from the commit 19f40ae0f57a ("parallels: Let image extensions
work in RW mode"), dirty bitmaps track image writes in RW mode. That's
QEMU v11.2.0. Before, opening the image in RW mode would simply ignore
the Format Extensions, including bitmaps, with the warning "Format
Extension ignored in RW mode".

Now, suppose the new QEMU (v11.2.0 and later) creates an image with a
bitmap, performs write ops tracked by that bitmap, and correctly closes
the image. Then old QEMU (pre-v11.2.0), or any other writer which is not
aware of Format Extensions, can open the image, perform write ops
without them being tracked in the bitmap (bitmaps are ignored), and
close correctly. The image appears healthy, bitmap is reported as
consistent, but the written blocks aren't marked dirty, and next backup
becomes corrupted.

From the docs/interop/parallels.rst:

  44 - 47:    in_use
              A zero in this field means that the image was opened by an old
              version of the software that doesn't support Format Extension.

The previous commit makes QEMU be compliant with the parallels format
specification and write correct in_use magic 0x312e3276 upon close. From
now on we can determine whether the last writer was aware of the Format
Extension: if 'in_use' field is zeroed, then it was not, and any bitmaps
present should be treated as inconsistent.

Implement this by adding BDRVParallelsState.ext_untrusted field which
is set upon image open whenever the in_use magic mismatches, i.e. is
anything but the closed signature. It is then used in the two places
which decide whether the extension can be trusted:

  * during extensions parsing, to mark the loaded bitmaps inconsistent;

  * in parallels_open(), where an extension which fails to parse is
    dropped with a warning instead of failing the open. This used to
    apply only to an image which was not closed correctly, so reword
    the warning accordingly.

Note that an image closed by QEMU v11.2.0 carries a zero in in_use as
well, and can't be told apart from the one touched by an older writer.
Its bitmaps, though valid, are marked inconsistent on the first open by
QEMU with this change.

The hand crafted images in iotests/parallels-bitmap model a cleanly
closed image, so make them carry the closed signature. Otherwise their
malformed extensions would be dropped instead of being rejected.

Fixes: 19f40ae0f57a ("parallels: Let image extensions work in RW mode")
Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block/parallels-ext.c                     | 2 +-
 block/parallels.c                         | 7 +++++--
 block/parallels.h                         | 2 ++
 tests/qemu-iotests/tests/parallels-bitmap | 5 +++--
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/block/parallels-ext.c b/block/parallels-ext.c
index 8b8035af91a..3da3383746b 100644
--- a/block/parallels-ext.c
+++ b/block/parallels-ext.c
@@ -335,7 +335,7 @@ parallels_parse_format_extension(BlockDriverState *bs, uint8_t *ext_cluster,
                 goto fail;
             }
             bdrv_dirty_bitmap_set_persistence(bitmap, true);
-            if (s->header_unclean) {
+            if (s->ext_untrusted) {
                 bdrv_dirty_bitmap_set_inconsistent(bitmap);
             }
             bitmaps = g_slist_append(bitmaps, bitmap);
diff --git a/block/parallels.c b/block/parallels.c
index 66584e7afe2..50936807e98 100644
--- a/block/parallels.c
+++ b/block/parallels.c
@@ -1454,6 +1454,9 @@ static int parallels_open(BlockDriverState *bs, QDict *options, int flags,
         need_check = s->header_unclean = true;
     }
 
+    /* Only a writer which maintains the Format Extension leaves the magic */
+    s->ext_untrusted = le32_to_cpu(ph.inuse) != HEADER_CLOSED_MAGIC;
+
     {
         bool ok = parallels_test_data_off(s, file_nb_sectors, &data_start);
         need_check = need_check || !ok;
@@ -1486,13 +1489,13 @@ static int parallels_open(BlockDriverState *bs, QDict *options, int flags,
                              "'%s', which does not look like one: ",
                              bdrv_get_device_or_node_name(bs));
         } else if (ret < 0) {
-            if (!s->header_unclean) {
+            if (!s->ext_untrusted) {
                 error_propagate(errp, ext_err);
                 goto fail;
             }
             s->ext_end = 0;
             warn_reportf_err(ext_err, "Dropping the Format Extension of node "
-                             "'%s', which was not closed correctly: ",
+                             "'%s', which can not be trusted: ",
                              bdrv_get_device_or_node_name(bs));
         }
     }
diff --git a/block/parallels.h b/block/parallels.h
index 0a2479b8a17..b3cc4fb2e82 100644
--- a/block/parallels.h
+++ b/block/parallels.h
@@ -69,6 +69,8 @@ typedef struct BDRVParallelsState {
     ParallelsHeader *header;
     uint32_t header_size;
     bool header_unclean;
+    /* The Format Extension may be stale: the image lacks the closed mark */
+    bool ext_untrusted;
 
     unsigned long *bat_dirty_bmap;
     unsigned int  bat_dirty_block;
diff --git a/tests/qemu-iotests/tests/parallels-bitmap b/tests/qemu-iotests/tests/parallels-bitmap
index 8ae9314114b..ecf91fe57ee 100755
--- a/tests/qemu-iotests/tests/parallels-bitmap
+++ b/tests/qemu-iotests/tests/parallels-bitmap
@@ -66,6 +66,7 @@ with qemu_nbd_popen('--read-only', f'--socket={nbd_sock}',
 
 EXT_MAGIC = 0xAB234CEF23DCEA87
 BITMAP_MAGIC = 0x20385FAE252CB34A
+CLOSED_MAGIC = 0x312e3276   # in_use of an image which was closed correctly
 
 CLUSTER = 512           # one sector per track
 SECTORS = 8             # 4 KiB disk
@@ -96,8 +97,8 @@ def extension(body, magic=EXT_MAGIC, checksum=True):
 
 def parallels_header(tracks, bat_entries, nb_sectors, ext_sector, data_off=1):
     return struct.pack('<16sIIIIIQIIIQ', b'WithouFreSpacExt', 2, 16, 0,
-                       tracks, bat_entries, nb_sectors, 0, data_off, 0,
-                       ext_sector)
+                       tracks, bat_entries, nb_sectors, CLOSED_MAGIC, data_off,
+                       0, ext_sector)
 
 
 def write_sparse_image(body, tracks, nb_sectors, bat_entries, ext_sector):
-- 
2.47.1


