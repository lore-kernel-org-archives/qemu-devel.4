Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881D1606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=IDQvJzkK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximbS-0006HS-4a; Wed, 30 Dec 2026 00:52:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZX-0004zG-Np; Wed, 30 Dec 2026 00:50:04 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZU-0005gY-KJ; Wed, 30 Dec 2026 00:50:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fUPt+nuTObd+JLUMIiMGWtqy/x9iBQcLzVAApxh87qOUdfMhkEQDH4NYXo3h29f4P/6/hY48eq//UuPcymyqbaNBqWDQt/55gEhhIWrZWM0RRHo8nL/EY1a9L8YGYyzlTErCI5D7dR4dnniG7+0W2N0dpCsBWJbXy3u93DzkHwabJXr11J0EbWSAdLZxhtmGn9WB/j5tLArl1ldZyoDnGI0v58qpZKIkqeA8b9KoRt/9iOow8hVmSacB6vXvBmoGuWzVqhV4+6HzjirwhpAkDwCLu3xhtqFgb3+6uaoiykV7akbuV9jH6rHdfiA9E/MQDZUaOMZCm3bUmYYr8LzALA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nzzEahUSVKCFMP21hyny6dxBwcutPZVvcRW8A4m+qHY=;
 b=gXW9b8bpxrSDOHDAUHx7YK2OqVYw+G7PyItymSjwsCQ/MmFtvIigU6flmDw8vlZpLbrkN58Un+TlYSYbRRFWZVRQnqPJD6l/F1Nlt4fA/FKbK3xqti/1dAafoTMOibYPkHTmz1VHRf9IeHxWCyT0OiNKcmKcPtZ7rD8sW8NXeVtGycvglk0pb+uzpiTiMEa3owjBFLOkNxMHPFZI/wvn5Vvk+ewQz0/QwF8j7u8f5oIC3QT/Up7QcoISELko0ABf+NciRceu1eSbFjRCmmMj1WilzzBg9HLDP3/t2MicLeWd1rL9CgiiYCPl1zp5REtEB5dk5JiEnGZQtVL6KqzMcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nzzEahUSVKCFMP21hyny6dxBwcutPZVvcRW8A4m+qHY=;
 b=IDQvJzkKzeWpbSXu46EaODZxn5386+mYWDeykNvZc3Zf5Bh4pq7lO+uuX8C1wmyhweK1hYwnvd09YjrJProYXyEqUCg7ODmuvuHWrJ1Pw401J4TQlCq6OHW+oyEsxvuKVB8h42ktBtuwHxX4T+h+r5hOk6zAhL/aEyZMN3RldsD+XqdIWLkYJbji8Pzb6KQhTihru8+GNIpn1tInhowu60Qo4egFek/tp1TaTklmchPRy3wde3vR02dlMtEzXTtoSwqmf7Gbm+RNtSjyCTj1teN52BbTSjUh/NkHJtovp/96c5iCohv3Bbcu41JQhPhih9YnT/OPK6sdfxw/fj8I6Q==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SI2PR06MB5161.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:54 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:54 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 11/27] hw/arm/aspeed_ast27x0: Share the INTC and INTCIO
 with the SSP and TSP
Thread-Topic: [PATCH v1 11/27] hw/arm/aspeed_ast27x0: Share the INTC and
 INTCIO with the SSP and TSP
