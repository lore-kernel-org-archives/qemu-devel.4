Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2AC606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=Mv6EQ141
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBW-00024b-Az; Wed, 23 Dec 2026 15:43:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBN-000204-0W; Wed, 23 Dec 2026 15:43:34 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBK-0002dr-J8; Wed, 23 Dec 2026 15:43:32 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GEgC8ZnAwbZBnaGkYMo7HfjveMbqT9eca5Ywj50M0fRXFYFJfzoRUH8Ws+lIpVH/RAeZRRrz/utfE65R01XbyfbWE/8KJO2uMleB2zqF9dVRLxqfjaU+FPqf6Suez4ZeVnPZ8owSteYxXilK5p4ksgbMDDVtvgjvIFLYCG+UoBLeDxWeCWg/9ZjeLVuyTp0bw3UPe8yTFlV3DHx956hMUq67CqTU8ZJMe5MUu50lLPx9bTp8Ajtyb1n75IXuj7ZzhsO+S9c+dnRThvsSZNi3M6IHI5FM+8+5S+74V8ilwhoc9SKkfUrtHkdOLhMh7n0MiU3NHuvl0x1xLde61jxwGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CmdITuz0YnqtsiwR7inl44ye+4M6M/hBVCJvZNbtSfE=;
 b=vjUI1ba7OxHdl47iyI96mIByNPmwlv0nYXtKBEzYOHMgDVEtQ0vKOaaEirX6bQase0PVhqx0jBtAhAzvKTXKTY2f47Qs5W1GVV0pnoLgn6cokpKIfC5Rk57dCWTB+8Vs2/QbW0yzaX8gjflEHSSFrqkcuHXvjKo13l9lh/gvGgvx7VTYnWGhYB3UP7EidEn+vJbgTz5JkvbbgQD55S9nNyP8kG2qlczAdkGQpO6hlSUHFEQ9T33DSHhiEXqjn43fZWVT30lirV8NjRR5luC9fvhSUWuBVEIzPAHt8Eb+aGGxXwZNM2MdMf3TNEU2gop7IpUGWFwhrRSiRDKum7pZsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CmdITuz0YnqtsiwR7inl44ye+4M6M/hBVCJvZNbtSfE=;
 b=Mv6EQ141JTL1zy6RkPkcEfVFrt4JU+mfnH54tZblqsb/rMOOIaUxruMN040zyqVzvIQaqzRFMq2xXIDmVEupvpGWrqG4nhDqGCC0blcGulBHAookOqomqE03oj2XxjoDdFYb/7qcZ1d52chiVWGg88/aph2XgOuw73roBUBRBsIjKeevPOgOvbr/Ua8ddIWqU9Tcxm10vg+OjYq8VpsZLbv93Z4JMlh/gBS4DFk7Cah9Vo3HilskqJTsw4747A5u5Y/7IF2R1lWJU6loz3gYvr/dh07uvxCwE+CBsaLkTDfQMrllqnz442uqpH+DB0ed16AefFGsOevV3EV/Hn4sGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by AS1PR08MB7610.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:26 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:26 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 07/10] parallels: refuse image open if declared BAT size is
 beyond EOF
