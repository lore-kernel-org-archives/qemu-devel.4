Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5333E606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=CSifZPS3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximZa-00050O-4g; Wed, 30 Dec 2026 00:50:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZS-0004vS-Kd; Wed, 30 Dec 2026 00:49:58 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZQ-0004rz-Qh; Wed, 30 Dec 2026 00:49:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yhLvngCJ7IWstzCtRT0VK1D1yW4tPxyO+lu8+HQQzJbBhOH0cJrlngIZvDKpY1pNK5Mw1fujGDHbLEXbxh/+UvkQn45rEEWEEmrABqa3n56ue0SR7yX7pA2j4qdiYt996XI1xzXGWTY+BZjdLaTTgutGN5jO3h7JAsiW6NEiMWd4qPnfgQO0vUAIHZ3AFB4GnrHs4vxxrpFmnYs9vZm0yoQ5u3KGpTzQOR/g0Fef8ZT+3pUeNfyIqQYBjmOnUpRAZYg0lzwifhjv0EIqYz/+uhc8ERpPV0qiCi5WtWYTYF0LyqmTWWtIMvdOtw29PaVPteuFQHsJZrBBWWv2QlZBNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iNeDnjSSHQTDhOZ8ZQw7Iy3jU/uwtEk/PCaJP3kI1Sg=;
 b=XzigErLAYp6QvWuQw+h5fiWK4GBbbZE0qDn27KPjdBGRQietNc7hVYRyIxt7QeAlEZNc4kRVAx08Fj8kWvmRBjDhu2UpTQpygC41ivhOpTNnKCt2BooOsPVXhnjLAHE3zveIlrvDX1k26DrkZNyL4zMXyj2aOIIjx5OVnamESv0Sq45tszyTTlUbdl/gSizro+AtCEjMeVSeZSEHw1qjThfyJmrEmZ6aHl8DYDuCxbNZKDkU22Nu1vFubZYTEaccO1FX4+LKLQ0tCG4BZ2eP1w1IAlc3MxvLd08vOTzPfARJzKEVDIgtCGOMBGj2QjLr28mcpWucSjBw5AdSI1F5iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iNeDnjSSHQTDhOZ8ZQw7Iy3jU/uwtEk/PCaJP3kI1Sg=;
 b=CSifZPS3vn1zAmQNu+KBkR+dxgtwXib+PtPXSD6shJUQ5vtaG07MYlXLthXBOpsx9BORg1XjT48EB/LxLGKrYKM40nmQUbh65oZaWPD8Mo1gGFMTjMKInbsSXJYZqR5Dr1PIIj5Cc4rWiHYhh8wMYbl12e2oNIB0ah7QesaSqy5YSnEsXawKUqUP9uFH18Yoe0N6XfBg2w7cwu1yo05b5K6locM1whtaA3QFbSSrIqm2FXnroNhiEDeHgy5pxA4nfT46GgDgBRtNDGoPEXo9pe5JRFvh8QCiUkPJ2F+gcoHshg8cPxe7q/+cus63Na5U9oZH1fnA5GuBzrpeL4lzNg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUXPR06MB7968.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:49 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:48 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 07/27] hw/intc/aspeed_intc: Add SSP and TSP registers to
 the AST2700 INTC
Thread-Topic: [PATCH v1 07/27] hw/intc/aspeed_intc: Add SSP and TSP registers
 to the AST2700 INTC