Thread-Index: AQHdmCGXG0kzhGKVbE2211DtCHfnnQ==
Date: Wed, 30 Dec 2026 05:49:53 +0000
Message-ID: <20261230054939.2760302-12-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SI2PR06MB5161:EE_
x-ms-publictraffictype: Email
client-request-id: 65efff14-aadc-4b47-a0b5-9659b9fd724e
request-id: d7a53490-143b-4a0b-7dfe-08df6638ba5f
x-ms-office365-filtering-correlation-id: d7a53490-143b-4a0b-7dfe-08df6638ba5f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|56012099006|3023799007|38070700021|22082099003|18002099003|261028144727099003|261021123027099003|261026140227099003|261009223027099003|261102123227099003|261009221227099003|261021121427099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: 4dD7JGuZQp2ZkfsI9xcMuK1SNXh4XXkUyKNgppCppSrR2iJN+ttmYfWk3gyTZL2V94ff4MSn1ovY35Nm17GI8n4JgSsmKe1mC8KDO8qJrggBksoTEcIdnHaU/HaaavLa/4gMFIPR4xLEcmyIdyVny9L3oqtC96Sx7Y9uF9X7X05kJhy2k9f72TF12/daRKsYXndK53EDNMj+955sT28jenZsRemretOM07fxX8IuHp3J6DML5/ONYv8QA4ubunQSviIkiSwFK6mfCF8fqPfW2nVDf9ux7sLmYkdfw9FXWL6OZ1ktrDEM+qTlG1Z9j53Dq7r4sPZV4yyXa5hKh2UL5sW3WxLm9nVYxEWu7Sxp8SScMoiNA4qGYN4Iv4raRVYWn24IFvn4zZ+uZM3pxyXD7wWpkvCV0wrLRZA/Z64olHNEwrCuyXViKpnzBuPDmpriSYUJv9qTzqVUccrwSkLsOqawjbxkvjFb6+ZBK/HUWnYAlDdZUA0dFpAUOFwveupQ3aNrIzgbBwuvm2vcW3ZGtUWT4GRysslZYPCgYJh+jNrWKMfN66oQxcp8VvpzqcW434JJMlrdbdDeEfe8pfhLlMU3spD4OLpwi77z55pwbnyba4T25DuLRb1WWGoBIPG/FSdBzxhpPOyMJJFDpEqK3IfRs7NQGLVjt5uEXi/vWlt9/nhGI3WWxnyQ9nDoXbHnqBPcQxjpjlLsQ69Q9dAcScAxQKsqGE6M2ALal1kZZ1s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(56012099006)(3023799007)(38070700021)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261009221227099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?RhxXa1b2fuXtFxWceqiH43xoS0Iz8d/5REa9JflpFJyOcsoQxlasBBWvMB?=
 =?iso-8859-1?Q?4w9lakBBVwLgWQe3eFvF72CsJ99OE4ModZdViPM8Lkq2cMQQe1lL0cukF9?=
 =?iso-8859-1?Q?65hMZZH3dpgcadgbmfx3vohB2MIT09uNQgsph/uSz/OQiIEUcIvLKU57Lm?=
 =?iso-8859-1?Q?r9opYn0Y/ZdzY3iIRnc5HcuRMYVR+tnJZtr7XzpUFVxiy0atKwBkwycrB5?=
 =?iso-8859-1?Q?1caPIdAJX67m9zB5Sno8dJi81i4Ikx7LCuaFP/4ri1a8r/+hxC6NuJwCwV?=
 =?iso-8859-1?Q?0ODIFbhPj1ZKnWfdd+lYoumXhE5bECYPsI6bJ+o1VNdLExjraHwtFLj+rN?=
 =?iso-8859-1?Q?eagzg72FK/58kJFYv1kwDmrb5P3H3G+dnxX9GRUhMkfL7RJ0sGTOMsj/Y3?=
 =?iso-8859-1?Q?IPtTK0qfupKgAvYLlV3lDW6TQM2MexNvY1pnNpCOnqxkV9JSeWDT8RQym4?=
 =?iso-8859-1?Q?5gKju4/TjePh+BeKG1zpo+s4gHk5eoTQJWk5flVlrGhyxVjgohIQ8PiNhz?=
 =?iso-8859-1?Q?1/zky6FX211t41GlZC2AzpOHnM3nn+1BlGYNFxG26dz6USs7QOC4Dgep/v?=
 =?iso-8859-1?Q?x8caspXWsqlUydpw12TM60LkzbO4B//TcuWHuX1KOiCK+5dDnA/eQthAYc?=
 =?iso-8859-1?Q?HDMQyG+dnYVNb8rwh/kOQOXkG0D50QcVy5LFsncjVOisZBj8l5o3/q6+sN?=
 =?iso-8859-1?Q?HItNFtIPm56JEfoK09nV5dvwhs1alzxw3I1cMlcTynK/Ywwt1JjvPRWM4k?=
 =?iso-8859-1?Q?4qR0uWSz8afsgL6TwWzH8H9i7pyArhqgnOVjwTJjuvLjGx7AQX4SQVfTaE?=
 =?iso-8859-1?Q?8WRkxRbP7hz+kYTWk3K/IBHrOyUBNXt3PsAgXNIoYhhw7bz1C6pSIbwRMF?=
 =?iso-8859-1?Q?xt8i+aykowNXvWrDU/vUynbm3kh0xb6MfNTqBSOmoE8D2GL9myKR7tnLEl?=
 =?iso-8859-1?Q?3w/Ue2RJgIvo3DVHSltLBBWPqUhxc4LjwMf8pT+STGDIu3VQunK0C4wC2o?=
 =?iso-8859-1?Q?YDY1s0og2Od+mcjOuGRW75XS0GR+eFQeXP1Q109iVzSXpSurj87iaSq74W?=
 =?iso-8859-1?Q?4EWf2qLUofeBM9iiBNrZbEHwOWeR7hZiAqGYvcCrHCuFMYDxqib+LwNLim?=
 =?iso-8859-1?Q?nmGDgKnxUnzjDdNg/kTSCm7JjSRT8/0J+l4DJ7Wi3aeDpGalSSmnbJ2ONx?=
 =?iso-8859-1?Q?KzVdXW1714ecIEYNhoQuHfN6mInH1DTwPWJTCWxrEnYNL7jrYDYY07o942?=
 =?iso-8859-1?Q?5xiebXy6YM9C2AjDdR81iKYu8ziSHQXObU+goBgNpnLkypKToeIFswsw7O?=
 =?iso-8859-1?Q?Us3WxiOBozG+SqyhObWmO8HzBTTnglUDTmOBDw+3WmC2zWnV2mdgde8jv9?=
 =?iso-8859-1?Q?pep8mVO1kzDNHLZQ+MefyJPLn9QfY2cxSEGswsFJFTlG2q638bszqt8cQh?=
 =?iso-8859-1?Q?CMlJJeGC9qBGZF3rcG+SHmGnaDj8C6j1P+zPjXjkcdktNflifnjNge9QKB?=
 =?iso-8859-1?Q?FdmTQ5ltQo2sPunt3x4+eWLWhMcI1Vru2tsbVXNRSYzLa8PBPPtO3nWSJQ?=
 =?iso-8859-1?Q?4TrP50+GmMWOwrtWgycCWJYvu5I+EDiqO/kXRsUplAfij2hMFhqQFkbjJt?=
 =?iso-8859-1?Q?/MHpbBa8rg2fmzBVmy+Q06l+HTu0l3mZQvGsQLurRrjS8n22PxzzJoMQxE?=
 =?iso-8859-1?Q?27iZpMCm+Vp2SnWVjweCyPHeYJ8prGS92tMfrfuohFhPOWDQ21er3nILQr?=
 =?iso-8859-1?Q?Je9OpaCIm/pOauJWwrrz6VC7mxhzdE12ZFZEjn6YLsNQL6LoXMZFSNgUEP?=
 =?iso-8859-1?Q?/KtyLQWvuA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7a53490-143b-4a0b-7dfe-08df6638ba5f
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:54.0422 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8vgicsCyAhBRmvIlkVzY5JsVHCfd1Db4kb1iswO5/8H6djJt8/6/3xNXnxqSRFG9EKkrmFuLbrJuKMUbD1plnzM6k2BIij9793mkXRYwSEc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR06MB5161
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hardware has one INTC and one INTCIO. All processors share them.=0A=
=0A=
But in QEMU, the SSP and the TSP have their own INTC and INTCIO. This is a=
=0A=
problem for routing. When the SSP writes a route register, only its own INT=
C=0A=
or INTCIO changes. The PSP and the TSP cannot see it.=0A=
=0A=
Remove the INTC and INTCIO of the SSP and the TSP, and use the ones of the=
=0A=
PSP. Each processor connects its own output pins. For example, for the SSP:=
=0A=
=0A=
  INTCIO "ssp-group-out" -> INTC "ssp-group-in"=0A=
  INTC   "ssp-group-out" -> SSP NVIC=0A=
