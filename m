Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CD5606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=XHQV2Tu5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximZg-00052e-2Q; Wed, 30 Dec 2026 00:50:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZT-0004ws-Q7; Wed, 30 Dec 2026 00:49:59 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZR-0004rZ-0A; Wed, 30 Dec 2026 00:49:59 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MiKfIGIk1l0BFvMOczGK2xupfcJVPDGgdmb3GExysNcH2cP0jOB1MZ72+GJB51pVHpdB8X4RAMcxAVDtJ/MGNq9DO5EU8WCwuXe76N19qmZqBnASvb3L6Biekm3+4a1Hizy+iRCYHSXgwwiTtaOCubdzpGbwwkB0bU91Qx2Fd9VfpZHVqq2jHG1NvkjNfqi7OIwQkIP+gRs1N4RAF7r7OR2ylbdOXi3PXkPKzdV2wzXWtJSp6YaPiWj0ZTUZL2s8ZAigTK42GpbGzHYxG7Jku8cHVCD/VTqmXo89/8qjiSzwCskf1qzBTW1kXKmE0f2F3bZN/3w3VRX7Wqd4dJZgzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AabTkxNDuqrkrlTXzRRQPZF1uAYxdi/nKrkQDUWR4Rc=;
 b=VlOhqokFoOs/jg22+eMLUqGNq9XdlGzGwJSx4pNG1eJ87sMHyMsPt0k7v4QleE77eDiakP6qQGP7/hvvj9hwIBSnmcnxHb+kZ3FA/vllC7TM3UllNZsvrEEOWOcFVncyUBrUogz+Wh/yoK4KQXfyahpgRazLocoG8WTzDEU8R21qssQ32kHiWrZs//v8qXsbTAelHL4IME8+Wh0LYN7L+imQbUFs4wWaFDZTLbtPAKROU6wxWKXgmQSLGkzkvpJSsuWI+JsSmsYHiTtcpqo3hToydushkaRZzCAHtqEcNyiyFZ8B4pZqwWEoIclBpNOww0D3U2RXpA9n72h/ai3umQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AabTkxNDuqrkrlTXzRRQPZF1uAYxdi/nKrkQDUWR4Rc=;
 b=XHQV2Tu5riVPaiF0IOI0+Konl+c4wo4m/KQ9ubTIP0KP7/0vqQ7JI0d/XbQstg77jnhWSz0yt3MyaAs7gKM9rjW/rJnUzi2ShyZKM125HSlZmR0Si88m7ELqpl7cZdkkqvFg8pCWEkxj2TwcGaIPqF9SJi1Y7mfXY0RrwuXTf50M/oz0CC2mEVl3lxUx8/MqIGmganyPoO03ULgsmgbFXhzHT97Ku9I7CK3f54fgwJQjxP+rL3MsEW25Ijk2e6qaXw9FpFQqTH27yamK9QJ++/Cv0LLS17CM65trzRmhWJ4KUb5hEIMMYIl5YAzALV0dHV2RE7YpuzX1G4mDcXZaIQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUYPR06MB8939.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:50 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:50 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 08/27] hw/intc/aspeed_intc: Add SSP and TSP registers to
 the AST2700 INTCIO
Thread-Topic: [PATCH v1 08/27] hw/intc/aspeed_intc: Add SSP and TSP registers
 to the AST2700 INTCIO
