Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B637E606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=OPOLK+WO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximae-0005VQ-Sw; Wed, 30 Dec 2026 00:51:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZQ-0004vB-TO; Wed, 30 Dec 2026 00:49:58 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZK-0003a4-KT; Wed, 30 Dec 2026 00:49:56 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jGiAIXOKsu5Mca1/0vlTGJ7NA/n3uV9RG33mFx5BNWNlkT0OCL3BDvHuJ9QMPuJBt59QdDDudsA1lqqqoEHgGkWVsH4j3RJacfYXs94p5yqWzhZmQZ9s2x16UixAvpsjIYoPKIqhY1IRKRPC7pK4k9cPYtZKplJqjOwtimVGkxtvXyZ1I/UgJV1qVJehXlvQEIvEOzZYsuFtdkeMf/OJ+bngnbseO5qYfpHL2L3W7OL/nAFSqf8bIj7vLxhfRZQA4tghpOAPDr5+fqRxxlE1nV0CgmKA28k+6XKJIwz0Nzvmn1pAuJN2u/1BEKcbi5u2wehoABylz1M8nffj3VU9PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JAeab4EnxQjgNxy4j1v/89c4JoCBmcdlVUJSmVGHxDU=;
 b=dAy0iXvGFnmYSv2pa3U4LLAOE5opVnvgvU9nOFChJ+HsOskOkmRThNhc8SD/mz+zZbpcYHU0vKyzfdKhsBrBUM40j1DuL61XRtm56IGO+iyYKmUHWnxOal8W1b+XvXN4MPT29LGJagFhv93+hUR7WmqolyiTJY+lughIEZs9uizjbl5ynwO/TZ1jW7GfTGW70AdQ7H6pfxDzbxdUHTxR8COF15+y+dqWWRLC/vyzJ6eWK+dJwClqJRbxG/WWjBcbjLFZu6B7E4Q8LG0b4j194R11YzO2elcD4fInLLprTE10eKOrCBuYU3Z9czmWF/EIjKxA2VvFAlR8jEEGDUwlMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JAeab4EnxQjgNxy4j1v/89c4JoCBmcdlVUJSmVGHxDU=;
 b=OPOLK+WOOf/GjxJNtKRTQqtvBo4aXaWrIfRrVOod9hh2WttorcoRist9j1oFKV71tdPGO/eS3XmO/pvU2MNB2DNkf6OYnFTYcEsu/4U35v/AU0fTWUkB5WcZ0W5uQHfQStRCVC/gp1wY7FX/1eyR26sPdR0acKigGFw5UUIcMEfbAbJZB1WT/wvlxcxF4ScN9siJwjRKlaYF+Uz1gAiQBvgbEg/lJstdgxjGQt4Hi/Fl/tfMp9e0UgMDMPXub4g+zX3167JkDSl3JmWy4YtcZ+FOJYbTkzQQCoe52Si04LnbSYVZPimNJPp902kaUnjgOrCuHRKKobbn0Ok/za1Qiw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TY2PPF2208E9EBA.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:42 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:42 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 02/27] hw/intc/aspeed_intc: Keep separate output pins for
 each processor
Thread-Topic: [PATCH v1 02/27] hw/intc/aspeed_intc: Keep separate output pins
 for each processor