=0A=
A processor gets an INTCIO interrupt when the firmware sets the route=0A=
registers to this processor.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/arm/aspeed_coprocessor.h |  10 +--=0A=
 hw/arm/aspeed_ast27x0-fc.c          |  12 +++-=0A=
 hw/arm/aspeed_ast27x0-ssp.c         | 100 +++++++++++++++-------------=0A=
 hw/arm/aspeed_ast27x0-tsp.c         | 100 +++++++++++++++-------------=0A=
 4 files changed, 124 insertions(+), 98 deletions(-)=0A=
=0A=
diff --git a/include/hw/arm/aspeed_coprocessor.h b/include/hw/arm/aspeed_co=
processor.h=0A=
index 2939ac1b1c..72bc134054 100644=0A=
--- a/include/hw/arm/aspeed_coprocessor.h=0A=
+++ b/include/hw/arm/aspeed_coprocessor.h=0A=
@@ -42,23 +42,25 @@ struct AspeedCoprocessorClass {=0A=
 =0A=
 struct Aspeed27x0CoprocessorState {=0A=
     AspeedCoprocessorState parent;=0A=
-    AspeedINTCState intc[2];=0A=
-=0A=
     ARMv7MState armv7m;=0A=
 =0A=
     /*=0A=
-     * SCU, SCUIO and FMC are not owned by this coprocessor: they are=0A=
-     * shared with the main PSP SoC, and only aliased into this=0A=
+     * SCU, SCUIO, FMC, INTC and INTCIO are not owned by this coprocessor:=
=0A=
+     * they are shared with the main PSP SoC, and only aliased into this=
=0A=
      * coprocessor's own address space here.=0A=
      */=0A=
     MemoryRegion scu_alias;=0A=
     MemoryRegion scuio_alias;=0A=
     MemoryRegion fmc_alias;=0A=
+    MemoryRegion intc_alias;=0A=
+    MemoryRegion intcio_alias;=0A=
     MemoryRegion dram_remap[2];=0A=
     MemoryRegion *dram;=0A=
     Aspeed2700SCUState *scu;=0A=
     AspeedSCUState *scuio;=0A=
     AspeedSMCState *fmc;=0A=
+    AspeedINTCState *intc;=0A=
+    AspeedINTCState *intcio;=0A=
 };=0A=
 =0A=
 #define TYPE_ASPEED27X0SSP_COPROCESSOR "aspeed27x0ssp-coprocessor"=0A=
diff --git a/hw/arm/aspeed_ast27x0-fc.c b/hw/arm/aspeed_ast27x0-fc.c=0A=
index 0da9608933..f93c1af60b 100644=0A=
--- a/hw/arm/aspeed_ast27x0-fc.c=0A=
+++ b/hw/arm/aspeed_ast27x0-fc.c=0A=
@@ -161,6 +161,10 @@ static bool ast2700fc_ssp_init(Ast2700FCState *s, Aspe=
edSoCState *psp,=0A=
                              OBJECT(&psp->scuio), &error_abort);=0A=
     object_property_set_link(OBJECT(&s->ssp), "fmc",=0A=
                              OBJECT(&psp->fmc), &error_abort);=0A=
+    object_property_set_link(OBJECT(&s->ssp), "intc",=0A=
+                             OBJECT(&s->ca35.intc[0]), &error_abort);=0A=
+    object_property_set_link(OBJECT(&s->ssp), "intcio",=0A=
+                             OBJECT(&s->ca35.intc[1]), &error_abort);=0A=
     if (!qdev_realize(DEVICE(&s->ssp), NULL, errp)) {=0A=
         return false;=0A=
     }=0A=
@@ -204,6 +208,10 @@ static bool ast2700fc_tsp_init(Ast2700FCState *s, Aspe=
edSoCState *psp,=0A=
                              OBJECT(&psp->scuio), &error_abort);=0A=
     object_property_set_link(OBJECT(&s->tsp), "fmc",=0A=
                              OBJECT(&psp->fmc), &error_abort);=0A=
+    object_property_set_link(OBJECT(&s->tsp), "intc",=0A=
+                             OBJECT(&s->ca35.intc[0]), &error_abort);=0A=
+    object_property_set_link(OBJECT(&s->tsp), "intcio",=0A=
+                             OBJECT(&s->ca35.intc[1]), &error_abort);=0A=
     if (!qdev_realize(DEVICE(&s->tsp), NULL, errp)) {=0A=
         return false;=0A=
     }=0A=
@@ -225,8 +233,8 @@ static void ast2700fc_init(MachineState *machine)=0A=
 =0A=
     /*=0A=
      * SSP and TSP use resources owned by the PSP SoC, such as UART,=0A=
-     * SRAM, SCU and SCUIO.  Therefore the PSP SoC must be realized=0A=
-     * before the coprocessors are initialized.=0A=
+     * SRAM, SCU, SCUIO, INTC and INTCIO.  Therefore the PSP SoC must be=
=0A=
+     * realized before the coprocessors are initialized.=0A=
      */=0A=
     psp =3D ASPEED_SOC(&s->ca35);=0A=
     ast2700fc_ssp_init(s, psp, &error_abort);=0A=
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c=0A=
index e148e7fbc8..d6c36e325b 100644=0A=
--- a/hw/arm/aspeed_ast27x0-ssp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-ssp.c=0A=
@@ -83,22 +83,21 @@ static const int ast2700_ssp164_intcmap[] =3D {=0A=
 =0A=
 struct nvic_intc_irq_info {=0A=
     int irq;=0A=
-    int intc_idx;=0A=
     int inpin_group_idx;=0A=
     const int *ptr;=0A=
 };=0A=
 =0A=
 static struct nvic_intc_irq_info ast2700_ssp_intcmap[] =3D {=0A=
-    {160, 1, 0, NULL},=0A=
-    {161, 1, 1, NULL},=0A=
-    {162, 1, 2, NULL},=0A=
-    {163, 1, 3, NULL},=0A=
-    {164, 1, 4, ast2700_ssp164_intcmap},=0A=
-    {165, 1, 5, NULL},=0A=
-    {166, 1, 6, NULL},=0A=
-    {167, 1, 7, NULL},=0A=
-    {168, 1, 8, NULL},=0A=
-    {169, 1, 9, NULL},=0A=
+    {160, 0, NULL},=0A=
+    {161, 1, NULL},=0A=
+    {162, 2, NULL},=0A=
+    {163, 3, NULL},=0A=
+    {164, 4, ast2700_ssp164_intcmap},=0A=
+    {165, 5, NULL},=0A=
+    {166, 6, NULL},=0A=
+    {167, 7, NULL},=0A=
+    {168, 8, NULL},=0A=
+    {169, 9, NULL},=0A=
 };=0A=
 =0A=
 static const UnimplementedDeviceConfig aspeed_soc_ast27x0ssp_unimp_devs[] =
=3D {=0A=
@@ -119,17 +118,15 @@ static qemu_irq aspeed_soc_ast27x0ssp_get_irq(AspeedC=
oprocessorState *s,=0A=
     AspeedINTCClass *aic;=0A=
 =0A=
     int inpin_idx;=0A=
-    int idx;=0A=
     int i;=0A=
 =0A=
     for (i =3D 0; i < ARRAY_SIZE(ast2700_ssp_intcmap); i++) {=0A=
         if (sc->irqmap[dev] =3D=3D ast2700_ssp_intcmap[i].irq) {=0A=
             assert(ast2700_ssp_intcmap[i].ptr);=0A=
-            idx =3D ast2700_ssp_intcmap[i].intc_idx;=0A=
-            aic =3D ASPEED_INTC_GET_CLASS(&a->intc[idx]);=0A=
+            aic =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
             inpin_idx =3D ast2700_ssp_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
             inpin_idx +=3D ast2700_ssp_intcmap[i].ptr[dev];=0A=
-            return qdev_get_gpio_in(DEVICE(&a->intc[idx]), inpin_idx);=0A=
+            return qdev_get_gpio_in(DEVICE(a->intcio), inpin_idx);=0A=
         }=0A=
     }=0A=
 =0A=
@@ -143,11 +140,6 @@ static void aspeed_soc_ast27x0ssp_init(Object *obj)=0A=
 =0A=
     object_initialize_child(obj, "armv7m", &a->armv7m, TYPE_ARMV7M);=0A=
     s->sysclk =3D qdev_init_clock_in(DEVICE(s), "sysclk", NULL, NULL, 0);=
=0A=
-=0A=
-    object_initialize_child(obj, "intc0", &a->intc[0],=0A=
-                            TYPE_ASPEED_2700SSP_INTC);=0A=
-    object_initialize_child(obj, "intc1", &a->intc[1],=0A=
-                            TYPE_ASPEED_2700SSP_INTCIO);=0A=
 }=0A=
 =0A=
 static void aspeed_soc_ast27x0ssp_realize(DeviceState *dev_soc, Error **er=
rp)=0A=
@@ -155,8 +147,8 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState *=
dev_soc, Error **errp)=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0SSP_COPROCESSOR(dev_soc);=
=0A=
     AspeedCoprocessorState *s =3D ASPEED_COPROCESSOR(dev_soc);=0A=
     AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
-    AspeedINTCClass *intc =3D ASPEED_INTC_GET_CLASS(&a->intc[0]);=0A=
-    AspeedINTCClass *intcio =3D ASPEED_INTC_GET_CLASS(&a->intc[1]);=0A=
+    AspeedINTCClass *intcio;=0A=
+    AspeedINTCClass *intc;=0A=
     DeviceState *armv7m;=0A=
     MemoryRegion *mr;=0A=
     g_autofree char *sdram_name =3D NULL;=0A=
@@ -192,6 +184,21 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
         return;=0A=
     }=0A=
 =0A=
+    if (!a->intc) {=0A=
+        error_setg(errp, TYPE_ASPEED27X0SSP_COPROCESSOR=0A=
+                   ": 'intc' link is not set");=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    if (!a->intcio) {=0A=
+        error_setg(errp, TYPE_ASPEED27X0SSP_COPROCESSOR=0A=
+                   ": 'intcio' link is not set");=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    intc =3D ASPEED_INTC_GET_CLASS(a->intc);=0A=
+    intcio =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
+=0A=
     /* AST27X0 SSP Core */=0A=
     armv7m =3D DEVICE(&a->armv7m);=0A=
     qdev_prop_set_uint32(armv7m, "num-irq", 256);=0A=
@@ -257,39 +264,36 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
                                 &a->dram_remap[0]);=0A=
 =0A=
     /* INTC */=0A=
-    if (!sysbus_realize(SYS_BUS_DEVICE(&a->intc[0]), errp)) {=0A=
-        return;=0A=
-    }=0A=
-=0A=
-    aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intc[0]), 0,=0A=
-                    sc->memmap[ASPEED_DEV_INTC]);=0A=
+    mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(a->intc), 0);=0A=
+    memory_region_init_alias(&a->intc_alias, OBJECT(a), "intc.alias", mr, =
0,=0A=
+                             memory_region_size(mr));=0A=
+    memory_region_add_subregion(s->memory, sc->memmap[ASPEED_DEV_INTC],=0A=
+                                &a->intc_alias);=0A=
 =0A=
     /* INTCIO */=0A=
