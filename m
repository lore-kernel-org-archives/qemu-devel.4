Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B0D606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=SBpbc1XR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcJ-00088q-3I; Wed, 30 Dec 2026 00:52:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZh-00052y-MR; Wed, 30 Dec 2026 00:50:14 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZf-0007tE-D3; Wed, 30 Dec 2026 00:50:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=azaGin6YHKyS16JkrdAQiB+hMH09njhHQbZxHrADgkAp2skpbE+V32t0BEY+XwWXinxYdf5O8q0PFNWOEUU35HVdqhJ9xeFJVn/OM9Gr0SaZP17wa7kRBQAjEYjoF5w92uO1b2qoFGB78Jy4Ey4tzTUdzudOFvRu1TAewf0eK2TiRSRdvXL/A6rm+M+bJjZ8WmzcTI+KsxpIcCtgxj4dDVtBkZPMUR2gId01o/MVindI84j8EkX69fG2LY0AXDofRPT4ZbxKZDXpTZF9/zeW/r/VfAltYTVc4zoQQhAMNiudDmzC7sraumvcWrFeV36lk/f6Df8Fn1mdAp9c4RZoPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DJt5u3Ec13LRYb+SPhhPUgUEEyr0cvolO2UeDT3qtkk=;
 b=Riz0PoPYgS2uFjPg00SxPKB+PWvij0pvEtysZN1m3Y++C9Pn5sAvm//3ynlN5N66QKsmHE9eTRb9j/R/vOnjf7Xu8NO/D1Rc1/tIFZ3RUBFbkRtNg3NLhhq4AW8ia4fehkw4zYEOmfoSmkYp8reGB2fyK585glK/7dvLRBsOof+Is/xFRcGAcN8V0+JEkrlykUfdn32pqo5m3Z28ZYQdfGC7r9B0S5yT/VFGrJOZb7Uqh4e7VfmvQnFaBAHEJf7/wijCrPHM1H6LXNkumChzDHSTtTH8025HEyEFgGXJatakzjK8JSiVd2mivZICLlE7AIW8xWLOMMKe1qCmFUaiyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DJt5u3Ec13LRYb+SPhhPUgUEEyr0cvolO2UeDT3qtkk=;
 b=SBpbc1XRcmgY+Xp3v1tz5+/7BN1qYbC72gLQ4mryLJLQJIRALIg3JwSOTTWp0czl47qsBhSyRzK2b1Aj9hezeCDWThhu4Ty1+dZ4bQUQb1CWrIH6ArAstViCvM5unMyS3WS+KgtLnODK0zD9Vt9QyWKD8MM5XN3aKS8is02EeucSKMqL6VmyEthYhkTTKZP785aylMWLSYQTmMFQ/0N0aKRSKr4aK1qSXFrwxbZylWPhCT+GZy0I1879IqBqegNCxbr7lDimz2YlHUXKAwaGXeQrXi4kLXHvXN7wX1PL95+l39BuQ7+dkb6Xw0oxKOGUiawtVj8UtZ+btHPxW24mPw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB6641.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:05 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:05 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 20/27] hw/arm/aspeed_ast27x0-tsp: Share all the UARTs with
 the TSP
Thread-Topic: [PATCH v1 20/27] hw/arm/aspeed_ast27x0-tsp: Share all the UARTs
 with the TSP