Thread-Index: AQHdmCGV6Yvorpodv02AaSsrbUPZjQ==
Date: Wed, 30 Dec 2026 05:49:49 +0000
Message-ID: <20261230054939.2760302-9-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUYPR06MB8939:EE_
x-ms-publictraffictype: Email
client-request-id: ff9ec095-3eb6-43f3-8572-6afabbf9ced8
request-id: a1b40a95-d3ec-479c-78eb-08df6638b7f7
x-ms-office365-filtering-correlation-id: a1b40a95-d3ec-479c-78eb-08df6638b7f7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|1800799024|376014|56012099006|3023799007|38070700021|22082099003|18002099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261009221227099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: R2f6HU0uZZ80ZN/Am7FJ/55zjZya1C2yebMiq1MZbCztAZMStwl/KU0tcCu5PeIvhlGeeqPSv+NJl2ARsxwWD50OTMW0JGV3wuwhpXDdjLmykP2OxPCSwDTkFYj9+UPWaUTgOc/+ZhFF+ziulMp+vbBh5QgD0aix9MzViYSEvXP2QeFJ4gn9M9yWKyoTMNR5y9CbyGZKVMGnJEj0/S5GpwsK0exveAYLsjmndVBMDTVgQGoL+PAQPjNx2DMKsgF5t/GLMkgR5Lmh9RTcA7uQIP2AutfH8b59XwfJAivoTklTiGPm41/2rDtTHCaf7uaS2awjL84AxzuHYkGPnramqSnCldipqFPq21L1PJSOWW0EdQhyVlBZ/13ZoXfzu3JR7CGtplXYPJHE4gIY+vxyU2Lhiw7Amx7+5WdjlrlND0j4MDju2/1WRpi+uw3RJXNZJiD2lo403hwv9ESGd/ykpZRRs2Ws28BQAbSQgoTOPtjf+sVqJiiUzlqMZvSYtUDxvzgawRsTgHGGiOlwtQJj7lWHN97+Bygb/Vv6vqW9mFDFVQ+QieVqoVrQh3nqqiJaNKWi85WsvzdrxiHJPdAKR5t2nRcw8chMahAu+xsAl6LSAxFc675/F9xkHxksXc5+wa+l3iD2CS/qfzZSd6aGZAdqKErkYUVjNSlm1T0UA7yfJP4RMily0E63TzgZ7SDFnR8PF2d56+mpouy1c2Mo+0I+7pFDLi4+KtHmZTQ7xQ4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(56012099006)(3023799007)(38070700021)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261009221227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?hNWzDVgGdKFO5Pc2u5kfp6oKn2SL2dQ2GT82IL9uNRMf4BPRPHz9T4GS3x?=
 =?iso-8859-1?Q?Xe7764ovtHWd8rdBLwfMDUT9q3QKUYDgeLF2fGqvWzm7ihDu8FUmVTgIon?=
 =?iso-8859-1?Q?ddnlGJvItC345iZAAKt7Cmst+cQ5MMy2GkUHzB2uGFVv4Y9D6P8jXmVMVY?=
 =?iso-8859-1?Q?nQPi6zjfpvifcXP6ylRNDPNNn4D9zeG0ECzuRqtmzoHJ4SqoowvvjXoWQD?=
 =?iso-8859-1?Q?j7iKjVo7cCgMmMc0mWp0/hiibkbZj/mj0XXmmOTW91r/WD66mxMh1Asdn7?=
 =?iso-8859-1?Q?Cpzg+GsZOeTjp1hUmDgYBQ48DwrKYezaX65EoIny4Wz9arhEymgoU74lQg?=
 =?iso-8859-1?Q?WSX8+V3TbbxopOH+44IrtHJxc7R53W/oPrcX+pozvKkoxOfd+cAoMaTXCj?=
 =?iso-8859-1?Q?YxEcHbs1r2ZfY1g8yMXh/QX67GCBEy79DZiVIztB4pFvGkAvGqtOn4ifRe?=
 =?iso-8859-1?Q?JBr6gwAu6mAdU01+h/RFFtwKxhGKBkdWl3eBWRnCAMuh0LxA9rAV6vRrnj?=
 =?iso-8859-1?Q?7AjMAKbnfsXyPcGvY5sqn7mrWnDU5EIYx8CplVs5GqmXzRyLCd1ZpMAerd?=
 =?iso-8859-1?Q?X7Xfl38ugT+sDXivbuRt6bbqSTz9BWoFikjO3r070UPt8ni0hl6fNRJbfM?=
 =?iso-8859-1?Q?sYv5Vd1e5HGD4rJ2xDALgNuniShkOsFBX45WwN8YilZ2OH5q2IuYeuyfbX?=
 =?iso-8859-1?Q?Umek6jYObZDAFOZNlEH1TLaaYi/RkVs+o7uRt9yfps7KV5n9jxddFnYJAC?=
 =?iso-8859-1?Q?axORa1JpPBjKRtQ56SpvHQg5hhJFIw8LhJDuvwxYdJI8CgNRk/vhFxWIFj?=
 =?iso-8859-1?Q?ll4j8XPUysx0ry/P7iZo8j/ucwJUFK5GMtdhpAGTLlue/E/oCOntAMQQMz?=
 =?iso-8859-1?Q?xekqK305f+ImRjDKZCj1kiU+JM37iwm1hby/hXNBazrMyZErLwL2RcV3w0?=
 =?iso-8859-1?Q?eepdp2l8WN+AwyrFwMNvPUCDTD1Y2vbjnIe4c1xca7iOUx20HOqWsEX8ln?=
 =?iso-8859-1?Q?CnziZrM/0+5mgaGUq5rNuxPyJkaK0BnTQllrNSbMp/RvM4knLS8BlEE5HX?=
 =?iso-8859-1?Q?3g/MbQ7Ia3uGuX0qK1bHGQvoAqhpBggO61gQbP7p2U823os1CrhbuSd1vo?=
 =?iso-8859-1?Q?W47CHGGpTBy7eHu+T3MHiKmDTVOEJfAKgJZYIAC7+Fqd7b7fZHfjhGkR+2?=
 =?iso-8859-1?Q?ZJ3LfYfztPKcymo+A5lvz1+qxJkzOhugmE+UsHCqB/mXkByBKMS/g0Wp9J?=
 =?iso-8859-1?Q?Qbqs0pJHJo2gkpbHgs4T31RGCtgyw3XYHIuBJNCfK+puJh8qe+d8/jLlQz?=
 =?iso-8859-1?Q?JmOYGOZHngYjTqj8IrRndiazrCISo8rqzd1y1H5XEjJRFpqtvKTl4U8mL4?=
 =?iso-8859-1?Q?n2+Glq+V98rV09NgAETliK/ikbjhazSteZarjECdIYsMcB+48t63639she?=
 =?iso-8859-1?Q?2s+M56pUqBi44EJ4OECdBgXw8YYFs+lGUXBRsToj0XRKumlZZN6cXCGQ14?=
 =?iso-8859-1?Q?bWwjQTduq8CgXG/rJPfgFZY5rUaEWkNrSLfgCn7+giP3jhzA+RoxvLkT11?=
 =?iso-8859-1?Q?JZv6CLfhxVDwXmFtwXWB+yo2/StuSqDWk73LB2H6boRA4OwCmYMlKWIzH7?=
 =?iso-8859-1?Q?+a0bi7pMrCxyQGW14cL8vtse9jdkPZQPXbt7acqg/n/WyqMreHbZw6eF8T?=
 =?iso-8859-1?Q?b6OpNX8K2Sy59qCuBi1Uuqwz6SbgyZvRlWh7PgNchOcWcI5McAvPr0AJEd?=
 =?iso-8859-1?Q?bd6tm8r2vOJeEKqhzwemIFw457I8xxUfLkIJJjifEi/zZcbL4lJrvr3/ND?=
 =?iso-8859-1?Q?tCNBPiqB2w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1b40a95-d3ec-479c-78eb-08df6638b7f7
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:50.0107 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rU4VtSzDpzkHk7Ho7S7NI3ZRIO/7bS6fKN2/FgrPphLFUtNFqTSMQEtDWHLxpWT6arnA0T1d3d6RuDrI/FbVd7nszum/9YDIxjcgOSeZ5pM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR06MB8939
Received-SPF: pass client-ip=2a01:111:f403:c405::5;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To support one INTC and one INTCIO, the INTCIO must also have the registers=
=0A=
of all three processors. Add the SSP and TSP registers to the AST2700=0A=
INTCIO.=0A=
=0A=
The three processors share the same input pins. Each processor has its own=
=0A=
enable registers, status registers and output pins.=0A=
=0A=
Also fix the reset status register. In hardware, writing 1 clears the bit.=
=0A=
This is needed when INTCIO is shared: the PSP clears the bit of the SSP or=
=0A=
TSP, and their firmware waits until the bit is 0.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/intc/aspeed_intc.c | 53 ++++++++++++++++++++++++++++++++++---------=0A=
 1 file changed, 42 insertions(+), 11 deletions(-)=0A=
