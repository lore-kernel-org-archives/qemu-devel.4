Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F17606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=WrjQ1rpp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximbl-0006h0-Q2; Wed, 30 Dec 2026 00:52:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZd-00052E-1R; Wed, 30 Dec 2026 00:50:09 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZb-0006LF-2D; Wed, 30 Dec 2026 00:50:08 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BuOHwHgfo4j7PlmiaKEAXBeYJOsl+8gBeoUpunxk2mDdumLlhVeL+VnT1PToFwPAdt8IBHQSkqCQ8lTHVCy468t3xg0UqQgrgDmCyhgSed0+J0WHRglgqFOEnu2brq3ATpZQyF9Xo+3r/3nAxwhmuTY5V0dmuSLLmnhgjWCQeQzvVXiB8pSC6MGvR1wF/N65eAdwb/QRPvqHypvdDGqumN4k/nXg9PAx+CnYiNlaCG4tydTFPWgcZAy1YbpDFlBIMfO0Xuk/RdmT2jPgCbzUvXzdMjOVA3j08FbqyXdl2H1w0VEUa2Tr/BvYHLWerGUOvhz555arTXG3+tLjxkANsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BagGIuuhx8IxCtQwLnX5mKNo3XeLOVjS2AZFToBYxf0=;
 b=InSYDl1I07mYm5nKX4MilSF9tqfSoBrDplXS6O5iPPUdo9HpxuGroprp4k10dtHrdsg2mSIEcv1Kx0qdfvI20fGHd09f/Cjv2mS11sq5Mrz991he7kZvcs/27WOUcF3JWdzlXJtNa5UK3lQTkLpbFyxBN9ESF2hGhXlZueepZfKF4d4aJg4vbkssjbawvRMIIG02VgDEv/3TQf4+voVlu/3Kinqh4pJSxT2GWNylF58ZvMgsCFlyTjKw9A0ZhbibTVOSFZfXLuy5X3m09zfMWeaXLib19iB8Ok58HN8AeKRhwWY5oHREU6fH/Un+o4p11R5/3j4ytRsCbw6Gxth7qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BagGIuuhx8IxCtQwLnX5mKNo3XeLOVjS2AZFToBYxf0=;
 b=WrjQ1rppUd+MhcCy6eJKhmdeypZfJsXikclGtOMNwoJvvjuFwJkdQKhzNlg0LwpPi3a3EM7QuOWo4QIJEHtTM6WchM+/R4/gFvv9Tawp+LnF3cA866qSWkbNenKynvFHlKJHExmtERE8IxBcMC7npMwyF09PRSS8JZ8lVkaEpR+NytTo/NlaQcqU82VT6EmYYcEUUO9Q0df9OB7Aq5/yykxeDRvKV95Qw4G3TjWIkvyleMZ2DOqT4bO+OHZWxNachKEiucy2hlpex4fk1d41wyYZ6eN78aRZ8cgmWtdVI6ASjiG4Z7csBj+JXFPS+w7wYJAcNjKQv3o1wssnKVqtLg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SE3PR06MB711427.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:01 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:01 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 17/27] hw/arm/aspeed_ast27x0-tsp: Remove the interrupt
 tables
Thread-Topic: [PATCH v1 17/27] hw/arm/aspeed_ast27x0-tsp: Remove the interrupt
 tables
