Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F10C606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=EomRg3+J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximbP-0006F8-PF; Wed, 30 Dec 2026 00:52:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZc-00052C-E5; Wed, 30 Dec 2026 00:50:09 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZa-0006yP-TE; Wed, 30 Dec 2026 00:50:08 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A0EJUJnACB/d2SnMzUNXlvovcRLgG+il7uaqHWu1Sz3qDKDrwlnEZk32gEfHO3DI1w3cLlPRbb9XhHe7dRKOteypiqdEZIxYWMFawHZLq6kfJtnHCKsVgvk26ICTq46mgIMWqoE6DckW+qi/AC3gbhlKMWJPX86nDEkqC9KUvNIi6Uu1ipP8rWrr4OCmz57O4TuHhbIsdLrzxjA1kEvOSg+V8MkKCjiasKonUtX6WXYu7RozX1RFRr0TYzE8JuaJFJB3JGFnjvbfQVR4uYx8DBqaubSNLBC22o4BR0EXmwZWU3kZFu5O1uv3L85yog8/2abwFwScAeXzeeBXgCiNIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9pBPUdwyyn3QeoH6JbzYcf3D8Q28evaAOuydrlS7OqQ=;
 b=IyqHM7ua8aC+ahtECbOmLpaEAXL5GqzSHBihcE7GWlWhEa5oK5f70luX8pIZBUbO03GpTEcFuDyU8NXL8TVtcgK4ED81YPkHUncdzQmYOsh0RTBTK7hVRG5ieyF14tI6old1TSTlBS1uUSSG7rolZ6IMISxFYaO0XeJJORXu9IxA03iK6sultjRSLQ8GQ84CFfAPUaJWFaoWx279KjnhoScOz6xJp3gSTo6y6pequ6Cy/Mn7/D6Ji4mybgel1uFa2+89TS6T2vebQsHgszA5zd9dJaxX9SPBh1wnIWzRatf3vWeqgufKilDJ2O3C1F9dcKeYlXFwa1lD4n1aUPuNqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9pBPUdwyyn3QeoH6JbzYcf3D8Q28evaAOuydrlS7OqQ=;
 b=EomRg3+JoVSuD6je32q7a1WpkURyaFnnT/RSVWBJdW2L5Yb/XXrZTmo0XR3v5SPR55u4jGRv7aDY0YpPMRPzGQIw+iNgp6SZ077lAT876vjczJ5ZcNcglTP4mBuQWDaN7NbMRhde3d3ZzC53Fw4zXi0C8QQCIemOvbyYdH/Hej0MEhthaeOeaYSb0uUR1+zmLfMDTkuTMS30Urc+C3qrHj6um99WLO/uUxzrrrC2U0S7++Ed9dKt1ULaL0o6yJ7jUctUk9GeuOciUHOR61pMD+09p0Umxb4ZZLSfQIWjFL7Lkxvc6XYDey6/3xqHTjp5viZfZpphOcg5LhooELPEkg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KL1PR06MB6792.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:00 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:00 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 16/27] hw/arm/aspeed_ast27x0-tsp: Connect INT0 to INT127 to
 the TSP
Thread-Topic: [PATCH v1 16/27] hw/arm/aspeed_ast27x0-tsp: Connect INT0 to
 INT127 to the TSP