Thread-Index: AQHdmCGUHms6n+jdyk66Mm2WozSknQ==
Date: Wed, 30 Dec 2026 05:49:48 +0000
Message-ID: <20261230054939.2760302-8-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUXPR06MB7968:EE_
x-ms-publictraffictype: Email
client-request-id: ff6e7b50-787a-4cec-b7b2-795dab74c929
request-id: 524ed8c0-0d12-456b-db1e-08df6638b737
x-ms-office365-filtering-correlation-id: 524ed8c0-0d12-456b-db1e-08df6638b737
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|56012099006|3023799007|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261009221227099003|261102123227099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: G7aIWQJs3eZx6qr7oOR8QRYDB6HbzhOlMmqn3i9wizF0Dwx1MJbNta6R7C3GVe9OZGp5GFi1R7jUBsLtvqyqo8stz1kY+4YUbgIf97byltP32dxGMdYJSj5DOJUuNszEZqvST0vIzyuN1DHRr7bmxHrDA50587hgb+Cr8uWBpZ7RWiugi4RaiKYTjySD2KVEfu5hFFkBpGIpnz4Z2fNR8/cCbwR3L/tMl04lUbGbSF6dPT10A3qzOjTcPG0dpuKCGNqLbNCWvoE6lZezj9CzRZiECFQVdSesM8Hxx/LcgSrjTMuIaH8BwPwsJgU5lWYTXKSaFujJgSeZBtjEGHp7Qxh5BZFR9FonDHkHNlnf/DoHuU0X9Db3yl8XbTZigSYditrpV5j5JE5VdghEsalOOMTms7nC46pbwR1PfRnByA3BzUknWqej/ZOU3C8/HXq+V5KxxHHUygbYZXebWaBfxkDPt4I5Zq9QVaFppVs3FRPkZggig4Q3YsohlS/0cXO46tHw9NAQHjcQvGmSsCZ+flamwzad+DmtAtYWln+ECiMWa8qzvIGaQhFiEuq+t0/3ZUB8ZsAqU4/zdG8LHNxkCxjfIZp1YosyH77kGmhCvhyZigEnH6l43fmtkPmgS4mcznEqci9HKz6Wb3dojU2VmcRODxWejhZvq8euoA+HmWHZVv+RNu/2cl0W5NlGpoTxg42JZzKk5Oo054Dre2eKLA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(56012099006)(3023799007)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?x1wauEPukUFI5GE5o17htuWpnayBmB25TRokvWRGT/jprGs8i0AYsIcihL?=
 =?iso-8859-1?Q?+Tv/0BaxYl5a1CfAGAWA9LoN5U9ADh0X03tgL8SLU6an7coWEn2lf8wXu7?=
 =?iso-8859-1?Q?dzf1k+MCnkAJxszkhQe9OhEd03Z21JILkM8h4+iYzVOWs9/rMUk8PgBsaQ?=
 =?iso-8859-1?Q?JLBlwlFdz0uQviyIst9RC7l2UJYzsVXytL1fzNfuOsG++57PIVH4g+e6s9?=
 =?iso-8859-1?Q?kFbgTEy8KJ24PDivFGX+wcYAEzIBlsMIKZx4JA1j/aCVUcKFi2SO+YaPWR?=
 =?iso-8859-1?Q?98+kyYKmJeW3SMXACPG1WjuMl0ASugbPqJSvrgJXZ6TAhcfqvqOvBGOP9C?=
 =?iso-8859-1?Q?U/EKPBB9/MHtzxtxnCUGk+NG38EoumWkYbHfmBrUYhM4E/ziP3XBO4eidf?=
 =?iso-8859-1?Q?1ic1uNwAqr4qOz3+PGTQtTAk28X0ZlrQzZbaoACiCSCUvbLLGB9KPDnklu?=
 =?iso-8859-1?Q?q8yr9hYLO10zitd9gPMqwlQ/AYbn1c0EJaZ/cBqk3n3hSH748qS/4JLZ86?=
 =?iso-8859-1?Q?0WiQ8qNVdTUfrhG7dV/DDIBS4ZA5Oav4GN5a+7PPTMoH0UKqsFdnf9mu9n?=
 =?iso-8859-1?Q?nwhyVmtKiZrwqUSDLpICgZpsP2A+X2mD56eVa4UrqlitLmudmSIaig3KO5?=
 =?iso-8859-1?Q?IquUG8iQMVZSPZDiXPpIx6LZ5hyMCqpoCSDNaAKW5crVVnZiP/NUUM9WTF?=
 =?iso-8859-1?Q?lbUEygJ90icXT+5w0IH1uooMzx6TEEWaogChWDwQAA6A54PuF3WdL67BdF?=
 =?iso-8859-1?Q?3F+NXYmYwdGNV90/wgsLOETrksJkFMzIIyFRDEsXZ5BO0R8AxnVBFxpeov?=
 =?iso-8859-1?Q?DJ7hV3fZVXescQyfwBZl9uWXiPIseyQF2FGlSDJplxatDzXz4NPIAOTtXW?=
 =?iso-8859-1?Q?37YT6ULg3aWLqTNkeXEWlEF1ewSR230Skw3UvvB/La19qMtUhuyCvX4jTh?=
 =?iso-8859-1?Q?Q6gkbIrk7Z78y+FiAe1beDSl45N+LrT4GgrPn/fwLi73I2w7QJTyJ8CiKy?=
 =?iso-8859-1?Q?XevnGOEM8YAB73JI7hhy1LPIiEDI8ETv1538fo9zvvfYTrEua4jcnfP2zC?=
 =?iso-8859-1?Q?nodMODiDtN9b+E01xV0Hc9TjWEowjqfGYSqM+j111ms4P+av99CWEYZA/W?=
 =?iso-8859-1?Q?RCCXv3E2YuQiAwBYEwnBs4L9bxjclvXtQ5luBNCf8HKrHZoaahTwfDL6Y7?=
 =?iso-8859-1?Q?56pegLS6Bv+gSUXnOYg6xVOhmvTHTcd1k86A51YxHwU0bfmeQZ11ZVNy+R?=
 =?iso-8859-1?Q?VZWrPLqy1DfZkWhadDG54APf5swKH6E9TyPMhSJJO36q2fzPjmTgXmYeyp?=
 =?iso-8859-1?Q?I8bQ+yyEs4lbtPceiuh4sqyLzvPz/vRebgfqBwnS48sNIvUKKK1W7T0jXT?=
 =?iso-8859-1?Q?2QPmPrY7DnS3C/h05aLVJISfowkOA406jT9NR/Ur8Vbq/V0D7oHmNO9mMI?=
 =?iso-8859-1?Q?lmtCMZyEGcJ6zv/hzqXh70RBX6O3UBA5GLG+3fAE/SfCF33obfz/jNujV0?=
 =?iso-8859-1?Q?kw7BvyXbz5uc4GSzLNkYg/qcEEeKFZFnWHCGTrqTvpM3d2VuN6wIkib4wk?=
 =?iso-8859-1?Q?FLhZWu1mSQGdlUnKaY4eNafen4GOdqzDyLKElygJrMUNE07PP0JiudDo0P?=
 =?iso-8859-1?Q?X3bhIZREPsvFOQY4xp/hwUwxmJWahWVs6qCRXZLnlLgAUzqgAIc58qgZON?=
 =?iso-8859-1?Q?OdZJIpdn77T7DdXRQ1l24fbjPYL/IQAkBn8LA9AWtus8rJi23g7W2Mq0rJ?=
 =?iso-8859-1?Q?WPWWg4851jA36jA7bA5/JQfzpxYd2bzxIy0AlpzTkSTeM/BDe4DBfGZf0N?=
 =?iso-8859-1?Q?KxgBTCra4w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 524ed8c0-0d12-456b-db1e-08df6638b737
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:48.7359 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zwIvHPtLG4wvKNdtQChLkzV9I6ujBcI6izL9jw5Yqv5F7iSn2wQ+HZBOw3NoLnuuiGA2aMuO5FzgiwxKCrcFJMM/b6eWKvA+ygsW83h7muA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB7968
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To support one INTC and one INTCIO, the INTC must have the registers of all=
=0A=
three processors. Add the SSP and TSP registers to the AST2700 INTC.=0A=
=0A=
With one INTC, a new processor does not need a new model. We only add its=
=0A=
registers and output pins.=0A=
=0A=
Also fix the software interrupt status registers. In hardware, writing 1=0A=
clears the bit. In QEMU, writing 1 set the bit.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/intc/aspeed_intc.c | 36 ++++++++++++++++++++++--------------=0A=
 1 file changed, 22 insertions(+), 14 deletions(-)=0A=