Thread-Index: AQHdmCGc/cdclMLGHkmL0Ef4N3xtAA==
Date: Wed, 30 Dec 2026 05:50:01 +0000
Message-ID: <20261230054939.2760302-18-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SE3PR06MB711427:EE_
x-ms-publictraffictype: Email
client-request-id: adcf7f58-da6c-4524-b373-726d358eee4f
request-id: 736ec24a-8116-44e4-85bf-08df6638beed
x-ms-office365-filtering-correlation-id: 736ec24a-8116-44e4-85bf-08df6638beed
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|5023799004|56012099006|3023799007|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261009221227099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: FqvGS8ghGyO7r+kihDi9qlVAz5UYth1GBAA04rarK35L7jMCbMc1mxWFnTKuubZWFyvF4wloPdD8N3zhGU2XgGwipp2iMO5oV0PRS/fCDX5TZDSnfHY22/RsiSLI9Jxmyj3rEnI2U1y9rXJB2TnNOZYiA+xBpiAOte0hguu7KzYMXUMkpcv5hTS2ZZCFxaGmfAB5Z8NKYtyd1At/PqASYwECTy6UkmuSINBlWOKSxeqf0eX/KFiNwlVhkVWl518Lo3BuG/DBxKMT2TQOD7Wt892iAFD9t/QvO6Yvn1AsSX8YnTu6rsfrQc5UhqlcOln+QFluY/zcVEC5B9aeD2Mfjkq1PsXHkMcIBFaBUyCqi8MpDfngO+Z7F40JYzqvRK3KQ7DpskBmLsTRdrKUI7EkPkTAyUmaXfZ1Cs7FHI2DbkPPexuuIz+9MXdvVFY7b1M1pA/toZ5e6Aukw+qLduK3fgwsS/tlW2wnxKvs/RmOJpBVEn2dCyqvHawuPf/TzGDETAfujN6N6IF/bd4RpZrHXVn+Qn/dk5ioHwidCkW2UJUaySPhkdhxMNEfdxwq4cIgvSX5TCsqkBi6tWKZE/gil/NrDTBM2IXs9+3BQNZJgzDKxukhFSSLutlCBcRDUEh4jwSrNZ5bDfiRx4m757q4zgT6wFdFEenV1p4dqJw1FMBaj8zL4+8m/UZW3vTQ9VEC3dm6L0/1zL2ulGS9aOtDa5EWHgvKi4jq/NfvY2elAVM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(5023799004)(56012099006)(3023799007)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261009221227099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?5EzyzM8S2UmOLsJ1M4Gmj8ja/NjKWLkzWu5B7tc8aB04znaEUmMQkmddqX?=
 =?iso-8859-1?Q?u78JHMSWdsKVVM6CWBtuv3tKGtkf7UhyGhGhTISGqRdr16yK3us0yMbQfm?=
 =?iso-8859-1?Q?SZdwH932JGQaAHbCDQM5iwyrJJ35JWMXKuu7TRek6/iqfGq1wigz7N/cUQ?=
 =?iso-8859-1?Q?W8b0BDSMqPP4PmPf3fWZp4+C6fNTkOn1ycH9wjECI/gQ/USEDvD6x2hLMn?=
 =?iso-8859-1?Q?69m2tFmKiFkrsx7mbRGjBky2p7o3vZXtUBjtd4PkSWs9GvrYXgxtkCVYyg?=
 =?iso-8859-1?Q?K3c2dMhfvWIz4aeFpqrYeC229PbNICoZtjRzzb38ZjlZVuZ3Y9ydxDE7oP?=
 =?iso-8859-1?Q?iNYkHMEz4pTWQXhympLb9GIu+9pyINtVvPv7li3e1nbHiCloprfcoxQWLm?=
 =?iso-8859-1?Q?mkXvqErtP/a8bQL1LeksdL5tg/lr5cVlKr2UhiL1bppxKt4LB69vN0cLE2?=
 =?iso-8859-1?Q?hg/ZoOhrmjr1Uz0TR0cgcxB6jK7HZi/u+PJizDkSK8nCv7TYWPlWZRwem+?=
 =?iso-8859-1?Q?OrGRoNLydzIZi3zXwWttNvoZlYZzKVkesA09cB9VzEDxd6SsP9n1++KQcr?=
 =?iso-8859-1?Q?VNj2E9KjDiEzClOOAo/P284pOlA/8+5D/Y561t6LdE60R7SIej7x11lW3E?=
 =?iso-8859-1?Q?HLDlu9IVpJWGI6T1OAHOLCYebOZmdaT+SoKlxKCUu2jEu13eYSVdx8KszX?=
 =?iso-8859-1?Q?ZcxHf0KR9K1Pd3DV74XwJVzamcB5By4wbExYcf2yC9aIegC23lgncMHpWO?=
 =?iso-8859-1?Q?UQ4jHVI6whyJty/nZlmi7C0ocDqKIeG6R+6TRcH9MaN/I4DQF9zoTGGBuz?=
 =?iso-8859-1?Q?QVYMw5LkoGhxsaY3+irzn+WSq8hBrtNdxksGgQoaZvTeUTLjomLl+ja8f+?=
 =?iso-8859-1?Q?GKiZUsODa3y5B2Hb6wqVyZs+2xu6cTwWWyCLyxQ9LQXqixTxVmW2wwE3iG?=
 =?iso-8859-1?Q?8yFO+rWXyR2TSN3cE5UokLitZNhsntzMREfRipv5VUHy4QScv/fcv0+io1?=
 =?iso-8859-1?Q?hgkvvxBIYZs+hOjdLce6TfdSJsrymVwr8hTHwSWqanWxnE1bXdvo/1CwRX?=
 =?iso-8859-1?Q?efw+TeU1Gdr9caZOtKNbbGdq5d7XjvCngPqmuibbyHgXgalBl8jFHkz8Ju?=
 =?iso-8859-1?Q?qnrSJewwKpfLZjC/ptxrzJc/pVTAD2uKxXf8zeCdK4q4c7Ei3EyHFFFsWD?=
 =?iso-8859-1?Q?J3glMgnWui6cTZ/dYY/3NuWLkuLl/1ixkbNSogKe8lzARhAuHcRRbVn5QP?=
 =?iso-8859-1?Q?vI2/ctEHU02A63kBVAmAWd+6Iyf4g5rjxk+VQ3RsFrlN4nkzCWZim7TawS?=
 =?iso-8859-1?Q?rjBoZe3DNPtQLYFfuh0dkkr7iXTopwdzUK13jg9fFGPIJJz1hEuvEwrajf?=
 =?iso-8859-1?Q?Xlyv9mUBip2Rr6MBqkYj/qVvL3BjngseDRej/qn1tt1Hmrzq5r7ywqLd1h?=
 =?iso-8859-1?Q?FzZQ7yVhmZfW1+CkF1/ulTgnf1xKnQT6s74PXiMl19tNbhyWyGOexxizLK?=
 =?iso-8859-1?Q?cQZqWVZlcJF9BoIGwTcjf2flYfPSxUcEsdxCPyngZk+gpUcEC4bDIpmjvx?=
 =?iso-8859-1?Q?ciH/i39FMM3NKTyKKKaK4WTF4RvgfqtPZw9bo+WIpsWw8zzMcuN37Exqwu?=
 =?iso-8859-1?Q?2pthoEgeONsuHcYRsqDBuTQ0pJDFIIwoI4Tr6ccTzOSIFfLg1hF9aOlMsg?=
 =?iso-8859-1?Q?CWkqtuQBhig/0QKwYDICGE9u+VYp8uEcRBc5NSBnh21pGALTLf2IhA/72A?=
 =?iso-8859-1?Q?lOUysFJvYI8fwOKATlQ1CAvGZ7q/O0jMRWa5TespcqOhihr5N+SHgSKM62?=
 =?iso-8859-1?Q?bDFxvq9F/w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 736ec24a-8116-44e4-85bf-08df6638beed
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:01.6876 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HI3tJmIRPdVdzXCznL/JoIIrla04fieI/KolQbDCoY5J3kdR3lnkfBon+O2it1Px+rhCRhpUumsUX8/c4mAYu5FVIzKS9IwtjB8Y6k/Mpe0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB711427
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The interrupt tables are in the PSP code. The PSP code uses them to connect=
=0A=
the devices to the input pins of INTC and INTCIO.=0A=
=0A=
The TSP code only needs to connect the INTC output pins to the TSP NVIC:=0A=
=0A=
  INTC "tsp-group-out" 0 to 9 -> NVIC160 to NVIC169=0A=