=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index eeb9f1cde1..a0bdb59ea7 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -30,6 +30,7 @@ REG32(TSPINT160_169_STATUS,     0x3B04)=0A=
 /*=0A=
  * INTCIO Registers=0A=
  */=0A=
+REG32(INTCIO_RESET_STATUS,  0x014)=0A=
 REG32(GICINT192_EN,         0x100)=0A=
 REG32(GICINT192_STATUS,     0x104)=0A=
 REG32(GICINT193_EN,         0x110)=0A=
@@ -42,10 +43,6 @@ REG32(GICINT196_EN,         0x140)=0A=
 REG32(GICINT196_STATUS,     0x144)=0A=
 REG32(GICINT197_EN,         0x150)=0A=
 REG32(GICINT197_STATUS,     0x154)=0A=
-=0A=
-/*=0A=
- * SSP INTCIO Registers=0A=
- */=0A=
 REG32(SSPINT160_EN,         0x180)=0A=
 REG32(SSPINT160_STATUS,     0x184)=0A=
 REG32(SSPINT161_EN,         0x190)=0A=
@@ -58,11 +55,6 @@ REG32(SSPINT164_EN,         0x1C0)=0A=
 REG32(SSPINT164_STATUS,     0x1C4)=0A=
 REG32(SSPINT165_EN,         0x1D0)=0A=
 REG32(SSPINT165_STATUS,     0x1D4)=0A=
-=0A=
-/*=0A=
- * TSP INTCIO Registers=0A=
- */=0A=
-=0A=
 REG32(TSPINT160_EN,         0x200)=0A=
 REG32(TSPINT160_STATUS,     0x204)=0A=
 REG32(TSPINT161_EN,         0x210)=0A=