Thread-Index: AQHdmCGQuvrJtPMstE6pStiOVlv7fg==
Date: Wed, 30 Dec 2026 05:49:42 +0000
Message-ID: <20261230054939.2760302-3-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TY2PPF2208E9EBA:EE_
x-ms-publictraffictype: Email
client-request-id: 0d5838c1-c51f-416b-af49-ce351c7989f5
request-id: 69f6ac4d-b93d-4c5a-620e-08df6638b37b
x-ms-office365-filtering-correlation-id: 69f6ac4d-b93d-4c5a-620e-08df6638b37b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261009221227099003|261102123227099003|261028144727099003|261026140227099003|6133799003|56012099006|3023799007;
x-microsoft-antispam-message-info: IxoXpPCRftjaM3l/EN8InzJZTqp9sKapm0PRkrX2gdcBJrkocVLg3Fl1ulM4xny/Yx34Wo0airQifhPPrvxj7vxxWfGL8hZepG8pzc07qq7oxVk1Tp3jB3dnFiXsmUZStMs4j21uR3D0NWDG7561fq47lbyUCPzhZzTfydOWfizIp4HVOJJwJm5uiZ2qFYr15glIuk8TOj+NPcK4Toriz4pHH3akVYAOPo/dF9Ss012Y77RAWOA7YrK9xljiwhfMTB+MejQjeE/S5kWS2pxM5rSZHhpCdFSG8OfBxwsHWDA4HOpwsglCn6I8/ewExh/p5PXyLEbOd/Nb9wYoUq2Wlblep3CV380u0ojG6sq9xuFNYKhZaOo93zAxQRMjYl5ZYg8IZapRTKMzrrhSxXN644TLaNW3QV9W8FOht/N8gW3X53TTjfHIWQWkP5Qj+gV1Hllqg+Id9sZo1tcDtbSyBsbgFqQdjZUya42DYglGrxJS96lwC4cUBVxSqjLEmz4UdiD+aG2pxCqjW6rMoyM6y38T2mQ3+Dnkovd4uiWSShPha701HznDJAVg35YgAkb47XpwtlJmXEF81lMdRIz/O5WGLh8tmR4wj4e4JqqEaCgkvJtAhwhvPGRCCqPfZ39zwP7ymOAKw8cuYonnvxJIc60mdyBbsYNVW0X2Vodj3ZMTYR5wh560ZuEu5GD1mBGm+QhsYCgMRcsk8k3A6KJkLzUbUZMGSsecgpHSYXlnIbw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?xOHFFxlU0mZQWMoZOlmvx/RdZvzeWO4jOQMgerwJXyvtYRFL18O84AHNVd?=
 =?iso-8859-1?Q?MrfltG02Jr25poBRIFxzYSmtz8mSo6FxrCvFYPYgnBo8rSHcK0lcxejTri?=
 =?iso-8859-1?Q?enwfoklhlv0kDAQ6doa2iMrvLuOB4B/Q/SRxidrb1YagnrzhYAvGJ4GOxr?=
 =?iso-8859-1?Q?uPlzpEzlT2JCFxeNeQlWxTl0flU3eRHBlMYovDQfHtbxYILDwnuw+gDBMk?=
 =?iso-8859-1?Q?A+Q9cbu4+R0U+7Q1MPuIH4QuzgNQDRaAgBzblGD0Yc4eapONg2rlSkw28K?=
 =?iso-8859-1?Q?ya63wGHLoyJ4suTaEIjOmyUUoeaIOJik9s/0EL+ksmq9DTK3DvoD8oEkQ1?=
 =?iso-8859-1?Q?/XJmimFjjmJXTX9C9ZB11qROJi91EthVJbGmAmaqxYqkRnyj1E2YTbxF/m?=
 =?iso-8859-1?Q?b8ILsAK+pCfYjcEz/srzvEIIJUfx56CHDN4Q0vyd8yhNJc+7kJb+Ruh16W?=
 =?iso-8859-1?Q?kflieg5kjTdRtmb19G1x+MI/LabVG+MTJtJHCzgTXBJsECUGc9S7Hy16JF?=
 =?iso-8859-1?Q?VAkOaDNhBmX+HTYy8bZLG1oAZfmKnp3LHUExC++l6QwBe5DVEm3iqZ3CnT?=
 =?iso-8859-1?Q?1Cd9pduxEarwhc4HMtCIAT7vkzHNXAt3e3saAICs1zuF8KX1u53TiqqiPi?=
 =?iso-8859-1?Q?+mVjrMK4EyjZQ/JyDUIt43dPw1BbUvgGwLZ66mR62m+ym6E5adOu6h/AZ0?=
 =?iso-8859-1?Q?lSx23TOH8GW/97/wm4cVjUtAbJyaIcF2DBJ6jbUkv6q+ZhXmJ66ZeSGKHf?=
 =?iso-8859-1?Q?S0l2IZOUE/CCtP3D5Ak63g4op9sVwzzBDS9HQP4YbxmbILVdVZBbUhv78e?=
 =?iso-8859-1?Q?hMf7yPKhh7OzjTmQ0VkvJeSWIyMppWHOXBSXZxF0pfWA/mUSetfAA9l1W8?=
 =?iso-8859-1?Q?WKOlP5asS+Ll8/p9UXBEiiVt7SSMxMa4DwCZ+P6IPi9DXrr4LdTrHvyiaP?=
 =?iso-8859-1?Q?QkAGoccUlho7eFkCa8iiyC9Zl8kQkyDtXaN5tS/sFtJmA4v3/l6jussoNT?=
 =?iso-8859-1?Q?1fcZJcNsITl0vUjxW5S2wZQHiBFio3xixu8N5k+DBTiBiw4yJk1LxBMbsT?=
 =?iso-8859-1?Q?cpcuRvPTmIGlFBsrxG2TxgOMRxmq8cDSht6D3ved8TlEVK60O1iAml3N3X?=
 =?iso-8859-1?Q?tzs+b0LZreXaQis7nFa9hy6oY+5MJCaVdJnSA7zSaUhhBPq6uQvySW7XOO?=
 =?iso-8859-1?Q?wWIRp9zxZLXyNGLU7Ci4/dPkWN6Z0qUuH2/AvhC2iyAD2q2A4Ctk0WcXHR?=
 =?iso-8859-1?Q?cESqXfUyMQ3EPZQHFqX+dAgDnQcTgAr7SnO04V31Y5RARFDP7ZaPygFob5?=
 =?iso-8859-1?Q?I8GjwWH9jWza9Qv0hJznpeku2MamzscWcH+Jg9OuWAjN+ICyAC0yOOH6iQ?=
 =?iso-8859-1?Q?KHoRvglRDqDa1pfkqypOsWrUXh928QXsUNLuB9+ixWgL7XQbXe2exm3LLC?=
 =?iso-8859-1?Q?Xg7e+R1nkiNO4LEErusopSj1zFDTOiV0AClMZV7RyDQjv1tbXgUi5cMvNb?=
 =?iso-8859-1?Q?0i0tCYLE3nKsnWoUWWkYmrab334SNiCxdm1Mpf4akfduVxz2mX/cPbQKTT?=
 =?iso-8859-1?Q?LJsHGoY0rNh1OJdQtYOZ+LA2bRiMmtNxYa0+pexwygTEq9M/9VyQJYlDZv?=
 =?iso-8859-1?Q?838IdCku/S97WBnx8yThAC0cCbNQoG4D6zwXVt+NM94uNQY04R/nivLf8O?=
 =?iso-8859-1?Q?mKhjHQgBJ9wP5b8i6Jcezg8bC0jRIE3SxFxvYczc+NDCoMgzgOhYc3p5qx?=
 =?iso-8859-1?Q?vb8eFaixn8W3bDGwEbAqgrLoUGh1dagfIMGk3yPyVesC4F6Eena/vBlcdu?=
 =?iso-8859-1?Q?zlx5nbar0w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69f6ac4d-b93d-4c5a-620e-08df6638b37b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:42.5007 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YrAWcPEhLBV91Nunr5GHBxCTFCOfHsv9X3HSQW1Gq/Jw5k4sVyENm+Z+dEL1Mb6DAkB0stUWc+WkTDzN36/To/iAnqZBHtj4EJeTysHCa8o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPF2208E9EBA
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To support one INTC and one INTCIO, the INTC must have the output pins of=
=0A=
three processors: PSP, SSP and TSP. It must also support the route=0A=
registers, which select the processor that gets the interrupt.=0A=
=0A=
The model has only one array for the output pins. If the output pins of all=
=0A=
three processors are in this array, we cannot tell which output pin is for=
=0A=
which processor.=0A=
=0A=
Use one array for each processor:=0A=
=0A=
  output_pins[ASPEED_INTC_ROUTE_PSP][]=0A=
  output_pins[ASPEED_INTC_ROUTE_SSP][]=0A=
  output_pins[ASPEED_INTC_ROUTE_TSP][]=0A=