-    if (!sysbus_realize(SYS_BUS_DEVICE(&a->intc[1]), errp)) {=0A=
-        return;=0A=
-    }=0A=
+    mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(a->intcio), 0);=0A=
+    memory_region_init_alias(&a->intcio_alias, OBJECT(a), "intcio.alias", =
mr, 0,=0A=
+                             memory_region_size(mr));=0A=
+    memory_region_add_subregion(s->memory, sc->memmap[ASPEED_DEV_INTCIO],=
=0A=
+                                &a->intcio_alias);=0A=
 =0A=
-    aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intc[1]), 0,=0A=
-                    sc->memmap[ASPEED_DEV_INTCIO]);=0A=
+    /* INTCIO -> INTC */=0A=
+    for (i =3D 0; i < intcio->num_outpin_groups; i++) {=0A=
+        irq =3D qdev_get_gpio_in_named(DEVICE(a->intc),=0A=
+                        intc->inpin_group_names[ASPEED_INTC_ROUTE_SSP], i)=
;=0A=
+        qdev_connect_gpio_out_named(DEVICE(a->intcio),=0A=
+                        intcio->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
+                        i, irq);=0A=
+    }=0A=
 =0A=
     /* INTC -> NVIC160 - NVIC169 */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpin_group=
s;=0A=
-         i++) {=0A=
+    for (i =3D 0; i < intc->num_outpin_groups; i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_ssp_intcmap));=0A=
-        irq =3D qdev_get_gpio_in(DEVICE(&a->armv7m), ast2700_ssp_intcmap[i=
].irq);=0A=
-        qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
+        irq =3D qdev_get_gpio_in(armv7m, ast2700_ssp_intcmap[i].irq);=0A=
+        qdev_connect_gpio_out_named(DEVICE(a->intc),=0A=
                         intc->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
                         i, irq);=0A=
     }=0A=