@@ -564,12 +556,27 @@ static void aspeed_intcio_write(void *opaque, hwaddr =
offset, uint64_t data,=0A=
     trace_aspeed_intc_write(name, offset, size, data);=0A=
 =0A=
     switch (reg) {=0A=
+    case R_INTCIO_RESET_STATUS:=0A=
+        s->regs[reg] &=3D ~data;=0A=
+        break;=0A=
     case R_GICINT192_EN:=0A=
     case R_GICINT193_EN:=0A=
     case R_GICINT194_EN:=0A=
     case R_GICINT195_EN:=0A=
     case R_GICINT196_EN:=0A=
     case R_GICINT197_EN:=0A=
+    case R_SSPINT160_EN:=0A=
+    case R_SSPINT161_EN:=0A=
+    case R_SSPINT162_EN:=0A=
+    case R_SSPINT163_EN:=0A=
+    case R_SSPINT164_EN:=0A=
+    case R_SSPINT165_EN:=0A=
+    case R_TSPINT160_EN:=0A=
+    case R_TSPINT161_EN:=0A=
+    case R_TSPINT162_EN:=0A=
+    case R_TSPINT163_EN:=0A=
+    case R_TSPINT164_EN:=0A=
+    case R_TSPINT165_EN:=0A=
         aspeed_intc_enable_handler(s, offset, data);=0A=
         break;=0A=
     case R_GICINT192_STATUS:=0A=
@@ -578,6 +585,18 @@ static void aspeed_intcio_write(void *opaque, hwaddr o=
ffset, uint64_t data,=0A=
     case R_GICINT195_STATUS:=0A=
     case R_GICINT196_STATUS:=0A=
     case R_GICINT197_STATUS:=0A=
+    case R_SSPINT160_STATUS:=0A=
+    case R_SSPINT161_STATUS:=0A=
+    case R_SSPINT162_STATUS:=0A=
+    case R_SSPINT163_STATUS:=0A=
+    case R_SSPINT164_STATUS:=0A=
+    case R_SSPINT165_STATUS:=0A=
+    case R_TSPINT160_STATUS:=0A=
+    case R_TSPINT161_STATUS:=0A=
+    case R_TSPINT162_STATUS:=0A=
+    case R_TSPINT163_STATUS:=0A=
+    case R_TSPINT164_STATUS:=0A=
+    case R_TSPINT165_STATUS:=0A=
         aspeed_intc_status_handler(s, offset, data);=0A=
         break;=0A=
     default:=0A=
@@ -852,13 +871,25 @@ static void aspeed_2700_intcioexp1_class_init(ObjectC=
lass *klass,=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcioexp1_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700_intcio_irqs[ASPEED_INTC_MAX_INPIN_GROUPS]=
 =3D {=0A=
+static AspeedINTCIRQ aspeed_2700_intcio_irqs[] =3D {=0A=
     {0, 0, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {1, 1, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {2, 2, 1, R_GICINT194_EN, R_GICINT194_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {3, 3, 1, R_GICINT195_EN, R_GICINT195_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {4, 4, 1, R_GICINT196_EN, R_GICINT196_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {5, 5, 1, R_GICINT197_EN, R_GICINT197_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {0, 0, 1, R_SSPINT160_EN, R_SSPINT160_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
+    {1, 1, 1, R_SSPINT161_EN, R_SSPINT161_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
+    {2, 2, 1, R_SSPINT162_EN, R_SSPINT162_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
+    {3, 3, 1, R_SSPINT163_EN, R_SSPINT163_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
+    {4, 4, 1, R_SSPINT164_EN, R_SSPINT164_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
+    {5, 5, 1, R_SSPINT165_EN, R_SSPINT165_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
+    {0, 0, 1, R_TSPINT160_EN, R_TSPINT160_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
+    {1, 1, 1, R_TSPINT161_EN, R_TSPINT161_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
+    {2, 2, 1, R_TSPINT162_EN, R_TSPINT162_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
+    {3, 3, 1, R_TSPINT163_EN, R_TSPINT163_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
+    {4, 4, 1, R_TSPINT164_EN, R_TSPINT164_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
+    {5, 5, 1, R_TSPINT165_EN, R_TSPINT165_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
 };=0A=
 =0A=
 static void aspeed_2700_intcio_class_init(ObjectClass *klass, const void *=
data)=0A=
@@ -870,7 +901,7 @@ static void aspeed_2700_intcio_class_init(ObjectClass *=
klass, const void *data)=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpin_groups =3D 6;=0A=
     aic->num_outpin_groups =3D 6;=0A=
-    aic->nr_regs =3D 0x158 >> 2;=0A=
+    aic->nr_regs =3D 0x258 >> 2;=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcio_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcio_irqs);=0A=
-- =0A=
2.43.0=0A=