=0A=
Also add "route" to the irq_table. It tells the model which processor gets=
=0A=
the interrupt, so the model uses the output pins of that processor.=0A=
=0A=
A processor has at most 10 output pins, so change ASPEED_INTC_MAX_OUTPINS=
=0A=
from 19 to 10.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h | 12 +++++-=0A=
 hw/intc/aspeed_intc.c         | 79 ++++++++++++++++++++---------------=0A=
 2 files changed, 55 insertions(+), 36 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index 5356aec79c..ad17d1e3dc 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -25,7 +25,14 @@=0A=
 OBJECT_DECLARE_TYPE(AspeedINTCState, AspeedINTCClass, ASPEED_INTC)=0A=
 =0A=
 #define ASPEED_INTC_MAX_INPINS 10=0A=
-#define ASPEED_INTC_MAX_OUTPINS 19=0A=
+#define ASPEED_INTC_MAX_OUTPINS 10=0A=
+=0A=
+enum {=0A=
+    ASPEED_INTC_ROUTE_PSP,=0A=
+    ASPEED_INTC_ROUTE_SSP,=0A=
+    ASPEED_INTC_ROUTE_TSP,=0A=
+    ASPEED_INTC_ROUTE_NUM,=0A=
+};=0A=
 =0A=
 typedef struct AspeedINTCIRQ {=0A=
     int inpin_idx;=0A=
@@ -33,6 +40,7 @@ typedef struct AspeedINTCIRQ {=0A=
     int num_outpins;=0A=
     uint32_t enable_reg;=0A=
     uint32_t status_reg;=0A=
+    int route;=0A=
 } AspeedINTCIRQ;=0A=
 =0A=
 struct AspeedINTCState {=0A=
@@ -42,7 +50,7 @@ struct AspeedINTCState {=0A=
 =0A=
     uint32_t *regs;=0A=
     OrIRQState orgates[ASPEED_INTC_MAX_INPINS];=0A=
-    qemu_irq output_pins[ASPEED_INTC_MAX_OUTPINS];=0A=
+    qemu_irq output_pins[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_OUTPINS];=
=0A=
 =0A=
     uint32_t enable[ASPEED_INTC_MAX_INPINS];=0A=
     uint32_t mask[ASPEED_INTC_MAX_INPINS];=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index 96b86334ec..014e4c0021 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -126,7 +126,7 @@ static void aspeed_intc_drop_stale_pending(AspeedINTCSt=
ate *s, int inpin_idx)=0A=
  * The input pin index should be between 0 and the number of input pins.=
=0A=
  * The output pin index should be between 0 and the number of output pins.=
=0A=
  */=0A=
-static void aspeed_intc_update(AspeedINTCState *s, int inpin_idx,=0A=
+static void aspeed_intc_update(AspeedINTCState *s, int route, int inpin_id=
x,=0A=
                                int outpin_idx, int level)=0A=
 {=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
@@ -135,7 +135,7 @@ static void aspeed_intc_update(AspeedINTCState *s, int =
inpin_idx,=0A=
     assert((outpin_idx < aic->num_outpins) && (inpin_idx < aic->num_inpins=
));=0A=
 =0A=
     trace_aspeed_intc_update_irq(name, inpin_idx, outpin_idx, level);=0A=
-    qemu_set_irq(s->output_pins[outpin_idx], level);=0A=
+    qemu_set_irq(s->output_pins[route][outpin_idx], level);=0A=
 }=0A=
 =0A=
 static void aspeed_intc_set_irq_handler(AspeedINTCState *s,=0A=
@@ -146,10 +146,12 @@ static void aspeed_intc_set_irq_handler(AspeedINTCSta=
te *s,=0A=
     uint32_t status_reg;=0A=
     int outpin_idx;=0A=
     int inpin_idx;=0A=
+    int route;=0A=
 =0A=
     status_reg =3D intc_irq->status_reg;=0A=
     outpin_idx =3D intc_irq->outpin_idx;=0A=
     inpin_idx =3D intc_irq->inpin_idx;=0A=
+    route =3D intc_irq->route;=0A=
 =0A=
     if ((s->mask[inpin_idx] & select) || (s->regs[status_reg] & select)) {=
=0A=
         /*=0A=
@@ -170,7 +172,7 @@ static void aspeed_intc_set_irq_handler(AspeedINTCState=
 *s,=0A=
         s->regs[status_reg] =3D select;=0A=
         trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx,=0A=
                                       s->regs[status_reg]);=0A=
-        aspeed_intc_update(s, inpin_idx, outpin_idx, 1);=0A=
+        aspeed_intc_update(s, route, inpin_idx, outpin_idx, 1);=0A=
     }=0A=
 }=0A=
 =0A=
@@ -182,12 +184,14 @@ static void aspeed_intc_set_irq_handler_multi_outpins=
(AspeedINTCState *s,=0A=
     int num_outpins;=0A=
     int outpin_idx;=0A=
     int inpin_idx;=0A=
+    int route;=0A=
     int i;=0A=
 =0A=
     num_outpins =3D intc_irq->num_outpins;=0A=
     status_reg =3D intc_irq->status_reg;=0A=
     outpin_idx =3D intc_irq->outpin_idx;=0A=
     inpin_idx =3D intc_irq->inpin_idx;=0A=
+    route =3D intc_irq->route;=0A=
 =0A=
     for (i =3D 0; i < num_outpins; i++) {=0A=
         if (select & BIT(i)) {=0A=
@@ -212,7 +216,7 @@ static void aspeed_intc_set_irq_handler_multi_outpins(A=
speedINTCState *s,=0A=
                 s->regs[status_reg] |=3D BIT(i);=0A=
                 trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx =
+ i,=0A=
                                               s->regs[status_reg]);=0A=
-                aspeed_intc_update(s, inpin_idx, outpin_idx + i, 1);=0A=
+                aspeed_intc_update(s, route, inpin_idx, outpin_idx + i, 1)=
;=0A=
             }=0A=
         }=0A=
     }=0A=
@@ -330,6 +334,7 @@ static void aspeed_intc_status_handler(AspeedINTCState =
*s, hwaddr offset,=0A=
     uint32_t reg =3D offset >> 2;=0A=
     int outpin_idx;=0A=
     int inpin_idx;=0A=
+    int route;=0A=
 =0A=
     if (!data) {=0A=
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Invalid data 0\n", __func__);=
=0A=
@@ -339,6 +344,7 @@ static void aspeed_intc_status_handler(AspeedINTCState =
*s, hwaddr offset,=0A=
     intc_irq =3D aspeed_intc_get_irq(aic, reg);=0A=
     outpin_idx =3D intc_irq->outpin_idx;=0A=
     inpin_idx =3D intc_irq->inpin_idx;=0A=
+    route =3D intc_irq->route;=0A=
 =0A=
     assert(inpin_idx < aic->num_inpins);=0A=
 =0A=
@@ -369,11 +375,11 @@ static void aspeed_intc_status_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
             s->pending[inpin_idx] =3D 0;=0A=
             trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx,=0A=
                                           s->regs[reg]);=0A=
-            aspeed_intc_update(s, inpin_idx, outpin_idx, 1);=0A=
+            aspeed_intc_update(s, route, inpin_idx, outpin_idx, 1);=0A=
         } else {=0A=
             /* clear irq */=0A=
             trace_aspeed_intc_clear_irq(name, inpin_idx, outpin_idx, 0);=
=0A=
-            aspeed_intc_update(s, inpin_idx, outpin_idx, 0);=0A=
+            aspeed_intc_update(s, route, inpin_idx, outpin_idx, 0);=0A=
         }=0A=
     }=0A=
 }=0A=
@@ -388,6 +394,7 @@ static void aspeed_intc_status_handler_multi_outpins(As=
peedINTCState *s,=0A=
     int num_outpins;=0A=
     int outpin_idx;=0A=
     int inpin_idx;=0A=
+    int route;=0A=
     int i;=0A=
 =0A=
     if (!data) {=0A=
@@ -399,6 +406,7 @@ static void aspeed_intc_status_handler_multi_outpins(As=
peedINTCState *s,=0A=
     num_outpins =3D intc_irq->num_outpins;=0A=
     outpin_idx =3D intc_irq->outpin_idx;=0A=
     inpin_idx =3D intc_irq->inpin_idx;=0A=
+    route =3D intc_irq->route;=0A=
     assert(inpin_idx < aic->num_inpins);=0A=
 =0A=
     /* clear status */=0A=
@@ -429,11 +437,11 @@ static void aspeed_intc_status_handler_multi_outpins(=
AspeedINTCState *s,=0A=
                 s->pending[inpin_idx] &=3D ~BIT(i);=0A=
                 trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx =
+ i,=0A=
                                               s->regs[reg]);=0A=
-                aspeed_intc_update(s, inpin_idx, outpin_idx + i, 1);=0A=
+                aspeed_intc_update(s, route, inpin_idx, outpin_idx + i, 1)=
;=0A=
             } else {=0A=
                 /* clear irq for the specific bit */=0A=
                 trace_aspeed_intc_clear_irq(name, inpin_idx, outpin_idx + =
i, 0);=0A=
-                aspeed_intc_update(s, inpin_idx, outpin_idx + i, 0);=0A=
+                aspeed_intc_update(s, route, inpin_idx, outpin_idx + i, 0)=
;=0A=
             }=0A=
         }=0A=
     }=0A=
@@ -741,7 +749,7 @@ static void aspeed_intc_realize(DeviceState *dev, Error=
 **errp)=0A=
     }=0A=
 =0A=
     for (i =3D 0; i < aic->num_outpins; i++) {=0A=
-        sysbus_init_irq(sbd, &s->output_pins[i]);=0A=
+        sysbus_init_irq(sbd, &s->output_pins[aic->irq_table[0].route][i]);=
=0A=
     }=0A=
 }=0A=
 =0A=
@@ -769,7 +777,8 @@ static void aspeed_intc_class_init(ObjectClass *klass, =
const void *data)=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700_intc_irqs[ASPEED_INTC_MAX_INPINS] =3D {=
=0A=
-    {0, 0, 10, R_GICINT192_201_EN, R_GICINT192_201_STATUS},=0A=
+    {0, 0, 10, R_GICINT192_201_EN, R_GICINT192_201_STATUS,=0A=
+     ASPEED_INTC_ROUTE_PSP},=0A=
 };=0A=
 =0A=
 static void aspeed_2700_intc_class_init(ObjectClass *klass, const void *da=
ta)=0A=
@@ -787,8 +796,8 @@ static void aspeed_2700_intc_class_init(ObjectClass *kl=
ass, const void *data)=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700_intcioexp2_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
-    {0, 8, 1, R_GICINT192_EN, R_GICINT192_STATUS},=0A=
-    {1, 9, 1, R_GICINT193_EN, R_GICINT193_STATUS},=0A=
+    {0, 8, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {1, 9, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
 };=0A=
 =0A=
 static void aspeed_2700_intcioexp2_class_init(ObjectClass *klass,=0A=
@@ -808,8 +817,8 @@ static void aspeed_2700_intcioexp2_class_init(ObjectCla=
ss *klass,=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700_intcioexp1_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
-    {0, 6, 1, R_GICINT192_EN, R_GICINT192_STATUS},=0A=
-    {1, 7, 1, R_GICINT193_EN, R_GICINT193_STATUS},=0A=
+    {0, 6, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {1, 7, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
 };=0A=
 =0A=
 static void aspeed_2700_intcioexp1_class_init(ObjectClass *klass,=0A=
@@ -829,12 +838,12 @@ static void aspeed_2700_intcioexp1_class_init(ObjectC=
lass *klass,=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700_intcio_irqs[ASPEED_INTC_MAX_INPINS] =3D {=
=0A=
-    {0, 0, 1, R_GICINT192_EN, R_GICINT192_STATUS},=0A=
-    {1, 1, 1, R_GICINT193_EN, R_GICINT193_STATUS},=0A=
-    {2, 2, 1, R_GICINT194_EN, R_GICINT194_STATUS},=0A=
-    {3, 3, 1, R_GICINT195_EN, R_GICINT195_STATUS},=0A=
-    {4, 4, 1, R_GICINT196_EN, R_GICINT196_STATUS},=0A=
-    {5, 5, 1, R_GICINT197_EN, R_GICINT197_STATUS},=0A=
+    {0, 0, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {1, 1, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {2, 2, 1, R_GICINT194_EN, R_GICINT194_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {3, 3, 1, R_GICINT195_EN, R_GICINT195_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {4, 4, 1, R_GICINT196_EN, R_GICINT196_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
+    {5, 5, 1, R_GICINT197_EN, R_GICINT197_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
 };=0A=
 =0A=
 static void aspeed_2700_intcio_class_init(ObjectClass *klass, const void *=
data)=0A=
@@ -853,7 +862,8 @@ static void aspeed_2700_intcio_class_init(ObjectClass *=
klass, const void *data)=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700ssp_intc_irqs[ASPEED_INTC_MAX_INPINS] =3D =
{=0A=
-    {0, 0, 10, R_SSPINT160_169_EN, R_SSPINT160_169_STATUS},=0A=
+    {0, 0, 10, R_SSPINT160_169_EN, R_SSPINT160_169_STATUS,=0A=
+     ASPEED_INTC_ROUTE_SSP},=0A=
 };=0A=
 =0A=
 static void aspeed_2700ssp_intc_class_init(ObjectClass *klass, const void =
*data)=0A=
@@ -872,12 +882,12 @@ static void aspeed_2700ssp_intc_class_init(ObjectClas=
s *klass, const void *data)=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700ssp_intcio_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
-    {0, 0, 1, R_SSPINT160_EN, R_SSPINT160_STATUS},=0A=
-    {1, 1, 1, R_SSPINT161_EN, R_SSPINT161_STATUS},=0A=
-    {2, 2, 1, R_SSPINT162_EN, R_SSPINT162_STATUS},=0A=
-    {3, 3, 1, R_SSPINT163_EN, R_SSPINT163_STATUS},=0A=
-    {4, 4, 1, R_SSPINT164_EN, R_SSPINT164_STATUS},=0A=
-    {5, 5, 1, R_SSPINT165_EN, R_SSPINT165_STATUS},=0A=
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
 };=0A=
 =0A=
 static void aspeed_2700ssp_intcio_class_init(ObjectClass *klass,=0A=
@@ -897,7 +907,8 @@ static void aspeed_2700ssp_intcio_class_init(ObjectClas=
s *klass,=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700tsp_intc_irqs[ASPEED_INTC_MAX_INPINS] =3D =
{=0A=
-    {0, 0, 10, R_TSPINT160_169_EN, R_TSPINT160_169_STATUS},=0A=
+    {0, 0, 10, R_TSPINT160_169_EN, R_TSPINT160_169_STATUS,=0A=
+     ASPEED_INTC_ROUTE_TSP},=0A=
 };=0A=
 =0A=
 static void aspeed_2700tsp_intc_class_init(ObjectClass *klass, const void =
*data)=0A=
@@ -916,12 +927,12 @@ static void aspeed_2700tsp_intc_class_init(ObjectClas=
s *klass, const void *data)=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700tsp_intcio_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
-    {0, 0, 1, R_TSPINT160_EN, R_TSPINT160_STATUS},=0A=
-    {1, 1, 1, R_TSPINT161_EN, R_TSPINT161_STATUS},=0A=
-    {2, 2, 1, R_TSPINT162_EN, R_TSPINT162_STATUS},=0A=
-    {3, 3, 1, R_TSPINT163_EN, R_TSPINT163_STATUS},=0A=
-    {4, 4, 1, R_TSPINT164_EN, R_TSPINT164_STATUS},=0A=
-    {5, 5, 1, R_TSPINT165_EN, R_TSPINT165_STATUS},=0A=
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
 static void aspeed_2700tsp_intcio_class_init(ObjectClass *klass,=0A=
-- =0A=
2.43.0=0A=