-    /* INTCIO -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpin_group=
s;=0A=
-         i++) {=0A=
-        irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
-                        intc->inpin_group_names[ASPEED_INTC_ROUTE_SSP], i)=
;=0A=
-        qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
-                        intcio->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
-                        i, irq);=0A=
-    }=0A=
 =0A=
     /* UART */=0A=
     mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(s->uart), 0);=0A=
@@ -324,6 +328,10 @@ static const Property aspeed_27x0_coprocessor_properti=
es[] =3D {=0A=
                      AspeedSMCState *),=0A=
     DEFINE_PROP_LINK("dram", Aspeed27x0CoprocessorState, dram,=0A=
                      TYPE_MEMORY_REGION, MemoryRegion *),=0A=
+    DEFINE_PROP_LINK("intc", Aspeed27x0CoprocessorState, intc,=0A=
+                     TYPE_ASPEED_INTC, AspeedINTCState *),=0A=
+    DEFINE_PROP_LINK("intcio", Aspeed27x0CoprocessorState, intcio,=0A=
+                     TYPE_ASPEED_INTC, AspeedINTCState *),=0A=
 };=0A=
 =0A=
 static void aspeed_soc_ast27x0ssp_class_init(ObjectClass *klass,=0A=
diff --git a/hw/arm/aspeed_ast27x0-tsp.c b/hw/arm/aspeed_ast27x0-tsp.c=0A=
index 552561591a..4a757c601e 100644=0A=
--- a/hw/arm/aspeed_ast27x0-tsp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-tsp.c=0A=
@@ -83,22 +83,21 @@ static const int ast2700_tsp164_intcmap[] =3D {=0A=
 =0A=
 struct nvic_intc_irq_info {=0A=
     int irq;=0A=
-    int intc_idx;=0A=
     int inpin_group_idx;=0A=
     const int *ptr;=0A=
 };=0A=
 =0A=
 static struct nvic_intc_irq_info ast2700_tsp_intcmap[] =3D {=0A=
-    {160, 1, 0, NULL},=0A=
-    {161, 1, 1, NULL},=0A=
-    {162, 1, 2, NULL},=0A=
-    {163, 1, 3, NULL},=0A=
-    {164, 1, 4, ast2700_tsp164_intcmap},=0A=
-    {165, 1, 5, NULL},=0A=
-    {166, 1, 6, NULL},=0A=
-    {167, 1, 7, NULL},=0A=
-    {168, 1, 8, NULL},=0A=
-    {169, 1, 9, NULL},=0A=
+    {160, 0, NULL},=0A=
+    {161, 1, NULL},=0A=
+    {162, 2, NULL},=0A=
+    {163, 3, NULL},=0A=
+    {164, 4, ast2700_tsp164_intcmap},=0A=
+    {165, 5, NULL},=0A=
+    {166, 6, NULL},=0A=
+    {167, 7, NULL},=0A=
+    {168, 8, NULL},=0A=
+    {169, 9, NULL},=0A=
 };=0A=
 =0A=
 static const UnimplementedDeviceConfig aspeed_soc_ast27x0tsp_unimp_devs[] =
=3D {=0A=
@@ -119,17 +118,15 @@ static qemu_irq aspeed_soc_ast27x0tsp_get_irq(AspeedC=
oprocessorState *s,=0A=
     AspeedINTCClass *aic;=0A=
 =0A=
     int inpin_idx;=0A=
-    int idx;=0A=
     int i;=0A=
 =0A=
     for (i =3D 0; i < ARRAY_SIZE(ast2700_tsp_intcmap); i++) {=0A=
         if (sc->irqmap[dev] =3D=3D ast2700_tsp_intcmap[i].irq) {=0A=
             assert(ast2700_tsp_intcmap[i].ptr);=0A=
-            idx =3D ast2700_tsp_intcmap[i].intc_idx;=0A=
-            aic =3D ASPEED_INTC_GET_CLASS(&a->intc[idx]);=0A=
+            aic =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
             inpin_idx =3D ast2700_tsp_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
             inpin_idx +=3D ast2700_tsp_intcmap[i].ptr[dev];=0A=
-            return qdev_get_gpio_in(DEVICE(&a->intc[idx]), inpin_idx);=0A=
+            return qdev_get_gpio_in(DEVICE(a->intcio), inpin_idx);=0A=
         }=0A=
     }=0A=
 =0A=
@@ -143,11 +140,6 @@ static void aspeed_soc_ast27x0tsp_init(Object *obj)=0A=
 =0A=
     object_initialize_child(obj, "armv7m", &a->armv7m, TYPE_ARMV7M);=0A=
     s->sysclk =3D qdev_init_clock_in(DEVICE(s), "sysclk", NULL, NULL, 0);=
=0A=
-=0A=
-    object_initialize_child(obj, "intc0", &a->intc[0],=0A=
-                            TYPE_ASPEED_2700TSP_INTC);=0A=
-    object_initialize_child(obj, "intc1", &a->intc[1],=0A=
-                            TYPE_ASPEED_2700TSP_INTCIO);=0A=
 }=0A=
 =0A=
 static void aspeed_soc_ast27x0tsp_realize(DeviceState *dev_soc, Error **er=
rp)=0A=
@@ -155,8 +147,8 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState *=
dev_soc, Error **errp)=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0TSP_COPROCESSOR(dev_soc);=
=0A=
     AspeedCoprocessorState *s =3D ASPEED_COPROCESSOR(dev_soc);=0A=
     AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
-    AspeedINTCClass *intc =3D ASPEED_INTC_GET_CLASS(&a->intc[0]);=0A=
-    AspeedINTCClass *intcio =3D ASPEED_INTC_GET_CLASS(&a->intc[1]);=0A=
+    AspeedINTCClass *intcio;=0A=
+    AspeedINTCClass *intc;=0A=
     DeviceState *armv7m;=0A=
     MemoryRegion *mr;=0A=
     g_autofree char *sdram_name =3D NULL;=0A=
@@ -192,6 +184,21 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
         return;=0A=
     }=0A=
 =0A=
+    if (!a->intc) {=0A=
+        error_setg(errp, TYPE_ASPEED27X0TSP_COPROCESSOR=0A=
+                   ": 'intc' link is not set");=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    if (!a->intcio) {=0A=
+        error_setg(errp, TYPE_ASPEED27X0TSP_COPROCESSOR=0A=
+                   ": 'intcio' link is not set");=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    intc =3D ASPEED_INTC_GET_CLASS(a->intc);=0A=
+    intcio =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
+=0A=
     /* AST27X0 TSP Core */=0A=
     armv7m =3D DEVICE(&a->armv7m);=0A=
     qdev_prop_set_uint32(armv7m, "num-irq", 256);=0A=
@@ -250,39 +257,36 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
     memory_region_add_subregion(&s->sdram, 0, &a->dram_remap[0]);=0A=
 =0A=
     /* INTC */=0A=
-    if (!sysbus_realize(SYS_BUS_DEVICE(&a->intc[0]), errp)) {=0A=
-        return;=0A=
-    }=0A=
-=0A=
-    aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intc[0]), 0,=0A=
-                    sc->memmap[ASPEED_DEV_INTC]);=0A=
+    mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(a->intc), 0);=0A=
+    memory_region_init_alias(&a->intc_alias, OBJECT(a), "intc.alias", mr, =
0,=0A=
+                             memory_region_size(mr));=0A=
+    memory_region_add_subregion(s->memory, sc->memmap[ASPEED_DEV_INTC],=0A=
+                                &a->intc_alias);=0A=
 =0A=
     /* INTCIO */=0A=
