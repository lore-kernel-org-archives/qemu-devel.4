Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3F2606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Z7D7Jw38
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcG-0007nh-PP; Wed, 30 Dec 2026 00:52:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZS-0004vN-4l; Wed, 30 Dec 2026 00:49:58 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZO-0004SL-EZ; Wed, 30 Dec 2026 00:49:57 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AgW/gvmBDxgXpg9R5x7YmMFGMYQ0/uYaACw7oipCnT3fu2O9UDIevC9hYQUPwpEbPEcAAHnGcrPKS/Gve/6GAqTlRv7Ovqm4OWRawf4E7sbAj5PrWmfeF/DnS6W9LtFPKxrNLgUehlOOFqXWkgingfQAIL/VuxM3B3HDVkQ+c/op6+l3Nd0R1CIqpQEOcr0S1imiedMZz1hAKd6rk+gzEu+b4XhIZeKXeVroSrkCdr8J5ZKAQZmUsyWyDF9tOcrPTZzzBsa97ox8XT38WXuVPAR6hh3ATsV4o+45oXFSnyuWVPAgz3Wa1TMwjFPnxm1/e7mHJtFfJGYUGFUHeo3n3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NO39ROJGaajd/H0F63eUW8aV+KMwjaIp3+Exdg2Sd3M=;
 b=Cpvzgeh7OpuICfcXokpIMzfHK5OfVLFqqO+zf4S966I2piNomEoZXx3yKoLqwqqyDLkykBBB3fbzSLEF0DVtFHpPle6uVSpw/sdy3ZSUOfNQ8gPE8aTItUs5fpvh2jDB8zhoOKpgPiVWrbAWnocCPHqurc+vr0/8m3EbgONFKOc0nS6SyNT5mZly2WXzHSBNUW7Muyhtv3AAo8Rc+zP0SmWMQE1tLbKrjy1cQ/65aqRv6x7HTncJ19HXvyYMx68gfQLoyPdMBrft0/BlPLvfs44+Xsj24Vv+k1rwlgMRTfp0EkifmJ9PiUkSZV48CvR4RJG6s/5gSdLdifjLB8W1Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NO39ROJGaajd/H0F63eUW8aV+KMwjaIp3+Exdg2Sd3M=;
 b=Z7D7Jw38YJ6WOOk2D6LZ5hAByw/rgaJTaSlI3hduKLDIb6gw/L9BDn6lI5NHBYZgeD0RiOPy32pBuQNw5OAH7u0t4Q70zgDMKwBRvpmg9ksdZKVa6c6OYyvGkvrQO8OkXJflqGkpzqzxwNPrK3SksQQfeYdi6ZHUADjzEyFiIiPCGehsBlC+lejGixUs4uNw7O4+3ZQCf5odiOImyMlK3nBijUVKGZzPEp+E+j7yu/S194r6gc+D9Ewld57zkd4COueIrxD17955xUGwncK5SQ43JFpaMzaEZFLBIpYhL8FWPzxDRTFKGxah0bKNsDy10FACA+g5pyKyXE3ElFa0nw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB5223.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:47 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:47 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 06/27] hw/intc/aspeed_intc: Keep enable, mask and pending
 for each processor
Thread-Topic: [PATCH v1 06/27] hw/intc/aspeed_intc: Keep enable, mask and
 pending for each processor