=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index 3ac67f2ad8..eeb9f1cde1 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -17,8 +17,15 @@=0A=
 /*=0A=
  * INTC Registers=0A=
  */=0A=
+REG32(PSP_SWINT_STATUS,         0x014)=0A=
+REG32(SSP_SWINT_STATUS,         0x024)=0A=
+REG32(TSP_SWINT_STATUS,         0x034)=0A=
 REG32(GICINT192_201_EN,         0x1B00)=0A=
 REG32(GICINT192_201_STATUS,     0x1B04)=0A=
+REG32(SSPINT160_169_EN,         0x2B00)=0A=
+REG32(SSPINT160_169_STATUS,     0x2B04)=0A=
+REG32(TSPINT160_169_EN,         0x3B00)=0A=
+REG32(TSPINT160_169_STATUS,     0x3B04)=0A=
 =0A=
 /*=0A=
  * INTCIO Registers=0A=
@@ -36,12 +43,6 @@ REG32(GICINT196_STATUS,     0x144)=0A=
 REG32(GICINT197_EN,         0x150)=0A=
 REG32(GICINT197_STATUS,     0x154)=0A=
 =0A=
-/*=0A=
- * SSP INTC Registers=0A=
- */=0A=
-REG32(SSPINT160_169_EN,         0x2B00)=0A=
-REG32(SSPINT160_169_STATUS,     0x2B04)=0A=
-=0A=
 /*=0A=
  * SSP INTCIO Registers=0A=
  */=0A=