Thread-Index: AQHdmCGeiMi8K+2pnUaPSPAeu8jEGw==
Date: Wed, 30 Dec 2026 05:50:05 +0000
Message-ID: <20261230054939.2760302-21-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB6641:EE_
x-ms-publictraffictype: Email
client-request-id: dd4478b3-1ae4-4a50-ab0d-9f2f03209f0a
request-id: 087e116e-0576-4d16-f235-08df6638c127
x-ms-office365-filtering-correlation-id: 087e116e-0576-4d16-f235-08df6638c127
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|56012099006;
x-microsoft-antispam-message-info: CjqpstRYwBSgOuEt8Nnrfwtob2Xr8JaHFfoFvY8A0ZlRLREzAQ3zB6t7AB8hrz9UrzVmWUxH1r9gGFdxLx4nRuC3rwAyDY58zya18Jxw8KxW7tmbUlCU3LgViM3SeeAR8hBozPLhy81toOASuQTvExhxQzjqb08ayq6ndvMLiDMZ3XcvVP9tW3CFUipuar2TU2QNBnvrLJpyHaHtLszSIHQBPEA0VL6QN5KIfjDhwmqkf+mTN5YlRhe9xV74tZt13YGtEzhbyLEmILndos4lLc2eE4vCdSM5r4n5NMgSnQ+Nz1uup9YfWbuIk5NhcBxKOGPE2viRfFg6YbyWH4jgUbuJv08E60z+YFFU0xv9+2SOmS1BnqwkZt+nU10m5KNBtb3b2q0xQdp88gq1HKUEJCTN2pRsI+JAAoMn6A7hTwzM6be8dwlUVApJidLOCV/h8cvoVAe77j4Pvy4SBeg0Vb/0bVtE+4e9aGzhzyp70oVzI+FZOx8m125r0q/DjH8ueWGJQz2W6VneximvubH186+QaYQPi3zuGETMBmEEUmRFeR1+nI6ikBnutv5omjj1ZCIspsYDUxroZHrMMEg2jUMVCZSW2hHqLFnxBhuvNtL1FIfpRjOcBEgFidcdcUnpDpBwh3+vytSN0RMBNmIp6u6vItdZrTN4TKDdLEYzB21MGDBWp9MDpbX5yf+vsjbjnwXOSwH38fIPV1MpGyV6SAWMrFz+2XcM8EFVWq+z8ek=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?1J1tDDb954gtXaflITFcXKHOeZ/SwB81SSAkh7l2eW1/1gzeiL88IM6ZjL?=
 =?iso-8859-1?Q?g6Ovpqt9UyFtvN8fzzRim75mK8h/M6vyvwsxxK10SbPd064xFEFjLYpCEC?=
 =?iso-8859-1?Q?b90+pHEdmRLU2h1p5jqx9csiq8QRP5TfwdSlULAmj7sP7tG1LFj8PSQpNy?=
 =?iso-8859-1?Q?6QhuOzoblaBgpDXAUftG7wo+G6jbzZO0NwMYMPWOfPRyza4lcc7n9WEDuy?=
 =?iso-8859-1?Q?kOVNO1D0rnGJcTsvu9AElI4zuIEzrudRM1wfraIwJSPAQbX/tvbfwNhYdC?=
 =?iso-8859-1?Q?g8xOjQpcvjszjdLm71BmMekskNbGYkxO8nxdGaK5nnpaw4aI0Jnsj0sUvk?=
 =?iso-8859-1?Q?yeEUua942Nnens4ytmJ+XEkCIn0inLBJWMxQuf8ea7DhF0eIP3NvlXAGtg?=
 =?iso-8859-1?Q?OdXfV08UX151nyHc2eJOe0XpV7joaWKQjTxYu6NXsLOgEFJankJ8/NxcXl?=
 =?iso-8859-1?Q?NOqiWeBA8OqVt5EtOv2TYlenajYCks3/fT7uDdo8/yWgh5WptVEUZmi7Jb?=
 =?iso-8859-1?Q?EV1OcaqTigs2aPZ4YCvE6Wlmv3ybSFVCcPpaSDCiCc0Glo2S/9uxnt+gGz?=
 =?iso-8859-1?Q?EmQ5X0Bo8mcN5NYLc4WwWz35k4wnI2kHrZ/cNfqT7zUiGL7QTCsaPawtkX?=
 =?iso-8859-1?Q?X9aYGb204IroEDCvgGZBMW+0J8vx/6NgKGPvdRbth8S3wgGnvZKYvc7khK?=
 =?iso-8859-1?Q?ee9qvK+FJzbIO6xppi6+OHe5m8Loy6T/SN0WjIUko7efuoHgPE8RCy/7of?=
 =?iso-8859-1?Q?EIIuFix11FNarEzFkraAz1cEjxBqzLWb3mi48barbmic75yr4GRAky2qrE?=
 =?iso-8859-1?Q?xYQu1Y0PovdM1WQzvJezBwaktdVjWVLFtucYpVoKBPUKh2161a1dqumBr9?=
 =?iso-8859-1?Q?WR5X7lCKSTzWn3UQT7l88a6yNWKIDxTWI9yc8DOGMTP6Ve+jon7fQT4PWE?=
 =?iso-8859-1?Q?hZme82MQVBistHy5MwzbzAy9cX/ozbsJaQ3ByjZW64MAX7WKuhvvFcygSI?=
 =?iso-8859-1?Q?WDN7RT2eJHJ/k7tMGixCgqnRO8kqiYwf6IktxDffEt0fFtGp3LjvU04ZUo?=
 =?iso-8859-1?Q?NuM0WrG1cXU6sIDb3MlQ3FlmwAhC8d+TxYnKWMzmUt8pPbzZOCwnGZ0EoD?=
 =?iso-8859-1?Q?4hZoimP31NYw92wQVc0e2HRGyxTgSPHRH4OhgTUH4dMpKFPXMaHRzbGJhJ?=
 =?iso-8859-1?Q?btAAQfu7Hu/0+lpU25r4BCc6oXmsNcuUp5BPwtxzDFDR9hK1MOgDOmsWYk?=
 =?iso-8859-1?Q?KlRn2twAp9MN6FEQLstEpTEaid1GAHi18IiQl5IFJGGI9M7QmAck145WgV?=
 =?iso-8859-1?Q?Sr1dDKkxQNgIrnxRfensc+zJosXdlg2JREKGS4le9cT8kOZT5SprA/CAdi?=
 =?iso-8859-1?Q?tTg0koFSfZpaCvjMk+XrI0U4U5nDbODfwXtjebrWrrdelnq//oMOOyxTqC?=
 =?iso-8859-1?Q?oDTs6sVsvO+QYZTEPMeI6HE8eFPFK7wWK/v10Oo2kzOIofNGbdtNzCMSAU?=
 =?iso-8859-1?Q?gcXkT82bS4aJ2eV4/+MsX23nCFv8aRa0i4uwVa4/unoIMWbo7OnxTAV5SO?=
 =?iso-8859-1?Q?K4z1ZX52V+/yd/YokPJUpHElJhaDvdnpSYpLHBsrBOS1awzVeEu3xjc0Tv?=
 =?iso-8859-1?Q?1K9EczS0tcqpIxjuwi+ehjefQ6jmD+hMjKRN4baChfQ1g4gO64ZpS83MiM?=
 =?iso-8859-1?Q?FKQg6Pr8SB8xQy9bCoIVBXDTLpkjZ/JRpkH8N6XX7NirwWrXKcFKSnFmqv?=
 =?iso-8859-1?Q?glv1kN/niY4VxZ3rFT0Y16DtpQdxaP5JyW0RVleGrXvoIi3decCOAZiuX+?=
 =?iso-8859-1?Q?2FAHMT+vSA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 087e116e-0576-4d16-f235-08df6638c127
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:05.4558 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dJV1niFFzcPkB2TGOdinNUXoZyCGnONuA3cH0vi81JZvskTSIkeaXhJrUPbgonAJiKZzHUeH3mTgrvmWXMgq1egeqbEFqfAJsWHIkXvvXGE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6641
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2700 has 13 UARTs, UART0 to UART12. The PSP, SSP and TSP share them.=
=0A=
=0A=
But the TSP only has UART7, so its firmware cannot use another UART.=0A=
=0A=
Add an alias of each UART of the PSP to the TSP memory. The interrupts do=
=0A=
not need a change. The TSP firmware sets the route registers for the UARTs=
=0A=
that it uses.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast27x0-fc.c  | 12 ++++++---=0A=
 hw/arm/aspeed_ast27x0-tsp.c | 49 +++++++++++++++++++++++++++++++++----=0A=
 2 files changed, 52 insertions(+), 9 deletions(-)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast27x0-fc.c b/hw/arm/aspeed_ast27x0-fc.c=0A=