-    if (!sysbus_realize(SYS_BUS_DEVICE(&a->intc[1]), errp)) {=0A=
-        return;=0A=
-    }=0A=
+    mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(a->intcio), 0);=0A=
+    memory_region_init_alias(&a->intcio_alias, OBJECT(a), "intcio.alias", =
mr, 0,=0A=
+                             memory_region_size(mr));=0A=
+    memory_region_add_subregion(s->memory, sc->memmap[ASPEED_DEV_INTCIO],=
=0A=
+                                &a->intcio_alias);=0A=
 =0A=
-    aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intc[1]), 0,=0A=
-                    sc->memmap[ASPEED_DEV_INTCIO]);=0A=
+    /* INTCIO -> INTC */=0A=
+    for (i =3D 0; i < intcio->num_outpin_groups; i++) {=0A=
+        irq =3D qdev_get_gpio_in_named(DEVICE(a->intc),=0A=
+                        intc->inpin_group_names[ASPEED_INTC_ROUTE_TSP], i)=
;=0A=
+        qdev_connect_gpio_out_named(DEVICE(a->intcio),=0A=
+                        intcio->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
+                        i, irq);=0A=
+    }=0A=
 =0A=
     /* INTC -> NVIC160 - NVIC169 */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpin_group=
s;=0A=
-         i++) {=0A=
+    for (i =3D 0; i < intc->num_outpin_groups; i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_tsp_intcmap));=0A=
-        irq =3D qdev_get_gpio_in(DEVICE(&a->armv7m), ast2700_tsp_intcmap[i=
].irq);=0A=
-        qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
+        irq =3D qdev_get_gpio_in(armv7m, ast2700_tsp_intcmap[i].irq);=0A=
+        qdev_connect_gpio_out_named(DEVICE(a->intc),=0A=
                         intc->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
                         i, irq);=0A=
     }=0A=