Date: Wed, 23 Dec 2026 22:43:00 +0200
Message-ID: <20261223204303.35939-8-andrey.drobyshev@virtuozzo.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|AS1PR08MB7610:EE_
X-MS-PublicTrafficType: Email
client-request-id: 25c235e0-eba8-4202-ae38-1609e8beef9c
request-id: 747e9c5d-eb82-4bd2-3330-08df6135641c
X-MS-Office365-Filtering-Correlation-Id: 747e9c5d-eb82-4bd2-3330-08df6135641c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|38350700014|261022105027099003|261022115727099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info: JrJx3lcFafn5vEGkFBth2984XRrcztLxmrKP4mey0V2yEAkQVhpoZG6zpmywmbX+hbSfam98YanOJtrTt/6FIKqu+9+2kz6Ep87gEzmpGnuOzW/rqPIHQrIKathcUvxUCF6nxv4XE96GFyHBGBOMhWksKD079yf4s1GJ5DB+QckpQBaey7u6zTMUkwRcKflyUoGTdOb1hRi8bAzmwMlpkiOC6qS9pnewk2mm16KGMOnWcPRhy7bGpBcyN0pyNQZXyYPNW9jdMuhMwshKctE7lmpCfufjsE389tOA0AFyuA0thPjFIorcVf/t8EeNiFcYaMJO+pigu5nY8h4QSdlAOqJ6/zfpioyUdRd/38iboZNOqExYnNwuvoHv9GTGcViM+DepmHLrFR4oWDqdTy7NOO1O4nHWT5et0uywIbzIZdrV312Ua/8mNeqDipx7qYpmsnKS3fhMihflZ+pX8SwwMRXsZe/+/IKffDG5cq1HdkqlShP2W9i+jQWyxKEmQHftbjFXxaEXt50Z5VpUhkRd7HgRMYiLnqfxD4ya4WJL1WGFeAcIrMPhvhX5FIIvNMdjlE7NvM4nLDR4raYtrc+lLGMO0VU3olv6xbMzOr3rVk6pG149zCStIu+8EorttTGwMsTRaXSEJT30ORizjn8WtdOHkZ4f2SRdq3gxZwpPghunhHdfk9NGXfuNj+DWgdVvnaTqRlqIrwBDndQvfXC20g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(38350700014)(261022105027099003)(261022115727099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?atHtmu/F9CH2fqKhI92KTn7BA4jADPEtb57Vs4YOasXH0t6MHegWIJjTrlD6?=
 =?us-ascii?Q?BkAKQPnsmi7EOm0rH+Yud/CA2UuNgP/qccnAVlXgwLm4GDu3JWKhlJCHeLak?=
 =?us-ascii?Q?n46wcNcFOAWUrlmWaR6yvZNfy82mzbwC5SUixO99vm81wvZHbNJgW22mKL/3?=
 =?us-ascii?Q?LI61WA9O6XkvpdD14SMZGDL6wC9NB5E5biYJ2AUIQC4vPOX7gw9jjVyPOym1?=
 =?us-ascii?Q?VQE9w+6GPVSS9NWxPktZmDAiQ7B14vblkggvMVcO5cTQfr77FXvuDE4wc35d?=
 =?us-ascii?Q?Mf2jiasKqMjIbvLHgNIY4kuG6axMBsFc/3fGaJAeaoQ2t31fuUnN8rz/5q5F?=
 =?us-ascii?Q?cwlmLi0yHJUmz/eltzAgvySLSR5kEjrBb5m6rf3V0KXOeUNe5i8LoYenuImc?=
 =?us-ascii?Q?su6D4gaNYZReYB8pndaiiSaqA3f8lfbfM0yKtYbELJOSrR/dGTpUxu7aod/t?=
 =?us-ascii?Q?HxCXvOtPZuZl4S/rqZk3VcKVcOXHM5iubEb7XPgRucTI+H8N5YW5Am58cUq5?=
 =?us-ascii?Q?RfmEovPLL8kLiovfborjaMKq2L2IqLFh4ej4PkC6/1Tpd0/bN+zXDs8cc1Xf?=
 =?us-ascii?Q?EYCOXsXR6AtXO/OllsN+VRY1q/vgZUDuGQ0STh8yfZAV1SyjnhIZv4ODy7yK?=
 =?us-ascii?Q?pkgxbnpro70A0bKblpT9ygDfOaA8omm8CnFEOBTWdSuDpfbMrXwAYGeKX7UD?=
 =?us-ascii?Q?EZnHOsO5HH01YzDPsWkhAdxkjAovo6Mpd3OwwV56LADcVt68o00IgT9MYtU/?=
 =?us-ascii?Q?89Vhu30cuDbwLPbJHdKZVqBp4bJNbNCtI2Jzfmva+Ulc2+h9214IPvFhSdUn?=
 =?us-ascii?Q?eui5+APulyPkB5W4COvDMqEZgqfJslozl7CzxJmOs1zbSZUSw7F8wjoEGZCA?=
 =?us-ascii?Q?KeLoRzA8FgkympsuCnLRSd8W9BJzhPQhp8f+NYDJptproYO8DgOsmQU/y3hc?=
 =?us-ascii?Q?vlpHcmRoMPdj29B+jpkvNr449/asSYIGK2lhbFdJCOR0WFdDx18fMOPNLOYz?=
 =?us-ascii?Q?z0m8kUj9xBs4/VlU5qUEoxA6wi3wMCXwl9CRNGnvUGEuQ+GDifYrCYaBUMWM?=
 =?us-ascii?Q?bAsfH6dgPNtjfgO6Rdp8WRRCBlf6TiWf8kvmFtwLBPy+qe70I/XpcDFNJxpU?=
 =?us-ascii?Q?Xj0Fbo3guCjz8PSqGmGAW5MmexPWXx326XaoFF8hYhOfUTPYvLIEQXhnJSN0?=
 =?us-ascii?Q?Rr24qrJs+B7JSnkvJ/cTAPrstrlfGoFxsBMc345+GgeOmuKLcbEEx28dAP/J?=
 =?us-ascii?Q?f+ZfriRnGa2zKnTaAk1cpmx8wXy7aJ19Cw9SQZh/+zdRWZ8sVFjxyf2JUHAe?=
 =?us-ascii?Q?O4YP6t8bth/eDjBlLDfyBIM7F+avltHyoAzr3TjyNwsDf9/pbsmUVVwD6ywM?=
 =?us-ascii?Q?Dawx5dmrvuZspYlZ2uFRj4fXhP3wypBNtf7gq3Dzjww3IDiSfwzDrxC4oDC3?=
 =?us-ascii?Q?BaPZ/wR0B/x5qTyV4t16XqW025M1RBMgnV6u+WZpsGZiW+MSnuhtKZrqbC1r?=
 =?us-ascii?Q?0Rzx8QffTG4QJ3coFU5eFavxfvyYv08MO8tvhJ92lDXrOXOVya/hYQPJr/27?=
 =?us-ascii?Q?qsN33ij4rzHNSBnP4L+Nk+STZqQij80LDWMuel1qjLCEmnlmK5bRhf86a5Yh?=
 =?us-ascii?Q?wmd9ZYi1NxoOHBySJwSmKxGfA4Ug9v/FxN/kiikHkkPh6zY2ttmHOnpoIQAo?=
 =?us-ascii?Q?sTsXjB4mqyfldQUsvdBIug4oxvtz71BePcA+UDBuzVq6D/3gTY+hadUAtMPd?=
 =?us-ascii?Q?v08SWYno8DnycKrSH+oiTxrl4oJ9U8M=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 747e9c5d-eb82-4bd2-3330-08df6135641c
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:25.2587 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gM/3eInvjgkbnYAHu4U1B8ez0nTy7f4jMmEYpkZ9jSUROhGBvEiccjrbDvXbzxtkrahSN3NGaSgvj4Va/sjS3eB6mPlqx+zB8aSG0Uhc76I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7610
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

Upon image open, we read the BAT size from the header. That size is then
used to calculate the size of memory allocated to hold the BAT. If the
size stored there is far too big (e.g. image was maliciously
pre-crafted), this results into 2 problems:

  * memory allocation: a tiny file can result into allocating up to
    ~2 GiB of RAM;
  * wrong BAT entries: when reading the BAT with bdrv_pread() beyond
    actual file size, we get zeroes returned. These are then treated as
    valid zeroed BAT entries, which is entirely wrong.

Instead, let's detect when the BAT size recorded in header is too big
to fit in the file, and fail the open early on.

Signed-off-by: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
---
 block/parallels.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/block/parallels.c b/block/parallels.c
index 50936807e98..ff8b0b6280c 100644
--- a/block/parallels.c
+++ b/block/parallels.c
@@ -1430,6 +1430,10 @@ static int parallels_open(BlockDriverState *bs, QDict *options, int flags,
     }
 
     size = bat_entry_off(s->bat_size);
+    if (DIV_ROUND_UP(size, BDRV_SECTOR_SIZE) > file_nb_sectors) {
+        error_setg(errp, "Invalid image: Catalog is outside the image file");
+        return -EINVAL;
+    }
     s->header_size = ROUND_UP(size, bdrv_opt_mem_align(bs->file->bs));
     s->header = qemu_try_blockalign(bs->file->bs, s->header_size);
     if (s->header == NULL) {
-- 
2.47.1


