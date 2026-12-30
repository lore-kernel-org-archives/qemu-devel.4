Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76472606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=RKQinq9B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximbK-000620-58; Wed, 30 Dec 2026 00:51:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZX-0004zH-Pw; Wed, 30 Dec 2026 00:50:04 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZV-0005zx-SN; Wed, 30 Dec 2026 00:50:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dWkdECex+pkDVEKadLDHlPEj4ePZ5jpNfyUzOdEeUYKA0k/q7hEGcLJ0Tm7Tg+bmIorRopE7jMO9QS3/Aay4h/6G+38Vlhcy7xYDP293fnKmY3IhplJJAsanRoc1RwOeXPDWX9DvXxnIMSC5kfoUKctQFFkfVMpJwh8HmFBsGylXDy502IwppwB93iOQ+QIW4pLRLdip72ulXwT4cwY9e2e+q2uBuutmWTynKnPqmOzt31cYsuHZz2Uo0PnZyskKHEvoW6xq91052Gaj5+h1gcSnijAkgyWYY5fNhM7S6ufZaD0eCI5fSwUjAQ7MK3NZW1zzHqGHQLa9kukT6/j1Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6j+8W+qGKvxARSAUlR/BYDK+rPwuXMJNEoAkkIWEs2Y=;
 b=Mp+q4LGe7v2bx8NZXgHRp/8NTq/LSk7Ba3NJNRRJq+jptvRyqMhq5Gx/cW8sGpU/NkK7EMTLiPWFgvNG3HOO4DJNIwLckps/XVyNypPGEqUbv/0AvHmTuZ17aEO2LXtc4HT1VkyTPWzrTgO0o0Pw/xTKdL4Row44p0bcWAl995a+lFjszDUhON+CBM761Z//+oP6zQG/glAsov00IIDJnriCoEDUrXMIZ8d3NjOkl4f5B3a/zwL0HFRRdjCmp25OzVkz0Poop8ill7c0tKvHuufZsqoCdT21vHw2wXhuDxZxdMWkhI937uNGR2WyzGO7G6l2oBl38J0gbywFt66yyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6j+8W+qGKvxARSAUlR/BYDK+rPwuXMJNEoAkkIWEs2Y=;
 b=RKQinq9Br+or9Nv7sa5bApMI6YaHAeg8oa0k0Fxy2G0MNrw/30HzGNWue7yO/Fiw0mAX8KXaHktW3PxsENnnPrFwmQvXpAtwA9unAdcTlgs+nW3WXSipEO4l2YEIxnWBUj2r/1lOenAuiEnRVlAHNGsfYJAAHk7n7pIqSkWM7sVVvJOQ0Dym4PZfR5U0+GI+HBozh5kPthWmlRQ3I7msAo+O9bcVSK9DQFlZ9ouVmd4VT1rfITpN8b+Pdo+03z3OHXRjiyYlAVdoWoo3TvrIbD1EHbtu9YrY3e+MqcArMiIFKabHHsunyYzeL8FUjmgscJDTn4KyS/04YeQvx/hVKQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SE3PR06MB8619.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:57 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:57 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 14/27] hw/arm/aspeed_ast27x0-ssp: Connect INT0 to INT127 to
 the SSP
Thread-Topic: [PATCH v1 14/27] hw/arm/aspeed_ast27x0-ssp: Connect INT0 to
 INT127 to the SSP