=0A=
So the TSP code does not need its own interrupt tables. Remove them, and=0A=
remove "irqmap", because nothing uses it.=0A=
=0A=
The TSP code also connects UART7 to INTCIO. The PSP code already does this,=
=0A=
so remove this connection.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/arm/aspeed_coprocessor.h |  1 -=0A=
 hw/arm/aspeed_ast27x0-tsp.c         | 89 ++---------------------------=0A=
 2 files changed, 4 insertions(+), 86 deletions(-)=0A=
=0A=
diff --git a/include/hw/arm/aspeed_coprocessor.h b/include/hw/arm/aspeed_co=
processor.h=0A=
index 72bc134054..007a46614f 100644=0A=
--- a/include/hw/arm/aspeed_coprocessor.h=0A=
+++ b/include/hw/arm/aspeed_coprocessor.h=0A=
@@ -37,7 +37,6 @@ struct AspeedCoprocessorClass {=0A=
     const char * const *valid_cpu_types;=0A=
     const hwaddr *memmap;=0A=
     const UnimplementedDeviceConfig *unimp_devs;=0A=
-    const int *irqmap;=0A=
 };=0A=
 =0A=
 struct Aspeed27x0CoprocessorState {=0A=
diff --git a/hw/arm/aspeed_ast27x0-tsp.c b/hw/arm/aspeed_ast27x0-tsp.c=0A=
index 52dc87ca05..115484dfcf 100644=0A=
--- a/hw/arm/aspeed_ast27x0-tsp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-tsp.c=0A=
@@ -18,6 +18,9 @@=0A=
 =0A=
 #define AST2700_TSP_SDRAM_SIZE (512 * MiB)=0A=
 =0A=
+/* INTC output pin group 0 is connected to NVIC160 */=0A=
+#define ASPEED_INTC_GROUP_NVIC_BASE 160=0A=
+=0A=
 static const hwaddr aspeed_soc_ast27x0tsp_memmap[] =3D {=0A=
     [ASPEED_DEV_SDRAM]     =3D  0x00000000,=0A=
     [ASPEED_DEV_SRAM0]     =3D  0x70000000,=0A=
@@ -47,59 +50,6 @@ static const hwaddr aspeed_soc_ast27x0tsp_memmap[] =3D {=
=0A=
     [ASPEED_DEV_IPC1]      =3D  0x74C39000,=0A=
 };=0A=
 =0A=
-static const int aspeed_soc_ast27x0tsp_irqmap[] =3D {=0A=
-    [ASPEED_DEV_UART4]     =3D 8,=0A=
-    [ASPEED_DEV_SCU]       =3D 12,=0A=
-    [ASPEED_DEV_TIMER1]    =3D 16,=0A=
-    [ASPEED_DEV_UART0]     =3D 164,=0A=
-    [ASPEED_DEV_UART1]     =3D 164,=0A=
-    [ASPEED_DEV_UART2]     =3D 164,=0A=
-    [ASPEED_DEV_UART3]     =3D 164,=0A=
-    [ASPEED_DEV_UART5]     =3D 164,=0A=
-    [ASPEED_DEV_UART6]     =3D 164,=0A=
-    [ASPEED_DEV_UART7]     =3D 164,=0A=
-    [ASPEED_DEV_UART8]     =3D 164,=0A=
-    [ASPEED_DEV_UART9]     =3D 164,=0A=
-    [ASPEED_DEV_UART10]    =3D 164,=0A=
-    [ASPEED_DEV_UART11]    =3D 164,=0A=
-    [ASPEED_DEV_UART12]    =3D 164,=0A=
-};=0A=
-=0A=
-/* TSPINT 164 */=0A=
-static const int ast2700_tsp164_intcmap[] =3D {=0A=
-    [ASPEED_DEV_UART0]     =3D 7,=0A=
-    [ASPEED_DEV_UART1]     =3D 8,=0A=
-    [ASPEED_DEV_UART2]     =3D 9,=0A=
-    [ASPEED_DEV_UART3]     =3D 10,=0A=
-    [ASPEED_DEV_UART5]     =3D 11,=0A=
-    [ASPEED_DEV_UART6]     =3D 12,=0A=
-    [ASPEED_DEV_UART7]     =3D 13,=0A=
-    [ASPEED_DEV_UART8]     =3D 14,=0A=
-    [ASPEED_DEV_UART9]     =3D 15,=0A=
-    [ASPEED_DEV_UART10]    =3D 16,=0A=
-    [ASPEED_DEV_UART11]    =3D 17,=0A=
-    [ASPEED_DEV_UART12]    =3D 18,=0A=
-};=0A=
-=0A=
-struct nvic_intc_irq_info {=0A=
-    int irq;=0A=
-    int inpin_group_idx;=0A=
-    const int *ptr;=0A=
-};=0A=
-=0A=
-static struct nvic_intc_irq_info ast2700_tsp_intcmap[] =3D {=0A=
-    {160, 0, NULL},=0A=
-    {161, 1, NULL},=0A=
-    {162, 2, NULL},=0A=
-    {163, 3, NULL},=0A=
-    {164, 4, ast2700_tsp164_intcmap},=0A=
-    {165, 5, NULL},=0A=
-    {166, 6, NULL},=0A=
-    {167, 7, NULL},=0A=
-    {168, 8, NULL},=0A=
-    {169, 9, NULL},=0A=
-};=0A=
-=0A=
 static const UnimplementedDeviceConfig aspeed_soc_ast27x0tsp_unimp_devs[] =
=3D {=0A=
     { "timerctrl", "aspeed.timerctrl", 0x72C10000, 0x200, -1000 },=0A=
     { "ipc0", "aspeed.ipc0", 0x72C1C000, 0x1000, -1000 },=0A=
@@ -110,29 +60,6 @@ static const UnimplementedDeviceConfig aspeed_soc_ast27=
x0tsp_unimp_devs[] =3D {=0A=
     { }=0A=
 };=0A=
 =0A=
-static qemu_irq aspeed_soc_ast27x0tsp_get_irq(AspeedCoprocessorState *s,=
=0A=
-                                              int dev)=0A=
-{=0A=
-    Aspeed27x0CoprocessorState *a =3D ASPEED27X0TSP_COPROCESSOR(s);=0A=
-    AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
-    AspeedINTCClass *aic;=0A=
-=0A=
-    int inpin_idx;=0A=
-    int i;=0A=
-=0A=
-    for (i =3D 0; i < ARRAY_SIZE(ast2700_tsp_intcmap); i++) {=0A=
-        if (sc->irqmap[dev] =3D=3D ast2700_tsp_intcmap[i].irq) {=0A=
-            assert(ast2700_tsp_intcmap[i].ptr);=0A=
-            aic =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
-            inpin_idx =3D ast2700_tsp_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
-            inpin_idx +=3D ast2700_tsp_intcmap[i].ptr[dev];=0A=
-            return qdev_get_gpio_in(DEVICE(a->intcio), inpin_idx);=0A=
-        }=0A=
-    }=0A=
-=0A=
-    return qdev_get_gpio_in(DEVICE(&a->armv7m), sc->irqmap[dev]);=0A=
-}=0A=
-=0A=
 static void aspeed_soc_ast27x0tsp_init(Object *obj)=0A=
 {=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0TSP_COPROCESSOR(obj);=0A=
@@ -289,8 +216,7 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState *=
dev_soc, Error **errp)=0A=
 =0A=
     /* INTC -> NVIC160 - NVIC169 */=0A=
     for (i =3D 0; i < intc->num_outpin_groups; i++) {=0A=
-        assert(i < ARRAY_SIZE(ast2700_tsp_intcmap));=0A=
-        irq =3D qdev_get_gpio_in(armv7m, ast2700_tsp_intcmap[i].irq);=0A=
+        irq =3D qdev_get_gpio_in(armv7m, ASPEED_INTC_GROUP_NVIC_BASE + i);=
=0A=
         qdev_connect_gpio_out_named(DEVICE(a->intc),=0A=
                         intc->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
                         i, irq);=0A=
@@ -302,12 +228,6 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
                              memory_region_size(mr));=0A=
     memory_region_add_subregion(s->memory, sc->memmap[s->uart_dev],=0A=
                                 &s->uart_alias);=0A=
-    /*=0A=
-     * Redirect the UART interrupt to the NVIC, replacing the default rout=
ing=0A=
-     * to the PSP's GIC.=0A=
-     */=0A=
-    sysbus_connect_irq(SYS_BUS_DEVICE(s->uart), 0,=0A=
-                       aspeed_soc_ast27x0tsp_get_irq(s, s->uart_dev));=0A=
 =0A=
     /* FMC */=0A=
     memory_region_init_alias(&a->fmc_alias, OBJECT(a), "fmc.alias",=0A=
@@ -351,7 +271,6 @@ static void aspeed_soc_ast27x0tsp_class_init(ObjectClas=
s *klass,=0A=
     device_class_set_props(dc, aspeed_27x0_coprocessor_properties);=0A=
 =0A=
     sc->valid_cpu_types =3D valid_cpu_types;=0A=
-    sc->irqmap =3D aspeed_soc_ast27x0tsp_irqmap;=0A=
     sc->memmap =3D aspeed_soc_ast27x0tsp_memmap;=0A=
     sc->unimp_devs =3D aspeed_soc_ast27x0tsp_unimp_devs;=0A=
 }=0A=
-- =0A=
2.43.0=0A=