Thread-Index: AQHdmCGbK3mkgkdogUGGlknAeowGaA==
Date: Wed, 30 Dec 2026 05:50:00 +0000
Message-ID: <20261230054939.2760302-17-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KL1PR06MB6792:EE_
x-ms-publictraffictype: Email
client-request-id: 3b1a5e08-e7f1-4006-bae4-e72a40808295
request-id: 56d6131d-9a7b-4f08-a19a-08df6638be31
x-ms-office365-filtering-correlation-id: 56d6131d-9a7b-4f08-a19a-08df6638be31
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|56012099006|3023799007;
x-microsoft-antispam-message-info: 7khSb2tHdeUyUTTDplg2JyhBou+f4gUbkYAe9Bb33tV63Oa6W0PaRpQaMnCz0khfvig7KEkWMOBOESKckGLflaBxub/NNOjXP+Qc59QVNhOUyg6bc8JgUHG4Xrf07LlmQsjI5DkMcNDvvWuWY16JragwIrn+PF6RaF/BfZwboQMLzcn9w8ZKUo4ET4gp9eG9tQQR0dNQd0n6y3vgJZq179JXLOlKcCWU5s8qXrtV7v3VDSIRvti4Ws3rbwHIZJNmP9Er5EA/IynKNRgDJXewiIiwgyNscD0qwZjMcnHqHr9U3OgPKZSzx2J2kLjpXPHfzMYFqbof70DBBqowkvsJY5I9xs6OhXcMFnqOaIqSsgN4vx/hqbPtal25asfjByzstTj1IdTBnKu9rSUa8YjTgtMrzhgeq6FgR3GLbn+IyXfoPnABjG9YFlc6gMG7z9wkJIO4RlhKugUWm8hLCQBdUbJZax6zLUaRFJAubh5W7SaVZcGJOPt8zvg4U9eXENlGfkU//EAVc9AdJ25a+oGACTiWe25SGzeULDU64kpq5h4hq1i80Xc4Cjn7vaGXpmxUsGS2k4DW0TNre8GCctI3HP1d7AtEEVY8KtMKB+m5puQ/Zy2gpVIuYNTjtBdzLkrtFhzHiuCBiFhcixxyNdTIrbNwQceL7z4KWFhgX4soglN5Iae0Aqt2PV5I9Tk8+XdQ5KLiQbHB4qleWmnTisAp8AI+j3PeoBmNyDqzOnBRDjo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?HVB7NxTZrNCBwh2wAyKw0vjUvA6nTEoQPNJevSQDJi3LW2yLG1381HTugl?=
 =?iso-8859-1?Q?ZhyInSFk/T/yiZp7PHA7ti/RPAXss2l7Q8cMK/ym2y3xaQTCAOOTgOzCvv?=
 =?iso-8859-1?Q?eB26tf/Wz6DuWjDEfbotAZNDwjv43493Bk1hEzzB+2Y0CwplITCC9vxoJf?=
 =?iso-8859-1?Q?sE6+hq+t0B20owh/3QhHMPqsILkWSLBuI3RUTp7c0i0MfZyyG6KERG8bjm?=
 =?iso-8859-1?Q?RkCz4wKZEvjVcF13MwVTqdrqTrzKlZEnUCM77qeKZvHhxz/8XqwOM0HT6u?=
 =?iso-8859-1?Q?jmnNkrNNEuZi/MXFU7zJTMfsm4vPq62O/XVXKCmw0nqi7Cvg0a/8xpgvjs?=
 =?iso-8859-1?Q?nHA9DbXxRxIbgM6petlSIptWzvEPF1C2+4JZu7MZwmZ6/NKtmbmJycndC4?=
 =?iso-8859-1?Q?9Gd4c0503tgxiZsik3J/13doMk2GaKxNTF9rUDYyr4GuV9CSeP4HZhCs9P?=
 =?iso-8859-1?Q?LpksUQ7cs2kmPCW9+xRhilfbCXfHi35Z06bs+1Wg2b+QDxA7tYBdY88CXO?=
 =?iso-8859-1?Q?rTyYs1teiE0vxYGKInajQNW14gD1VHqJRrhbuRjSjGr0wm5yXi7DZB92j1?=
 =?iso-8859-1?Q?TTkxJziJJXbcc2m+Iq8QPzBuE4KZex0G+nXWDJoaz4Yb2JrKilcnnDh+AA?=
 =?iso-8859-1?Q?t9pOQY+oIvmZNJoFl7ZFuaXZFA8YsZ2nN5k49gy/LernYi1MBnBepLQZeQ?=
 =?iso-8859-1?Q?jACYO6bcSUJEwtLs9nIg5NYukqbhadxBcGy2XJEACpz60I5ZG2eItOxJo2?=
 =?iso-8859-1?Q?w8PxGncA2a9gr/XhuAFtHMM7oMyM2X12wYN7tZa/QcoQ2NGDC+kVXprWK/?=
 =?iso-8859-1?Q?9SILW1dCW0Ci/Z/EIcZpezsALH+CtjFJGmO4KEhBL9Yp0QWfL4zLCHnboN?=
 =?iso-8859-1?Q?yUsN1LQYIJUDkn/5POp8ZoIdKlEvewtxLzq5SH1Eea2ZMvzv1hh9ani7Yz?=
 =?iso-8859-1?Q?QIiRDkEWu+nG2THh6M82U3G15gerr32tcNT7nNUKmU3b8t0wZ66xSQ7RH9?=
 =?iso-8859-1?Q?ZbuZmSBQI8X+y7DrCyYvXbxK8wjFau3wKLPweS/EjwyXQH9gDCbkveg3Wf?=
 =?iso-8859-1?Q?567iC94YoWPL4SDzLBeAaiRFCPolSSy1RDc5MA2PasHBYvIF23/e8TpdG5?=
 =?iso-8859-1?Q?Dk5nax7MX/nWuOpnVETbX/JVisKWVlrdc3ZWL+SyKoy9sb9UBtOiFSTiEZ?=
 =?iso-8859-1?Q?ETNdo73Y74JWYUofiRuBVJVcfr5cfvH0+9dtr4lVVm2p+kycA1x2HFcdFi?=
 =?iso-8859-1?Q?Nh+wgqa29R6EvIvFHg8CvPV1YvzXOu6jF0h/k4WxHcHZs0jp11quXTEbUQ?=
 =?iso-8859-1?Q?AOC6RMSwk6NqnMTxxYlhVo2hzqmOW/MmpKgdyDlLIKffVtX60BTdIVUSqN?=
 =?iso-8859-1?Q?nxdadamwUkGef6im6ZqAjMoieKqR2cE80YOD5Z3ZifQL5WWLp7Kejp01Dl?=
 =?iso-8859-1?Q?ChyiAwV0cTXmDU1AsJjT2bG1q4EigFg01sLha1nITkbe85NqO5h6fhMT3F?=
 =?iso-8859-1?Q?NclyDnhUzfADX8lR9kggbmB/IiBlYQmwYOdUpfiNv2WihB8JkcX6AZaRqL?=
 =?iso-8859-1?Q?A+PXVLc2Schn7HzEPn4y1jN+s8ZfmBOHq19e4YV1NMP8mI+O0LLMNyr2rR?=
 =?iso-8859-1?Q?JB6ilNw2fUSff6FybVsq39eKJCE4x9YA6wrD7UNQh9l9bE1Ioci9EBtj+9?=
 =?iso-8859-1?Q?CbYi1l0Mw8hkTwpvwVwTTNOvRDwOVyIybH9352D8sXn/2OKTarxsYAsEbi?=
 =?iso-8859-1?Q?oCkJtnii1+yQnP9pMnPhxH5rXRAqO0D9q3/+6XerxXjTAKEArWtzElghWV?=
 =?iso-8859-1?Q?hxUNQOhyQQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56d6131d-9a7b-4f08-a19a-08df6638be31
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:00.4608 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yTdu7focHa2gcn2/uejn7AtkdXZqBmy+qjMRmSeXN5/edrZcefEgkgRZes8eVWSVuqRNXhOgwjNFNtsemV1ABlKiNJTuRiYPBbtGSTKmvsY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6792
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Connect the "tsp-int-out" output pins of INTC to the NVIC of the TSP. The=
=0A=
TSP gets INT0 to INT127 when its firmware sets the route registers.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast27x0-tsp.c | 8 ++++++++=0A=
 1 file changed, 8 insertions(+)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast27x0-tsp.c b/hw/arm/aspeed_ast27x0-tsp.c=0A=
index 4a757c601e..52dc87ca05 100644=0A=
--- a/hw/arm/aspeed_ast27x0-tsp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-tsp.c=0A=
@@ -279,6 +279,14 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
                         i, irq);=0A=
     }=0A=
 =0A=
+    /* INTC -> NVIC0 - NVIC127 */=0A=
+    for (i =3D 0; i < intc->num_outpins; i++) {=0A=
+        irq =3D qdev_get_gpio_in(armv7m, i);=0A=
+        qdev_connect_gpio_out_named(DEVICE(a->intc),=0A=
+                                    intc->outpin_names[ASPEED_INTC_ROUTE_T=
SP],=0A=
+                                    i, irq);=0A=
+    }=0A=
+=0A=
     /* INTC -> NVIC160 - NVIC169 */=0A=
     for (i =3D 0; i < intc->num_outpin_groups; i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_tsp_intcmap));=0A=
-- =0A=
2.43.0=0A=