index ca9e82cd50..5fe541b839 100644=0A=
--- a/hw/arm/aspeed_ast27x0-fc.c=0A=
+++ b/hw/arm/aspeed_ast27x0-fc.c=0A=
@@ -186,6 +186,8 @@ static bool ast2700fc_ssp_init(Ast2700FCState *s, Aspee=
dSoCState *psp,=0A=
 static bool ast2700fc_tsp_init(Ast2700FCState *s, AspeedSoCState *psp,=0A=
                                Error **errp)=0A=
 {=0A=
+    int i;=0A=
+=0A=
     s->tsp_sysclk =3D clock_new(OBJECT(s), "TSP_SYSCLK");=0A=
     clock_set_hz(s->tsp_sysclk, 200000000ULL);=0A=
 =0A=
@@ -198,10 +200,6 @@ static bool ast2700fc_tsp_init(Ast2700FCState *s, Aspe=
edSoCState *psp,=0A=
     object_property_set_link(OBJECT(&s->tsp), "memory",=0A=
                              OBJECT(&s->tsp_memory), &error_abort);=0A=
 =0A=
-    object_property_set_link(OBJECT(&s->tsp), "uart",=0A=
-                             OBJECT(&psp->uart[7]), &error_abort);=0A=
-    object_property_set_int(OBJECT(&s->tsp), "uart-dev", ASPEED_DEV_UART7,=
=0A=
-                            &error_abort);=0A=
     object_property_set_link(OBJECT(&s->tsp), "sram",=0A=
                              OBJECT(&psp->sram), &error_abort);=0A=
     object_property_set_link(OBJECT(&s->tsp), "dram",=0A=
@@ -216,6 +214,12 @@ static bool ast2700fc_tsp_init(Ast2700FCState *s, Aspe=
edSoCState *psp,=0A=
                              OBJECT(&s->ca35.intc[0]), &error_abort);=0A=
     object_property_set_link(OBJECT(&s->tsp), "intcio",=0A=
                              OBJECT(&s->ca35.intc[1]), &error_abort);=0A=
+    for (i =3D 0; i < ASPEED_UARTS_NUM; i++) {=0A=
+        g_autofree char *name =3D g_strdup_printf("uart%d", i);=0A=
+=0A=
+        object_property_set_link(OBJECT(&s->tsp), name,=0A=
+                                 OBJECT(&psp->uart[i]), &error_abort);=0A=
+    }=0A=
     if (!qdev_realize(DEVICE(&s->tsp), NULL, errp)) {=0A=
         return false;=0A=
     }=0A=
diff --git a/hw/arm/aspeed_ast27x0-tsp.c b/hw/arm/aspeed_ast27x0-tsp.c=0A=
index 115484dfcf..81fdbef5fe 100644=0A=
--- a/hw/arm/aspeed_ast27x0-tsp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-tsp.c=0A=
@@ -126,6 +126,14 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     intc =3D ASPEED_INTC_GET_CLASS(a->intc);=0A=
     intcio =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
 =0A=
+    for (i =3D 0; i < ASPEED_UARTS_NUM; i++) {=0A=
+        if (!a->uart[i]) {=0A=
+            error_setg(errp, TYPE_ASPEED27X0TSP_COPROCESSOR=0A=
+                       ": 'uart%d' link is not set", i);=0A=
+            return;=0A=
+        }=0A=
+    }=0A=
+=0A=
     /* AST27X0 TSP Core */=0A=
     armv7m =3D DEVICE(&a->armv7m);=0A=
     qdev_prop_set_uint32(armv7m, "num-irq", 256);=0A=
@@ -223,11 +231,16 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
     }=0A=
 =0A=
     /* UART */=0A=
-    mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(s->uart), 0);=0A=
-    memory_region_init_alias(&s->uart_alias, OBJECT(s), "uart.alias", mr, =
0,=0A=
-                             memory_region_size(mr));=0A=
-    memory_region_add_subregion(s->memory, sc->memmap[s->uart_dev],=0A=
-                                &s->uart_alias);=0A=
+    for (i =3D 0; i < ASPEED_UARTS_NUM; i++) {=0A=
+        g_autofree char *name =3D g_strdup_printf("uart%d.alias", i);=0A=
+=0A=
+        mr =3D sysbus_mmio_get_region(SYS_BUS_DEVICE(a->uart[i]), 0);=0A=
+        memory_region_init_alias(&a->uart_alias[i], OBJECT(a), name,=0A=
+                                 mr, 0, memory_region_size(mr));=0A=
+        memory_region_add_subregion(s->memory,=0A=
+                                    sc->memmap[ASPEED_DEV_UART0 + i],=0A=
+                                    &a->uart_alias[i]);=0A=
+    }=0A=
 =0A=
     /* FMC */=0A=
     memory_region_init_alias(&a->fmc_alias, OBJECT(a), "fmc.alias",=0A=
@@ -253,6 +266,32 @@ static const Property aspeed_27x0_coprocessor_properti=
es[] =3D {=0A=
                      TYPE_ASPEED_INTC, AspeedINTCState *),=0A=
     DEFINE_PROP_LINK("intcio", Aspeed27x0CoprocessorState, intcio,=0A=
                      TYPE_ASPEED_INTC, AspeedINTCState *),=0A=
+    DEFINE_PROP_LINK("uart0", Aspeed27x0CoprocessorState, uart[0],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart1", Aspeed27x0CoprocessorState, uart[1],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart2", Aspeed27x0CoprocessorState, uart[2],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart3", Aspeed27x0CoprocessorState, uart[3],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart4", Aspeed27x0CoprocessorState, uart[4],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart5", Aspeed27x0CoprocessorState, uart[5],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart6", Aspeed27x0CoprocessorState, uart[6],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart7", Aspeed27x0CoprocessorState, uart[7],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart8", Aspeed27x0CoprocessorState, uart[8],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart9", Aspeed27x0CoprocessorState, uart[9],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart10", Aspeed27x0CoprocessorState, uart[10],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart11", Aspeed27x0CoprocessorState, uart[11],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
+    DEFINE_PROP_LINK("uart12", Aspeed27x0CoprocessorState, uart[12],=0A=
+                     TYPE_SERIAL_MM, SerialMM *),=0A=
 };=0A=
 =0A=
 static void aspeed_soc_ast27x0tsp_class_init(ObjectClass *klass,=0A=
-- =0A=
2.43.0=0A=