Thread-Index: AQHdmCGaBT5LwRpHTUOD/DbeOwAXSg==
Date: Wed, 30 Dec 2026 05:49:57 +0000
Message-ID: <20261230054939.2760302-15-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SE3PR06MB8619:EE_
x-ms-publictraffictype: Email
client-request-id: f6aa0146-b514-4664-aa79-c0e1892255c4
request-id: edc32e05-27a9-4f47-86c1-08df6638bc9b
x-ms-office365-filtering-correlation-id: edc32e05-27a9-4f47-86c1-08df6638bc9b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|56012099006|3023799007|38070700021|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: RrKOodSiW68BQLauHHEv+cJX/var7yy+UVLWi2YdRqEPuXED7p48xUFtCGE8h7yoip4WqPFztewPsu0a3ar4dNOmEZsde/W2z9OrXQeMwEXIAWfCpA3E74y94o7yX0wlHaSbgAHurWK95FA+SLIjBAIbJwtF9xCYVikfyKTtVHm/m/Fs1JPB5h/DyNi0ZrNWeYcL+StHjzh0N/EZCCkxacA2nyr62AR+Zeism64Zw0I7MSZHpPcuiR3uBCE9iT6JWvs//10UTOo2dP79bpTLj6WixqRPQwVTKTapnP1If5WhVYXFd74kd4lzjWGbNKKNq6HusgSgpHWsokL8NcPXwLZcCWxqtdgpmIqHD4IUMqlhO0uv9HZ9Ix79ibltVE5HtJmGaSuOBIZvmykYGGkRXxr1I9Z75R31AV/gd8PphLKWdUseJKkRGigu6zNALDtrZle6yAB0jyxfJvcg/CfjD8ZrlABeabVT4NaWCiOaZ6AHj2HsPh8VIr3i8zjaVjktbApF4FVOlvb9+FqDRet5I7rgCVhPtMbQqJgZZ9gRn2z2A2nMmgRLgISvLLIvxPwZDROoRx/qOoblfJke4t7nDRkvTlVelja51SsE7bTE0/7CU8zlztgf/LDUinKN5xe2ICJQ9FBCZTJGYHYj4P/OXdzockpsHCZwwZlBvE67hRBgvxEbMKGPcLyHqdZXwB+hwWVgRqrDH7cxhS7jtVHynCJmslQelXUYwKXPLo0UczI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(56012099006)(3023799007)(38070700021)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?hr05k2/7MrqKs6pV8Vhe0rGiGzu1NItEoy+pPPjIfQxpICDy2Ag6vtmmhX?=
 =?iso-8859-1?Q?75ShmWmshjaQPa9DcCoGaZNSXZbesx2AINOzV7TFpK+MMHruGwPj5pFWKt?=
 =?iso-8859-1?Q?ozcFe3oNRmtTYjwtJYkvfZQ2KouEz7Yt9YINfK6+6O7qwvQ/10g3EIYvK2?=
 =?iso-8859-1?Q?44SgeQoQl6w70dTLaF2fQElNJAJuhu5N7h9H3ckS3lyJg5Ro7E2sz6ct7h?=
 =?iso-8859-1?Q?QVsXXK4R1h6FSHjlS4v42fCA0DJe8H/OR7egK2EiVw1PnBv552/5Dwg5QO?=
 =?iso-8859-1?Q?pzzwRwroDDxSgvOWdXy7tH6aRVr4C0/X+c4FVNcw0G8MIAe9EV9yfydk3q?=
 =?iso-8859-1?Q?eRmDeoyYHH7qnOehy5zU7TpS/6jj+g6BgU/pmKyBlqssubexPczjyfrfAT?=
 =?iso-8859-1?Q?omxaN9yforETz4gjySdNthW9NONucb2qtYqpx0cgwIGSuoyfJFqPyPEArx?=
 =?iso-8859-1?Q?EsGNxX7/L2CJhmc5tF6Wa1j7x1MK301oKh1QVeHr8zvh59bQADvh1nEKX2?=
 =?iso-8859-1?Q?Wg76it3znUUUR7FDQX4wdcu7xTvuuNwTdeNWqo6NQoZ+hyzH/M1YfWKW1w?=
 =?iso-8859-1?Q?mehc2ICx+aLoFDDAZDTQelXDfbgtczEOFLjtsUDFN/ttzmp2pCiXmS8g22?=
 =?iso-8859-1?Q?4gMxYFjDqAKthqMmRz45F9D7mgP/IKDQGArrNxgFAmRIu7SqnKJUD9dmRt?=
 =?iso-8859-1?Q?GFQMG3icJXLlxj4KFyMyrSirtoUnqJvg4jdth973hoUmLZMR6b0y5VALpj?=
 =?iso-8859-1?Q?C4GYHc7VgHzpStBpJoOD5VgivjmIj4VYhovleRvcMmkBVPl8Ot8+ozqdns?=
 =?iso-8859-1?Q?VqgWZvbXCfmpiwK/MsIFa6b8c+PkpZxEBwAMeXl8qYg33VX3+Ru2bvVsvw?=
 =?iso-8859-1?Q?YQTGcDa3SSsq0g0JIMppH+BQSQX+z3TYo4Q2gJOr+6wFgkD9skTeiTJ4gR?=
 =?iso-8859-1?Q?V8k/tCj5ayQLlsTuKksbKygEEwlYmPRDXkc6AQyINc/Jme6k5rTmbH+s8L?=
 =?iso-8859-1?Q?oqkltv0SkvOrwaVQZr/GRm+4uGA2m8KXpptOu1kGV4k1BlhaPt/mVtmv+D?=
 =?iso-8859-1?Q?MxITfo1XbXDMVnSd3dPCRr2gxXK1LCclm6mZStCTV8tphAco9sAvR9CGgE?=
 =?iso-8859-1?Q?b+Lw4ICxGo9F0OftRh0xoqBYdul0DQb3+3ktVh+xY9x3HCpJEMK/qh9Mm3?=
 =?iso-8859-1?Q?44QlWSW3EhjK+/9K2IR/dgajcKjAeVBkvJF+2x6DSdxYG6ws0xX+ipHBhJ?=
 =?iso-8859-1?Q?NxCK89EqCwjISVi0Q5S7NBVBokOeNQ2NgcJ1Gr0NCNDKq2xy5X+dkwWczv?=
 =?iso-8859-1?Q?gA13EkqAHjS86mqK1He+9+Kys3wzF4eRvyqXjJw5MpK5rNXMrq3R3VCIDD?=
 =?iso-8859-1?Q?RuToVxj0MrbYZ9OU0Kjoe10u3Ho54empqy2ruXQGKVFDDf5LndjymzQAso?=
 =?iso-8859-1?Q?q9PqbXCSmJlQsh5u1iGz1oasI4BUP7bnybmw0gruFoP/NMGVRXUuQxfCfQ?=
 =?iso-8859-1?Q?9JdcekbbGWYIbkigltHSN9KexhnB+bZEK7r0L0rFHyrMwZi25RF9H6BpCX?=
 =?iso-8859-1?Q?wMAHEx++3/gurJgBGFAW6Xwf4AUimLlCRNufRmIw+z5vQfhhLaZfKUUDqi?=
 =?iso-8859-1?Q?VxDbjtVQDkn8mF5WUUvbS0u1bL2Cw2/Jb0L1OOa2r2GviS5CJO+oNkZosl?=
 =?iso-8859-1?Q?n0u/VZvs5No/6PVOTVOn03r8dbyUOw1/A0I8fEBxqeT1D23eiaeKcRnPEl?=
 =?iso-8859-1?Q?pIqDh+xiiDQ+ij/MzlZRsqICXnLZKXear49tY+ZobK0RbEwhtvVOuO8fWM?=
 =?iso-8859-1?Q?eS0P50+Vbg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edc32e05-27a9-4f47-86c1-08df6638bc9b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:57.8398 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jRwbt0XVxp2mDeEVSOWMV63F68ozonIrfCaLw9W4KgP5cssoF2ndemQzuhYxqFwrlASjVYhoF1+I9kD1ccAybmN7cgjIfvSfALn+SuqvWHU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB8619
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

Connect the "ssp-int-out" output pins of INTC to the NVIC of the SSP. The=
=0A=
SSP gets INT0 to INT127 when its firmware sets the route registers.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast27x0-ssp.c | 8 ++++++++=0A=
 1 file changed, 8 insertions(+)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c=0A=
index d6c36e325b..faf6588c8c 100644=0A=
--- a/hw/arm/aspeed_ast27x0-ssp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-ssp.c=0A=
@@ -286,6 +286,14 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
                         i, irq);=0A=
     }=0A=
 =0A=
+    /* INTC -> NVIC0 - NVIC127 */=0A=
+    for (i =3D 0; i < intc->num_outpins; i++) {=0A=
+        irq =3D qdev_get_gpio_in(armv7m, i);=0A=
+        qdev_connect_gpio_out_named(DEVICE(a->intc),=0A=
+                                    intc->outpin_names[ASPEED_INTC_ROUTE_S=
SP],=0A=
+                                    i, irq);=0A=
+    }=0A=
+=0A=
     /* INTC -> NVIC160 - NVIC169 */=0A=
     for (i =3D 0; i < intc->num_outpin_groups; i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_ssp_intcmap));=0A=
-- =0A=
2.43.0=0A=