-    /* INTCIO -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpin_group=
s;=0A=
-         i++) {=0A=
-        irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
-                        intc->inpin_group_names[ASPEED_INTC_ROUTE_TSP], i)=
;=0A=
-        qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
-                        intcio->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
-                        i, irq);=0A=
-    }=0A=
 =0A=
     /* UART */=0A=
     mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(s->uart), 0);=0A=
@@ -317,6 +321,10 @@ static const Property aspeed_27x0_coprocessor_properti=
es[] =3D {=0A=
                      AspeedSMCState *),=0A=
     DEFINE_PROP_LINK("dram", Aspeed27x0CoprocessorState, dram,=0A=
                      TYPE_MEMORY_REGION, MemoryRegion *),=0A=
+    DEFINE_PROP_LINK("intc", Aspeed27x0CoprocessorState, intc,=0A=
+                     TYPE_ASPEED_INTC, AspeedINTCState *),=0A=
+    DEFINE_PROP_LINK("intcio", Aspeed27x0CoprocessorState, intcio,=0A=
+                     TYPE_ASPEED_INTC, AspeedINTCState *),=0A=
 };=0A=
 =0A=
 static void aspeed_soc_ast27x0tsp_class_init(ObjectClass *klass,=0A=
-- =0A=
2.43.0=0A=