@@ -58,12 +59,6 @@ REG32(SSPINT164_STATUS,     0x1C4)=0A=
 REG32(SSPINT165_EN,         0x1D0)=0A=
 REG32(SSPINT165_STATUS,     0x1D4)=0A=
 =0A=
-/*=0A=
- * TSP INTC Registers=0A=
- */=0A=
-REG32(TSPINT160_169_EN,         0x3B00)=0A=
-REG32(TSPINT160_169_STATUS,     0x3B04)=0A=
-=0A=
 /*=0A=
  * TSP INTCIO Registers=0A=
  */=0A=
@@ -480,10 +475,19 @@ static void aspeed_intc_write(void *opaque, hwaddr of=
fset, uint64_t data,=0A=
     trace_aspeed_intc_write(name, offset, size, data);=0A=
 =0A=
     switch (reg) {=0A=
+    case R_PSP_SWINT_STATUS:=0A=
+    case R_SSP_SWINT_STATUS:=0A=
+    case R_TSP_SWINT_STATUS:=0A=
+        s->regs[reg] &=3D ~data;=0A=
+        break;=0A=
     case R_GICINT192_201_EN:=0A=
+    case R_SSPINT160_169_EN:=0A=
+    case R_TSPINT160_169_EN:=0A=
         aspeed_intc_enable_handler(s, offset, data);=0A=
         break;=0A=
     case R_GICINT192_201_STATUS:=0A=
+    case R_SSPINT160_169_STATUS:=0A=
+    case R_TSPINT160_169_STATUS:=0A=
         aspeed_intc_status_handler_multi_outpins(s, offset, data);=0A=
         break;=0A=
     default:=0A=
@@ -783,6 +787,10 @@ static void aspeed_intc_class_init(ObjectClass *klass,=
 const void *data)=0A=
 static AspeedINTCIRQ aspeed_2700_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =
=3D {=0A=
     {0, 0, 10, R_GICINT192_201_EN, R_GICINT192_201_STATUS,=0A=
      ASPEED_INTC_ROUTE_PSP},=0A=
+    {1, 0, 10, R_SSPINT160_169_EN, R_SSPINT160_169_STATUS,=0A=
+     ASPEED_INTC_ROUTE_SSP},=0A=
+    {2, 0, 10, R_TSPINT160_169_EN, R_TSPINT160_169_STATUS,=0A=
+     ASPEED_INTC_ROUTE_TSP},=0A=
 };=0A=
 =0A=
 static void aspeed_2700_intc_class_init(ObjectClass *klass, const void *da=
ta)=0A=
@@ -792,9 +800,9 @@ static void aspeed_2700_intc_class_init(ObjectClass *kl=
ass, const void *data)=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 INTC Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpin_groups =3D 1;=0A=
+    aic->num_inpin_groups =3D 3;=0A=
     aic->num_outpin_groups =3D 10;=0A=
-    aic->nr_regs =3D 0x1B08 >> 2;=0A=
+    aic->nr_regs =3D 0x3B08 >> 2;=0A=
     aic->inpin_group_names =3D aspeed_intc_inpin_group_names;=0A=
     aic->irq_table =3D aspeed_2700_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intc_irqs);=0A=
-- =0A=
2.43.0=0A=