Thread-Index: AQHdmCGUl0llmVtxBU6II9CS4lH//A==
Date: Wed, 30 Dec 2026 05:49:47 +0000
Message-ID: <20261230054939.2760302-7-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB5223:EE_
x-ms-publictraffictype: Email
client-request-id: 4b2b3b0b-318c-4608-9ff0-02a7bf1148b2
request-id: bb2932d9-a179-420a-682c-08df6638b687
x-ms-office365-filtering-correlation-id: bb2932d9-a179-420a-682c-08df6638b687
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|56012099006|6133799003|38070700021|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|10067099003;
x-microsoft-antispam-message-info: gI4j7amjrRipaWgxEfc0wYAr8ZZc5VB1qYDgzV2Whd3V4/3zG/z+y46lsWgsrgVHgPYuR6bmJKnoXHUDGgzohfL00k+us6NVRMQmdi6KQNLJ9meVzOUlHQtDWU+EVlGR1D7xtvEHnqsAyMWzNWk0sLrB4dKojqTAgR0w4PafFvIdX4OynrE3sz7L7D+On0sUGN5WYuk9VX9HBgtcEPcun4lUXR/segTDWVwS8sHntC+RkgnTd1tF3COL8l7XAG+VxEIcWZ+xY1oInd7+Dh3wpnwNByMxAYhCkqEzFUlN464qIqzxI+pJYBxUiB3zFl98AO8x2Erof+aSrCmSo9G+S9AlhPckNqLpsC92NYfSNkWTILQ1aZn+7aNnhGO1/7PcxrgyI+7s2qjvjoJkuyXXgXIZFO15Md2SvPOoMXCHzIrNZ0ZFiL2nypyf1lH+huHzFaLru0H5G7BPIV+4clPeRop0xgM+kKHrOxHbCYpeBzYaCz5bVKRPpf1GgK0I8r3CetSTfnlQoiopVwoXnorRR3tOa9g4+5zLkinFp/1oBz42yOHqdvlqCAR3tPBT6YQbNCxglahAKPZRkrnOnQN9uAz802o6V6/HhlkcYutQfUDOf1adhm/a/zdQ5z7GA2+918AqImsCAbhdnQF8Z4ZiVZOyP4f+SJQ7K9eYVrft+wcsVdpb7Jpo2OuQQIHE8WaS4KbEo1tDQvmePTHEaN/JzzgscqjxBaQMjj7yzppFYOs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(56012099006)(6133799003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?iduhtwTsLXR2wmCJy+8Y+l3OkA/9mTvrAMlmXLc6A0Zx75yTwXS43gNjDR?=
 =?iso-8859-1?Q?tU0vk9Dg/5emlEchiOTkGQYFsnt/dgK3g9FJ0IqtAHervmVF9Fxo7MpTbH?=
 =?iso-8859-1?Q?tyyq6SSY1ITbvINXKDuEv7sHj4MsP/rwve3bjST7DlwTqsL/e/G2W7ZjpA?=
 =?iso-8859-1?Q?h0tAd5QdL9eV5HVuC2YCWG6pFjamGC6IqHUa71RNZbD8DxTJN79tjRF75+?=
 =?iso-8859-1?Q?XOQc8nz+3DbsAVRnSvtC1JzsdIjx9rU/Ozrl3k+WZ9objqlAScz3cRSnmT?=
 =?iso-8859-1?Q?nfU5ZDGSdjMceoDyW+HM24ihdSYPn9lEYhBotT4rQb16/+Lw11DFvnt0RB?=
 =?iso-8859-1?Q?4Cdy7oZqEvJY2VdBLnoIytEVpAYJAIDURGiMg1ezDqKoiZ/KWQMN5swCco?=
 =?iso-8859-1?Q?ZNJdivbfETT5gTOHGFUnXUNjM6LaMqbFK96IgnWSrHR6RLpJA99+WTc3rQ?=
 =?iso-8859-1?Q?ukAz/80kn1Bgihl8X874eCjo86rFdg4xA5mthedRa17iQXZwoLRhvuRY95?=
 =?iso-8859-1?Q?73QXcxaf7TXp9fwEDgPM75w2v4foFiA4ZCEpxuBfAwD9siZhNMHJTHMwxC?=
 =?iso-8859-1?Q?l2rsb7viBxHcwPfTQxwTkVgGd8vLCIUhUxBebZ5BkIt7UR2ja/b1XC+uHG?=
 =?iso-8859-1?Q?JmoeU9v4v5txm0mm95dYF3m0EyZeXvuqj1Q7uvXJCMVqQshznkivme4MfY?=
 =?iso-8859-1?Q?17BAgOMhRF38qWTtyoRICCZM3Tw1gOQoUkcQWWLQ82s6LtJSEXEnLPPXJZ?=
 =?iso-8859-1?Q?82WMVapsrbwcIICnmJFcQXhISdPHXk5tJUDcyxkBkmEn4LBWsb3b0Mh/87?=
 =?iso-8859-1?Q?P/qKVSp9MToX/NND96J7I38Gl7kU1HUBiamcDV9HJNtJ37owU5sG4u1Bj/?=
 =?iso-8859-1?Q?lwQUaChigZSjnw4qQPNLj09w176dLfb9t/UMapqPr2kkfZG0XagiYD49r0?=
 =?iso-8859-1?Q?FUg2CXPekmaQRnTQm47EUW5uVvqq4RDlafiAw3jP4P9nz/cg8mvwCk9EQk?=
 =?iso-8859-1?Q?YIb6+Q1FPGiLE9eYrngc9aByvSNfR2KpOAc5qOTY2bRllICZpp2SaWnrDs?=
 =?iso-8859-1?Q?nJ/zBna0z6csMIZkjqA25hEZ5x9jxUQNr55sdGIaLt17ksnqtdaMLbwNc3?=
 =?iso-8859-1?Q?0q3/cZycLq/PNqWDsQONAtXKKT8TR95tPda6QORhshNgmSgYB91EJPzyYY?=
 =?iso-8859-1?Q?OEPP3Ih1EdIlfjvFwVzQOFhh7kIsdMREO80dAm9Q+Tw5XzorYaswRd/n7n?=
 =?iso-8859-1?Q?Xa6ipBPJAV3+3rXE6rh/dW+c0ifs2A8WbBb4FV4H7egoRV82cVqwkBp4k7?=
 =?iso-8859-1?Q?xfg51u/PwxxCEPjcwXMVPOaLhqL6S8ZyQpN+07cN84A+LI84040m9r4fHt?=
 =?iso-8859-1?Q?YYORZXOiOFn/AH4gKlp+lW4A0wnZUJ/eA48Csyxmnbd/x+CI7ZpTTujMMo?=
 =?iso-8859-1?Q?B4NBk3SyGiuTx3G3KQH2SKEhd36IWqXWhIupWc89XlXrXHwmJd7g9OsyKf?=
 =?iso-8859-1?Q?yPxw7tCLu7jGzdZrzl42KJNy13vJsMzPKzgHgISzUnb9MTWhf79QJU/M4Y?=
 =?iso-8859-1?Q?HYB4vkm2Zmuv5CIejnMDySj2pk/0pzFDDlGVgP+fF99IIjM3UXznGBwKpl?=
 =?iso-8859-1?Q?GWkXCIXg+IqzA/wYU3r2r+8PELsxO+UOYgKRDRY6jhhwlD6lYzHH2PVhdA?=
 =?iso-8859-1?Q?48iFxKBw8yvCGHTG8Uc6CBShOno3qKbIwvXyXd/xiK0iXaDoo1BISoJALJ?=
 =?iso-8859-1?Q?UC3RGMvShNGZZAMxppxr8qFVi3dzSFRpzYgh4PXMFItyk6OwEe9G9DV90W?=
 =?iso-8859-1?Q?rK1pBvnVsw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb2932d9-a179-420a-682c-08df6638b687
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:47.5959 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 41EPXBrLFoWziZ0fb+DkSslsr6k/xJ94e7yIhnv6S7AzdwP2BrP5lEAydN+rcoL6A/KABGH6YGoH+8Cw3+4C2ro88ZrpTuKF62WwSHmfo/U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB5223
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the datasheet, each processor has its own enable and status registers:=
=0A=
=0A=
  INTC:=0A=
    PSP    0x1B00, 0x1B04=0A=
    SSP    0x2B00, 0x2B04=0A=
    TSP    0x3B00, 0x3B04=0A=
=0A=
  INTCIO:=0A=
    PSP    0x100 to 0x154=0A=
    SSP    0x180 to 0x1D4=0A=
    TSP    0x200 to 0x254=0A=
=0A=
In QEMU, each model supports only one processor, so it has only one enable,=
=0A=
mask and pending for each group:=0A=
=0A=
  enable[inpin_group_idx]=0A=
  mask[inpin_group_idx]=0A=
  pending[inpin_group_idx]=0A=
=0A=
When the PSP, SSP and TSP share one model, this is not enough. For example,=
=0A=
if the SSP disables an interrupt, the PSP cannot get it either.=0A=
=0A=
Give each processor its own enable, mask and pending:=0A=
=0A=
  enable[route][inpin_group_idx]=0A=
  mask[route][inpin_group_idx]=0A=
  pending[route][inpin_group_idx]=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |  6 ++--=0A=
 hw/intc/aspeed_intc.c         | 63 ++++++++++++++++++++---------------=0A=
 2 files changed, 39 insertions(+), 30 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index ee8761aea9..09382ef92f 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -59,9 +59,9 @@ struct AspeedINTCState {=0A=
     qemu_irq outpin_groups[ASPEED_INTC_ROUTE_NUM]=0A=
                           [ASPEED_INTC_MAX_OUTPIN_GROUPS];=0A=
 =0A=
-    uint32_t enable[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
-    uint32_t mask[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
-    uint32_t pending[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
+    uint32_t enable[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_INPIN_GROUPS];=
=0A=
+    uint32_t mask[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
+    uint32_t pending[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_INPIN_GROUPS];=
=0A=
 };=0A=
 =0A=
 struct AspeedINTCClass {=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index a9c32e2583..3ac67f2ad8 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -116,10 +116,14 @@ static const AspeedINTCIRQ *aspeed_intc_get_irq(Aspee=
dINTCClass *aic,=0A=
 }=0A=
 =0A=
 static void aspeed_intc_drop_stale_pending(AspeedINTCState *s,=0A=
-                                           int inpin_group_idx)=0A=
+                                           const AspeedINTCIRQ *intc_irq)=
=0A=
 {=0A=
-    s->pending[inpin_group_idx] &=3D s->inpin_groups[inpin_group_idx].leve=
ls &=0A=
-                                   s->enable[inpin_group_idx];=0A=
+    int inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
+    int route =3D intc_irq->route;=0A=
+    uint32_t levels =3D s->inpin_groups[inpin_group_idx].levels;=0A=
+=0A=
+    s->pending[route][inpin_group_idx] &=3D levels &=0A=
+                                          s->enable[route][inpin_group_idx=
];=0A=
 }=0A=
 =0A=
 /*=0A=
@@ -159,7 +163,8 @@ static void aspeed_intc_set_irq_handler(AspeedINTCState=
 *s,=0A=
     inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
     route =3D intc_irq->route;=0A=
 =0A=
-    if ((s->mask[inpin_group_idx] & select) || (s->regs[status_reg] & sele=
ct)) {=0A=
+    if ((s->mask[route][inpin_group_idx] & select) ||=0A=
+        (s->regs[status_reg] & select)) {=0A=
         /*=0A=
          * a. mask is not 0 means in ISR mode=0A=
          * sources interrupt routine are executing.=0A=
@@ -168,9 +173,9 @@ static void aspeed_intc_set_irq_handler(AspeedINTCState=
 *s,=0A=
          *=0A=
          * save source interrupt to pending variable.=0A=
          */=0A=
-        s->pending[inpin_group_idx] |=3D select;=0A=
+        s->pending[route][inpin_group_idx] |=3D select;=0A=
         trace_aspeed_intc_pending_irq(name, inpin_group_idx,=0A=
-                                      s->pending[inpin_group_idx]);=0A=
+                                      s->pending[route][inpin_group_idx]);=
=0A=
     } else {=0A=
         /*=0A=
          * notify firmware which source interrupt are coming=0A=
@@ -202,7 +207,7 @@ static void aspeed_intc_set_irq_handler_multi_outpins(A=
speedINTCState *s,=0A=
 =0A=
     for (i =3D 0; i < num_outpin_groups; i++) {=0A=
         if (select & BIT(i)) {=0A=
-            if (s->mask[inpin_group_idx] & BIT(i) ||=0A=
+            if (s->mask[route][inpin_group_idx] & BIT(i) ||=0A=
                 s->regs[status_reg] & BIT(i)) {=0A=
                 /*=0A=
                  * a. mask bit is not 0 means in ISR mode sources interrup=
t=0A=
@@ -212,9 +217,9 @@ static void aspeed_intc_set_irq_handler_multi_outpins(A=
speedINTCState *s,=0A=
                  *=0A=
                  * save source interrupt to pending bit.=0A=
                  */=0A=
-                 s->pending[inpin_group_idx] |=3D BIT(i);=0A=
+                 s->pending[route][inpin_group_idx] |=3D BIT(i);=0A=
                  trace_aspeed_intc_pending_irq(name, inpin_group_idx,=0A=
-                                               s->pending[inpin_group_idx]=
);=0A=
+                     s->pending[route][inpin_group_idx]);=0A=
             } else {=0A=
                 /*=0A=
                  * notify firmware which source interrupt are coming=0A=
@@ -245,8 +250,10 @@ static void aspeed_intc_set_irq(void *opaque, int irq,=
 int level)=0A=
     int line_idx =3D irq % aic->num_lines;=0A=
     const AspeedINTCIRQ *intc_irq;=0A=
     uint32_t select;=0A=
+    int route;=0A=
 =0A=
     intc_irq =3D &aic->irq_table[inpin_group_idx];=0A=
+    route =3D intc_irq->route;=0A=
     trace_aspeed_intc_set_irq(name, inpin_group_idx, level);=0A=
 =0A=
     if (level) {=0A=
@@ -255,9 +262,9 @@ static void aspeed_intc_set_irq(void *opaque, int irq, =
int level)=0A=
         inpin_group->levels &=3D ~BIT(line_idx);=0A=
     }=0A=
 =0A=
-    aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
+    aspeed_intc_drop_stale_pending(s, intc_irq);=0A=
 =0A=
-    select =3D inpin_group->levels & s->enable[inpin_group_idx];=0A=
+    select =3D inpin_group->levels & s->enable[route][inpin_group_idx];=0A=
     if (!select) {=0A=
         return;=0A=
     }=0A=
@@ -280,9 +287,11 @@ static void aspeed_intc_enable_handler(AspeedINTCState=
 *s, hwaddr offset,=0A=
     uint32_t old_enable;=0A=
     uint32_t change;=0A=
     int inpin_group_idx;=0A=
+    int route;=0A=
 =0A=
     intc_irq =3D aspeed_intc_get_irq(aic, reg);=0A=
     inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
+    route =3D intc_irq->route;=0A=
 =0A=
     assert(inpin_group_idx < aic->num_inpin_groups);=0A=
 =0A=
@@ -293,17 +302,17 @@ static void aspeed_intc_enable_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
      */=0A=
 =0A=
     /* disable all source interrupt */=0A=
-    if (!data && !s->enable[inpin_group_idx]) {=0A=
+    if (!data && !s->enable[route][inpin_group_idx]) {=0A=
         s->regs[reg] =3D data;=0A=
         return;=0A=
     }=0A=
 =0A=
-    old_enable =3D s->enable[inpin_group_idx];=0A=
-    s->enable[inpin_group_idx] |=3D data;=0A=
+    old_enable =3D s->enable[route][inpin_group_idx];=0A=
+    s->enable[route][inpin_group_idx] |=3D data;=0A=
 =0A=
     /* enable new source interrupt */=0A=
-    if (old_enable !=3D s->enable[inpin_group_idx]) {=0A=
-        trace_aspeed_intc_enable(name, s->enable[inpin_group_idx]);=0A=
+    if (old_enable !=3D s->enable[route][inpin_group_idx]) {=0A=
+        trace_aspeed_intc_enable(name, s->enable[route][inpin_group_idx]);=
=0A=
         s->regs[reg] =3D data;=0A=
         return;=0A=
     }=0A=
@@ -311,11 +320,11 @@ static void aspeed_intc_enable_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
     /* mask and unmask source interrupt */=0A=
     change =3D s->regs[reg] ^ data;=0A=
     if (change & data) {=0A=
-        s->mask[inpin_group_idx] &=3D ~change;=0A=
-        trace_aspeed_intc_unmask(name, change, s->mask[inpin_group_idx]);=
=0A=
+        s->mask[route][inpin_group_idx] &=3D ~change;=0A=
+        trace_aspeed_intc_unmask(name, change, s->mask[route][inpin_group_=
idx]);=0A=
     } else {=0A=
-        s->mask[inpin_group_idx] |=3D change;=0A=
-        trace_aspeed_intc_mask(name, change, s->mask[inpin_group_idx]);=0A=
+        s->mask[route][inpin_group_idx] |=3D change;=0A=
+        trace_aspeed_intc_mask(name, change, s->mask[route][inpin_group_id=
x]);=0A=
     }=0A=
 =0A=
     s->regs[reg] =3D data;=0A=
@@ -360,15 +369,15 @@ static void aspeed_intc_status_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
     /* All source ISR execution are done */=0A=
     if (!s->regs[reg]) {=0A=
         trace_aspeed_intc_all_isr_done(name, inpin_group_idx);=0A=
-        aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
-        if (s->pending[inpin_group_idx]) {=0A=
+        aspeed_intc_drop_stale_pending(s, intc_irq);=0A=
+        if (s->pending[route][inpin_group_idx]) {=0A=
             /*=0A=
              * handle pending source interrupt=0A=
              * notify firmware which source interrupt are pending=0A=
              * by setting status register=0A=
              */=0A=
-            s->regs[reg] =3D s->pending[inpin_group_idx];=0A=
-            s->pending[inpin_group_idx] =3D 0;=0A=
+            s->regs[reg] =3D s->pending[route][inpin_group_idx];=0A=
+            s->pending[route][inpin_group_idx] =3D 0;=0A=
             trace_aspeed_intc_trigger_irq(name, inpin_group_idx,=0A=
                                           outpin_group_idx, s->regs[reg]);=
=0A=
             aspeed_intc_update(s, route, inpin_group_idx, outpin_group_idx=
, 1);=0A=
@@ -423,15 +432,15 @@ static void aspeed_intc_status_handler_multi_outpins(=
AspeedINTCState *s,=0A=
         /* All source ISR executions are done from a specific bit */=0A=
         if (data & BIT(i)) {=0A=
             trace_aspeed_intc_all_isr_done_bit(name, inpin_group_idx, i);=
=0A=
-            aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
-            if (s->pending[inpin_group_idx] & BIT(i)) {=0A=
+            aspeed_intc_drop_stale_pending(s, intc_irq);=0A=
+            if (s->pending[route][inpin_group_idx] & BIT(i)) {=0A=
                 /*=0A=
                  * Handle pending source interrupt.=0A=
                  * Notify firmware which source interrupt is pending=0A=
                  * by setting the status bit.=0A=
                  */=0A=
                 s->regs[reg] |=3D BIT(i);=0A=
-                s->pending[inpin_group_idx] &=3D ~BIT(i);=0A=
+                s->pending[route][inpin_group_idx] &=3D ~BIT(i);=0A=
                 trace_aspeed_intc_trigger_irq(name, inpin_group_idx,=0A=
                                               outpin_group_idx + i,=0A=
                                               s->regs[reg]);=0A=
-- =0A=
2.43.0=0A=

