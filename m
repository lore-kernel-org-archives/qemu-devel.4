Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08699606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=mnbxVAwV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximZd-00051o-Eh; Wed, 30 Dec 2026 00:50:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZS-0004vR-Hm; Wed, 30 Dec 2026 00:49:58 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZK-0003o6-MA; Wed, 30 Dec 2026 00:49:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IDIGajmep6pSmGhCdjsB7F3Ow6/axq+ZGzdkUEMe0IqxTQ2KsxHQGKCbHASiPkWyOz8R1mB3lYR+Xkce48YtehsuW6LIzrHu36TuF5PamhJm/PdbIzBZOZfM/3LkYTqokFawQboiq518wF5UDeCUhirC8MNlYGolKq1IewAyw6B9AMElKA6OMdSk0jumJPOUw2ftIi3aeX+6nlytg0DBbcdkVYkPZL6taYqK4E432Gr2UdwOU+tvan1lpgGJtU1aDdR5aqCMUfoJm+H6EV4oK7fYMWui/czQ9IKy0NRep2sX/u4jekhI2R9WecrGr3wsIxYddy7ZHlYk3UvO4FhjoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/j+NFgYBzLRmhd/gCcvxSAmPUk+LBNrD9gMbamA9PP0=;
 b=ktOuZPIwQYass/sJmlg7L4Q2ld8vJ5m5MDV7gpwW6o7EbYm9D1dJOA3dCgkZzPL16M86UI8JxgowusAVKHaxw5Das0Q4FngF/yrSzz2ifHKIVNLEZiuZhHdkf0R0K8fS4uJU9LwMjkGayj0i3XhhujyTCMbtPbmjlXbT/eNLagRiKmSraHb88I1ONs1McKBKjbtgztXre95l7ignCpCmx8Ew68f1HwTljIOnuQVzQWFoMUrSBgvBbvwIlDmu6AlGG8R5wI5+t2IUGB2D3V84UAae/aO0KVfVWjzLI43qx+ZJ87/9f9MJN1gaOdEho+qyL8GEF5fGfgSGb0mEOaGRQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/j+NFgYBzLRmhd/gCcvxSAmPUk+LBNrD9gMbamA9PP0=;
 b=mnbxVAwVf3KYkNj5xM72jY47dhcXKmqhGbATzjQgHCg/2mze9u0h8Iux/tWC6YHcQ80FSLslTu+9zv6C5Nnto3HUMm4Qwy8HGkZSd5SPKQ35gLd79+i5884C6g74Qi1HGabl95k/oYHoLyzfmJpoNbqM9vXx2mOsE+jX+R+6lIVyAKggSr6XNT8GbttMoxfwZEKnIL6ju55g6NKA1H36Wi4FpdeH7D6HZLTvqmLBXnFTuI8TC+1AVb9IOTGHJEbj+WzgFgJdBtM6aKBxqyZMP8Gl74Ak+QWcvG0elc2uhXSdHO35yCIZ637StqEPv8koHYVFGJeqwLSmTh35eJy/Ag==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB6598.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:45 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:45 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 04/27] hw/intc/aspeed_intc: Rename the pins to pin groups
Thread-Topic: [PATCH v1 04/27] hw/intc/aspeed_intc: Rename the pins to pin
 groups
Thread-Index: AQHdmCGSsEmoKlZgCE+GoSmY4vPwpQ==
Date: Wed, 30 Dec 2026 05:49:44 +0000
Message-ID: <20261230054939.2760302-5-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB6598:EE_
x-ms-publictraffictype: Email
client-request-id: 39dd893f-facf-4660-9b85-97dbf8e57ed5
request-id: a1ad4581-9f88-46dd-b954-08df6638b4fc
x-ms-office365-filtering-correlation-id: a1ad4581-9f88-46dd-b954-08df6638b4fc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261009221227099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|3023799007;
x-microsoft-antispam-message-info: PDjBu48rGNobQHssfH943stGopdIAuJat6lBaecZw28pdOdhzZ50Xl4vcCcWOzOzmsgUTHKlyuwTKVc/crUvKkvUjw6WgbYCrRJBaeSX8NQrYsMFVJDeSPlG8G/xvIgXBvLXD0Zdy8Tp1Ql7VUPHRY8Y5CK1CyZqbgMfX5mecto67hyCHnQyK/bsJh/Z9hEaaBHYgnjW5jzVTNNIWZ/gwA4ecMlmCcq4cj3kjwyU26SOVvwHk+vIycmU8jwWIthoXCYxDZGqki43bbl5ymCmR5TS7OGndRvot6onvQpw/KzIS5rqhcC0P2uTGD0sZKhB7nuWmfeHvJ6ZHxp25Ex7uOyB/wCg0h0AJGwnTMwfgJSkpEiXkj2n5lE/qTAl8P0QqUsa8GM88KHhuhJyKT7SLgbCG8/GE7tkDmGb7/U/bzNQe4fMJXHgZl8Oy6+CqULWBZd3TPRAvUyyazAEVrkksUXuzF5cU4510Wi8LcJB7Qg0RjAWb4YBj/2YEEUPKv7HN/Yre0LHBUrpA4GYs80K2jqVOsDHm3kMKsDRzY6Z6TnZrCzogxkZB1OiTkowE7VaAO3f2V8O4+NoAiAUBfKR204dKFyBrvpmVDyP1vUnBNzPsp+p31e/AaWdSr2PM3af75YH+wHbZZRHtJSpsr1ujiC6NOM/aRgNjMJf1YCBzk1WVIqfiT12hdzgIO5vV41HRIilFK0CfeI4tnqqTK9ZWORunG30D8nKusO2BZpnI+0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261009221227099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?yEUFE8/WlYK6INXWiH1w/RyXpnbMwSTfQQBaZplEfkjPqtqvZGW3oXgnRE?=
 =?iso-8859-1?Q?q5GACoPrXBnoqKx4ai/h/NkKL1HmOnsxa1JJwaGoWfc10T2U4DFHcL0hA9?=
 =?iso-8859-1?Q?nOitWIdwprq1OROrnrCqBesShurlKYlCExIBJJYhyWFVdOgxBwOZydv+lI?=
 =?iso-8859-1?Q?aeUc5eTkrpCHqLMaC+5liyS8uGKRMIoHlqcf3A8GGe2Qr+AKIr2noyjgLJ?=
 =?iso-8859-1?Q?BM9SCkiupOHWSW03bhpbWVZYkGcrX/Yv0suNDIPbOHBPGG1d2YTg9Cd7lh?=
 =?iso-8859-1?Q?Fn7uUR1ysYC+0pyj28zikDngMXg+NcyQJ+AiOawanzWdRAoGZIAiaXqVxO?=
 =?iso-8859-1?Q?5i6Dr81S01LDy33wMp+GFem37kPIpXYIWXGJX/aIMle2FbHjMNHBLJMpLF?=
 =?iso-8859-1?Q?rP7fzYxtdD1fyebxQi8EokpYMtcig25bvSP3Mu+vTpfvrmLwIcKR1l/tXb?=
 =?iso-8859-1?Q?IrIygDOXXSqeoe4j1sM0WGT7b28WJLCM6C26ND0ZoClRJ0+6ogPA63yb4Z?=
 =?iso-8859-1?Q?gpETwUTmpUfPx+3B/hb4r+k7+U2L4FilhmzYxxZNgoVfX6ZAyBiBZa9MF3?=
 =?iso-8859-1?Q?uq74bXlpADjrmOVDTiBdLJCd8r+T2J8rlESKCO5DxlEXU2yaI3Nv+UyXNI?=
 =?iso-8859-1?Q?jF/qXfibbomrV4H00WK7Fld7Ycp3YgC1rewfcu+bnuuFcK8X7hZJpHEVh7?=
 =?iso-8859-1?Q?U4xBLy8ZoLBOuJi8JQVw0+FxW/xWqAG0oH9WHJ1k3rPNsLbMoPYbSKqYnD?=
 =?iso-8859-1?Q?QXPJ8wgcjmrM0ZBWk2dA5LDhqUdAPsR06MIaReFIFD5Ps26aTtLoC3nbfM?=
 =?iso-8859-1?Q?zgirhww+qPPNGdBidJz2TIJnzHiwZBENebjFxf3KunoxesQJNFGX4jM1Ho?=
 =?iso-8859-1?Q?JJL4V/eli1k24adGtsA1QiP9j9kqU/ZH5KqYFnDAX1ka8Px07a56AlViBE?=
 =?iso-8859-1?Q?m9e0eg++sSbLgcpJRbcB4W9JfIwj1KvpqqGfRYc5lN+1oFdjPNffTu0qcR?=
 =?iso-8859-1?Q?sYLrzvcNXoHvMm0PCeksyJlHQSL4iaIHFB1j6P6zY4UvSjB9q1jvmnGNIa?=
 =?iso-8859-1?Q?FR7sdu657GrIKn8eFn5Z5BOK2E51iIVrgpsDepTjJTowb/r3M5jvxkGUAt?=
 =?iso-8859-1?Q?mHHM6eKi4nHqsZK1ekJ5qRLpOjx7oEpiWMonOZCJ/i79nKNZxK3GYEzh5B?=
 =?iso-8859-1?Q?7fdXEYRJDlZfcuZ1hflrlcnyTdFWc+LAOrZuKeaaP+vruVmO/0R+GUGJUJ?=
 =?iso-8859-1?Q?TcEzSf2263YAa+m3x0E7WvfEguVYsWxtMD+rugU2i6jW1EBTYRO4xT62vt?=
 =?iso-8859-1?Q?zr5xbOcxdKjEsjaj4fSkt71zYnE13qQbTR3Ch6etjwa3s8HSIh3HV5o30P?=
 =?iso-8859-1?Q?ikmKBxTk3x3OCiyd22zes2zrbbB+Jo8AXyFCQnjFrG3jXOSnh170m6Or45?=
 =?iso-8859-1?Q?j1F/HD9sCJVmRNKsRQAE6NoYcxHTChB0LVShJj1renBzqcomwYYx/zcRSs?=
 =?iso-8859-1?Q?r6U9Njz0NRbvCYHPvGh9L2c0s/l0AxHWAETgGYPec33jzr5qUZoft3E8zj?=
 =?iso-8859-1?Q?2usaXYNVFO090rmYg6kioYlPcG9ilu+YES6VtwKFAVobZjoFS0LlozyRPN?=
 =?iso-8859-1?Q?R08kouJtcvXwIISXH13XkeNzZ2Sf6nIG5BOtm3aZHjMnDgz8lTNPwROxyK?=
 =?iso-8859-1?Q?iQ3AJpQSvwJq5LeWFtr1Uoj+wt5fXTQCAVr4DNqeEaBkl/QWZthJJ/2DhP?=
 =?iso-8859-1?Q?icmxS2KPpTnPRShRYhScNZFVIbggiknWy2LN+4844MHqaG1soCZ/7joaDw?=
 =?iso-8859-1?Q?A/EPoZsGFQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1ad4581-9f88-46dd-b954-08df6638b4fc
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:45.0031 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uKXBymvWFIotHppPu5B5AAwgagNx8q3K89Rim3J+rh3gJhys7ZhNrI6nO0FcpbVw/1+qGtVMmGctfcbZHDIbUuWbBQ3Y3BNlxUp1/HtxZ7Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6598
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

An OR gate merges a group of 32 interrupts into one input pin. One input=0A=
pin is one group, so the code uses "inpin" as the name of the group.=0A=
=0A=
This name is confusing when each interrupt has its own input pin, because=
=0A=
one group then has 32 input pins.=0A=
=0A=
The output pins are also for the groups, so rename them too. A name with=0A=
"group" is for a group of interrupts.=0A=
=0A=
No functional change.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |  25 ++--=0A=
 hw/arm/aspeed_ast27x0-ssp.c   |  10 +-=0A=
 hw/arm/aspeed_ast27x0-tsp.c   |  10 +-=0A=
 hw/arm/aspeed_ast27x0.c       |  12 +-=0A=
 hw/intc/aspeed_intc.c         | 251 ++++++++++++++++++----------------=0A=
 hw/intc/trace-events          |  14 +-=0A=
 6 files changed, 173 insertions(+), 149 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index 189b23ead9..b2a085be66 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -24,8 +24,8 @@=0A=
 =0A=
 OBJECT_DECLARE_TYPE(AspeedINTCState, AspeedINTCClass, ASPEED_INTC)=0A=
 =0A=
-#define ASPEED_INTC_MAX_INPINS 10=0A=
-#define ASPEED_INTC_MAX_OUTPINS 10=0A=
+#define ASPEED_INTC_MAX_INPIN_GROUPS 10=0A=
+#define ASPEED_INTC_MAX_OUTPIN_GROUPS 10=0A=
 =0A=
 enum {=0A=
     ASPEED_INTC_ROUTE_PSP,=0A=
@@ -35,9 +35,9 @@ enum {=0A=
 };=0A=
 =0A=
 typedef struct AspeedINTCIRQ {=0A=
-    int inpin_idx;=0A=
-    int outpin_idx;=0A=
-    int num_outpins;=0A=
+    int inpin_group_idx;=0A=
+    int outpin_group_idx;=0A=
+    int num_outpin_groups;=0A=
     uint32_t enable_reg;=0A=
     uint32_t status_reg;=0A=
     int route;=0A=
@@ -49,20 +49,21 @@ struct AspeedINTCState {=0A=
     MemoryRegion iomem;=0A=
 =0A=
     uint32_t *regs;=0A=
-    OrIRQState orgates[ASPEED_INTC_MAX_INPINS];=0A=
-    qemu_irq output_pins[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_OUTPINS];=
=0A=
+    OrIRQState orgates[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
+    qemu_irq outpin_groups[ASPEED_INTC_ROUTE_NUM]=0A=
+                          [ASPEED_INTC_MAX_OUTPIN_GROUPS];=0A=
 =0A=
-    uint32_t enable[ASPEED_INTC_MAX_INPINS];=0A=
-    uint32_t mask[ASPEED_INTC_MAX_INPINS];=0A=
-    uint32_t pending[ASPEED_INTC_MAX_INPINS];=0A=
+    uint32_t enable[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
+    uint32_t mask[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
+    uint32_t pending[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
 };=0A=
 =0A=
 struct AspeedINTCClass {=0A=
     SysBusDeviceClass parent_class;=0A=
 =0A=
     uint32_t num_lines;=0A=
-    uint32_t num_inpins;=0A=
-    uint32_t num_outpins;=0A=
+    uint32_t num_inpin_groups;=0A=
+    uint32_t num_outpin_groups;=0A=
     uint32_t num_routes;=0A=
     uint64_t nr_regs;=0A=
     const MemoryRegionOps *reg_ops;=0A=
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c=0A=
index 30626ea6a6..a958fba3df 100644=0A=
--- a/hw/arm/aspeed_ast27x0-ssp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-ssp.c=0A=
@@ -271,11 +271,12 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
                     sc->memmap[ASPEED_DEV_INTCIO]);=0A=
 =0A=
     /* irq source orgates -> INTC0 */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_inpins; i++)=
 {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_inpin_groups=
; i++) {=0A=
         qdev_connect_gpio_out(DEVICE(&a->intc[0].orgates[i]), 0,=0A=
                               qdev_get_gpio_in(DEVICE(&a->intc[0]), i));=
=0A=
     }=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpins; i++=
) {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpin_group=
s;=0A=
+         i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_ssp_intcmap));=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->armv7m), ast2700_ssp_intcmap[i=
].irq);=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
@@ -283,12 +284,13 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
                         i, irq);=0A=
     }=0A=
     /* irq source orgates -> INTCIO */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpins; i++)=
 {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpin_groups=
; i++) {=0A=
         qdev_connect_gpio_out(DEVICE(&a->intc[1].orgates[i]), 0,=0A=
                               qdev_get_gpio_in(DEVICE(&a->intc[1]), i));=
=0A=
     }=0A=
     /* INTCIO -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpins; i++=
) {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpin_group=
s;=0A=
+         i++) {=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
                         intcio->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
diff --git a/hw/arm/aspeed_ast27x0-tsp.c b/hw/arm/aspeed_ast27x0-tsp.c=0A=
index ca0c4ef0a7..f96c070040 100644=0A=
--- a/hw/arm/aspeed_ast27x0-tsp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-tsp.c=0A=
@@ -264,11 +264,12 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
                     sc->memmap[ASPEED_DEV_INTCIO]);=0A=
 =0A=
     /* irq source orgates -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_inpins; i++)=
 {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_inpin_groups=
; i++) {=0A=
         qdev_connect_gpio_out(DEVICE(&a->intc[0].orgates[i]), 0,=0A=
                               qdev_get_gpio_in(DEVICE(&a->intc[0]), i));=
=0A=
     }=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpins; i++=
) {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpin_group=
s;=0A=
+         i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_tsp_intcmap));=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->armv7m), ast2700_tsp_intcmap[i=
].irq);=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
@@ -276,12 +277,13 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
                         i, irq);=0A=
     }=0A=
     /* irq source orgates -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpins; i++)=
 {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpin_groups=
; i++) {=0A=
         qdev_connect_gpio_out(DEVICE(&a->intc[1].orgates[i]), 0,=0A=
                               qdev_get_gpio_in(DEVICE(&a->intc[1]), i));=
=0A=
     }=0A=
     /* INTCIO -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpins; i++=
) {=0A=
+    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpin_group=
s;=0A=
+         i++) {=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
                         intcio->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index 843e0af904..ea2b1ed0b2 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -762,13 +762,13 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
                     sc->memmap[ASPEED_DEV_IOEXP1_INTCIO]);=0A=
 =0A=
     /* irq sources -> orgates -> INTC */=0A=
-    for (i =3D 0; i < ic->num_inpins; i++) {=0A=
+    for (i =3D 0; i < ic->num_inpin_groups; i++) {=0A=
         qdev_connect_gpio_out(DEVICE(&a->intc[0].orgates[i]), 0,=0A=
                               qdev_get_gpio_in(DEVICE(&a->intc[0]), i));=
=0A=
     }=0A=
 =0A=
     /* INTC -> GIC192 - GIC201 */=0A=
-    for (i =3D 0; i < ic->num_outpins; i++) {=0A=
+    for (i =3D 0; i < ic->num_outpin_groups; i++) {=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->gic), ast2700_gic_intcmap[i].i=
rq);=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
                         ic->outpin_group_names[ASPEED_INTC_ROUTE_PSP],=0A=
@@ -776,13 +776,13 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
     }=0A=
 =0A=
     /* irq source -> orgates -> INTCIO */=0A=
-    for (i =3D 0; i < icio->num_inpins; i++) {=0A=
+    for (i =3D 0; i < icio->num_inpin_groups; i++) {=0A=
         qdev_connect_gpio_out(DEVICE(&a->intc[1].orgates[i]), 0,=0A=
                               qdev_get_gpio_in(DEVICE(&a->intc[1]), i));=
=0A=
     }=0A=
 =0A=
     /* INTCIO -> INTC */=0A=
-    for (i =3D 0; i < icio->num_outpins; i++) {=0A=
+    for (i =3D 0; i < icio->num_outpin_groups; i++) {=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
                         icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP],=
=0A=
@@ -1093,7 +1093,7 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
 =0A=
         icio =3D ASPEED_INTC_GET_CLASS(&a->intcioexp[i]);=0A=
         /* INTC_IOEXP internal: orgate[i] -> input[i] */=0A=
-        for (int j =3D 0; j < icio->num_inpins; j++) {=0A=
+        for (int j =3D 0; j < icio->num_inpin_groups; j++) {=0A=
             irq =3D qdev_get_gpio_in(DEVICE(&a->intcioexp[i]), j);=0A=
             qdev_connect_gpio_out(DEVICE(&a->intcioexp[i].orgates[j]), 0,=
=0A=
                                   irq);=0A=
@@ -1101,7 +1101,7 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
 =0A=
         /* INTC_IOEXP output[i] -> INTC0.orgate[0].input[i] */=0A=
         outpin_name =3D icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP];=
=0A=
-        for (int j =3D 0; j < icio->num_outpins; j++) {=0A=
+        for (int j =3D 0; j < icio->num_outpin_groups; j++) {=0A=
             irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), j);=
=0A=
             qdev_connect_gpio_out_named(DEVICE(&a->intcioexp[i]), outpin_n=
ame,=0A=
                                         j, irq);=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index ec65e42b36..740251a038 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -107,14 +107,15 @@ static const AspeedINTCIRQ *aspeed_intc_get_irq(Aspee=
dINTCClass *aic,=0A=
     g_assert_not_reached();=0A=
 }=0A=
 =0A=
-static uint32_t aspeed_intc_orgate_levels(AspeedINTCState *s, int inpin_id=
x)=0A=
+static uint32_t aspeed_intc_orgate_levels(AspeedINTCState *s,=0A=
+                                          int inpin_group_idx)=0A=
 {=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
     uint32_t levels =3D 0;=0A=
     int i;=0A=
 =0A=
     for (i =3D 0; i < aic->num_lines && i < 32; i++) {=0A=
-        if (s->orgates[inpin_idx].levels[i]) {=0A=
+        if (s->orgates[inpin_group_idx].levels[i]) {=0A=
             levels |=3D BIT(i);=0A=
         }=0A=
     }=0A=
@@ -122,28 +123,34 @@ static uint32_t aspeed_intc_orgate_levels(AspeedINTCS=
tate *s, int inpin_idx)=0A=
     return levels;=0A=
 }=0A=
 =0A=
-static void aspeed_intc_drop_stale_pending(AspeedINTCState *s, int inpin_i=
dx)=0A=
+static void aspeed_intc_drop_stale_pending(AspeedINTCState *s,=0A=
+                                           int inpin_group_idx)=0A=
 {=0A=
-    s->pending[inpin_idx] &=3D aspeed_intc_orgate_levels(s, inpin_idx) &=
=0A=
-                             s->enable[inpin_idx];=0A=
+    uint32_t levels =3D aspeed_intc_orgate_levels(s, inpin_group_idx);=0A=
+=0A=
+    s->pending[inpin_group_idx] &=3D levels & s->enable[inpin_group_idx];=
=0A=
 }=0A=
 =0A=
 /*=0A=
  * Update the state of an interrupt controller pin by setting=0A=
  * the specified output pin to the given level.=0A=
- * The input pin index should be between 0 and the number of input pins.=
=0A=
+ * The input pin group index should be between 0 and the number of input p=
in=0A=
+ * groups.=0A=
  * The output pin index should be between 0 and the number of output pins.=
=0A=
  */=0A=
-static void aspeed_intc_update(AspeedINTCState *s, int route, int inpin_id=
x,=0A=
-                               int outpin_idx, int level)=0A=
+static void aspeed_intc_update(AspeedINTCState *s, int route,=0A=
+                               int inpin_group_idx, int outpin_group_idx,=
=0A=
+                               int level)=0A=
 {=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
     const char *name =3D object_get_typename(OBJECT(s));=0A=
 =0A=
-    assert((outpin_idx < aic->num_outpins) && (inpin_idx < aic->num_inpins=
));=0A=
+    assert((outpin_group_idx < aic->num_outpin_groups) &&=0A=
+           (inpin_group_idx < aic->num_inpin_groups));=0A=
 =0A=
-    trace_aspeed_intc_update_irq(name, inpin_idx, outpin_idx, level);=0A=
-    qemu_set_irq(s->output_pins[route][outpin_idx], level);=0A=
+    trace_aspeed_intc_update_irq(name, inpin_group_idx, outpin_group_idx,=
=0A=
+                                 level);=0A=
+    qemu_set_irq(s->outpin_groups[route][outpin_group_idx], level);=0A=
 }=0A=
 =0A=
 static void aspeed_intc_set_irq_handler(AspeedINTCState *s,=0A=
@@ -152,16 +159,16 @@ static void aspeed_intc_set_irq_handler(AspeedINTCSta=
te *s,=0A=
 {=0A=
     const char *name =3D object_get_typename(OBJECT(s));=0A=
     uint32_t status_reg;=0A=
-    int outpin_idx;=0A=
-    int inpin_idx;=0A=
+    int outpin_group_idx;=0A=
+    int inpin_group_idx;=0A=
     int route;=0A=
 =0A=
     status_reg =3D intc_irq->status_reg;=0A=
-    outpin_idx =3D intc_irq->outpin_idx;=0A=
-    inpin_idx =3D intc_irq->inpin_idx;=0A=
+    outpin_group_idx =3D intc_irq->outpin_group_idx;=0A=
+    inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
     route =3D intc_irq->route;=0A=
 =0A=
-    if ((s->mask[inpin_idx] & select) || (s->regs[status_reg] & select)) {=
=0A=
+    if ((s->mask[inpin_group_idx] & select) || (s->regs[status_reg] & sele=
ct)) {=0A=
         /*=0A=
          * a. mask is not 0 means in ISR mode=0A=
          * sources interrupt routine are executing.=0A=
@@ -170,17 +177,18 @@ static void aspeed_intc_set_irq_handler(AspeedINTCSta=
te *s,=0A=
          *=0A=
          * save source interrupt to pending variable.=0A=
          */=0A=
-        s->pending[inpin_idx] |=3D select;=0A=
-        trace_aspeed_intc_pending_irq(name, inpin_idx, s->pending[inpin_id=
x]);=0A=
+        s->pending[inpin_group_idx] |=3D select;=0A=
+        trace_aspeed_intc_pending_irq(name, inpin_group_idx,=0A=
+                                      s->pending[inpin_group_idx]);=0A=
     } else {=0A=
         /*=0A=
          * notify firmware which source interrupt are coming=0A=
          * by setting status register=0A=
          */=0A=
         s->regs[status_reg] =3D select;=0A=
-        trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx,=0A=
+        trace_aspeed_intc_trigger_irq(name, inpin_group_idx, outpin_group_=
idx,=0A=
                                       s->regs[status_reg]);=0A=
-        aspeed_intc_update(s, route, inpin_idx, outpin_idx, 1);=0A=
+        aspeed_intc_update(s, route, inpin_group_idx, outpin_group_idx, 1)=
;=0A=
     }=0A=
 }=0A=
 =0A=
@@ -189,21 +197,21 @@ static void aspeed_intc_set_irq_handler_multi_outpins=
(AspeedINTCState *s,=0A=
 {=0A=
     const char *name =3D object_get_typename(OBJECT(s));=0A=
     uint32_t status_reg;=0A=
-    int num_outpins;=0A=
-    int outpin_idx;=0A=
-    int inpin_idx;=0A=
+    int num_outpin_groups;=0A=
+    int outpin_group_idx;=0A=
+    int inpin_group_idx;=0A=
     int route;=0A=
     int i;=0A=
 =0A=
-    num_outpins =3D intc_irq->num_outpins;=0A=
+    num_outpin_groups =3D intc_irq->num_outpin_groups;=0A=
     status_reg =3D intc_irq->status_reg;=0A=
-    outpin_idx =3D intc_irq->outpin_idx;=0A=
-    inpin_idx =3D intc_irq->inpin_idx;=0A=
+    outpin_group_idx =3D intc_irq->outpin_group_idx;=0A=
+    inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
     route =3D intc_irq->route;=0A=
 =0A=
-    for (i =3D 0; i < num_outpins; i++) {=0A=
+    for (i =3D 0; i < num_outpin_groups; i++) {=0A=
         if (select & BIT(i)) {=0A=
-            if (s->mask[inpin_idx] & BIT(i) ||=0A=
+            if (s->mask[inpin_group_idx] & BIT(i) ||=0A=
                 s->regs[status_reg] & BIT(i)) {=0A=
                 /*=0A=
                  * a. mask bit is not 0 means in ISR mode sources interrup=
t=0A=
@@ -213,18 +221,20 @@ static void aspeed_intc_set_irq_handler_multi_outpins=
(AspeedINTCState *s,=0A=
                  *=0A=
                  * save source interrupt to pending bit.=0A=
                  */=0A=
-                 s->pending[inpin_idx] |=3D BIT(i);=0A=
-                 trace_aspeed_intc_pending_irq(name, inpin_idx,=0A=
-                                               s->pending[inpin_idx]);=0A=
+                 s->pending[inpin_group_idx] |=3D BIT(i);=0A=
+                 trace_aspeed_intc_pending_irq(name, inpin_group_idx,=0A=
+                                               s->pending[inpin_group_idx]=
);=0A=
             } else {=0A=
                 /*=0A=
                  * notify firmware which source interrupt are coming=0A=
                  * by setting status bit=0A=
                  */=0A=
                 s->regs[status_reg] |=3D BIT(i);=0A=
-                trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx =
+ i,=0A=
+                trace_aspeed_intc_trigger_irq(name, inpin_group_idx,=0A=
+                                              outpin_group_idx + i,=0A=
                                               s->regs[status_reg]);=0A=
-                aspeed_intc_update(s, route, inpin_idx, outpin_idx + i, 1)=
;=0A=
+                aspeed_intc_update(s, route, inpin_group_idx,=0A=
+                                   outpin_group_idx + i, 1);=0A=
             }=0A=
         }=0A=
     }=0A=
@@ -244,26 +254,26 @@ static void aspeed_intc_set_irq(void *opaque, int irq=
, int level)=0A=
     const AspeedINTCIRQ *intc_irq;=0A=
     uint32_t select =3D 0;=0A=
     uint32_t enable;=0A=
-    int num_outpins;=0A=
-    int inpin_idx;=0A=
+    int num_outpin_groups;=0A=
+    int inpin_group_idx;=0A=
     int i;=0A=
 =0A=
-    assert(irq < aic->num_inpins);=0A=
+    assert(irq < aic->num_inpin_groups);=0A=
 =0A=
     intc_irq =3D &aic->irq_table[irq];=0A=
-    num_outpins =3D intc_irq->num_outpins;=0A=
-    inpin_idx =3D intc_irq->inpin_idx;=0A=
-    trace_aspeed_intc_set_irq(name, inpin_idx, level);=0A=
-    enable =3D s->enable[inpin_idx];=0A=
+    num_outpin_groups =3D intc_irq->num_outpin_groups;=0A=
+    inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
+    trace_aspeed_intc_set_irq(name, inpin_group_idx, level);=0A=
+    enable =3D s->enable[inpin_group_idx];=0A=
 =0A=
-    aspeed_intc_drop_stale_pending(s, inpin_idx);=0A=
+    aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
 =0A=
     if (!level) {=0A=
         return;=0A=
     }=0A=
 =0A=
     for (i =3D 0; i < aic->num_lines; i++) {=0A=
-        if (s->orgates[inpin_idx].levels[i]) {=0A=
+        if (s->orgates[inpin_group_idx].levels[i]) {=0A=
             if (enable & BIT(i)) {=0A=
                 select |=3D BIT(i);=0A=
             }=0A=
@@ -275,7 +285,7 @@ static void aspeed_intc_set_irq(void *opaque, int irq, =
int level)=0A=
     }=0A=
 =0A=
     trace_aspeed_intc_select(name, select);=0A=
-    if (num_outpins > 1) {=0A=
+    if (num_outpin_groups > 1) {=0A=
         aspeed_intc_set_irq_handler_multi_outpins(s, intc_irq, select);=0A=
     } else {=0A=
         aspeed_intc_set_irq_handler(s, intc_irq, select);=0A=
@@ -291,12 +301,12 @@ static void aspeed_intc_enable_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
     uint32_t reg =3D offset >> 2;=0A=
     uint32_t old_enable;=0A=
     uint32_t change;=0A=
-    int inpin_idx;=0A=
+    int inpin_group_idx;=0A=
 =0A=
     intc_irq =3D aspeed_intc_get_irq(aic, reg);=0A=
-    inpin_idx =3D intc_irq->inpin_idx;=0A=
+    inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
 =0A=
-    assert(inpin_idx < aic->num_inpins);=0A=
+    assert(inpin_group_idx < aic->num_inpin_groups);=0A=
 =0A=
     /*=0A=
      * The enable registers are used to enable source interrupts.=0A=
@@ -305,17 +315,17 @@ static void aspeed_intc_enable_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
      */=0A=
 =0A=
     /* disable all source interrupt */=0A=
-    if (!data && !s->enable[inpin_idx]) {=0A=
+    if (!data && !s->enable[inpin_group_idx]) {=0A=
         s->regs[reg] =3D data;=0A=
         return;=0A=
     }=0A=
 =0A=
-    old_enable =3D s->enable[inpin_idx];=0A=
-    s->enable[inpin_idx] |=3D data;=0A=
+    old_enable =3D s->enable[inpin_group_idx];=0A=
+    s->enable[inpin_group_idx] |=3D data;=0A=
 =0A=
     /* enable new source interrupt */=0A=
-    if (old_enable !=3D s->enable[inpin_idx]) {=0A=
-        trace_aspeed_intc_enable(name, s->enable[inpin_idx]);=0A=
+    if (old_enable !=3D s->enable[inpin_group_idx]) {=0A=
+        trace_aspeed_intc_enable(name, s->enable[inpin_group_idx]);=0A=
         s->regs[reg] =3D data;=0A=
         return;=0A=
     }=0A=
@@ -323,11 +333,11 @@ static void aspeed_intc_enable_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
     /* mask and unmask source interrupt */=0A=
     change =3D s->regs[reg] ^ data;=0A=
     if (change & data) {=0A=
-        s->mask[inpin_idx] &=3D ~change;=0A=
-        trace_aspeed_intc_unmask(name, change, s->mask[inpin_idx]);=0A=
+        s->mask[inpin_group_idx] &=3D ~change;=0A=
+        trace_aspeed_intc_unmask(name, change, s->mask[inpin_group_idx]);=
=0A=
     } else {=0A=
-        s->mask[inpin_idx] |=3D change;=0A=
-        trace_aspeed_intc_mask(name, change, s->mask[inpin_idx]);=0A=
+        s->mask[inpin_group_idx] |=3D change;=0A=
+        trace_aspeed_intc_mask(name, change, s->mask[inpin_group_idx]);=0A=
     }=0A=
 =0A=
     s->regs[reg] =3D data;=0A=
@@ -340,8 +350,8 @@ static void aspeed_intc_status_handler(AspeedINTCState =
*s, hwaddr offset,=0A=
     const char *name =3D object_get_typename(OBJECT(s));=0A=
     const AspeedINTCIRQ *intc_irq;=0A=
     uint32_t reg =3D offset >> 2;=0A=
-    int outpin_idx;=0A=
-    int inpin_idx;=0A=
+    int outpin_group_idx;=0A=
+    int inpin_group_idx;=0A=
     int route;=0A=
 =0A=
     if (!data) {=0A=
@@ -350,11 +360,11 @@ static void aspeed_intc_status_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
     }=0A=
 =0A=
     intc_irq =3D aspeed_intc_get_irq(aic, reg);=0A=
-    outpin_idx =3D intc_irq->outpin_idx;=0A=
-    inpin_idx =3D intc_irq->inpin_idx;=0A=
+    outpin_group_idx =3D intc_irq->outpin_group_idx;=0A=
+    inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
     route =3D intc_irq->route;=0A=
 =0A=
-    assert(inpin_idx < aic->num_inpins);=0A=
+    assert(inpin_group_idx < aic->num_inpin_groups);=0A=
 =0A=
     /* clear status */=0A=
     s->regs[reg] &=3D ~data;=0A=
@@ -371,23 +381,24 @@ static void aspeed_intc_status_handler(AspeedINTCStat=
e *s, hwaddr offset,=0A=
 =0A=
     /* All source ISR execution are done */=0A=
     if (!s->regs[reg]) {=0A=
-        trace_aspeed_intc_all_isr_done(name, inpin_idx);=0A=
-        aspeed_intc_drop_stale_pending(s, inpin_idx);=0A=
-        if (s->pending[inpin_idx]) {=0A=
+        trace_aspeed_intc_all_isr_done(name, inpin_group_idx);=0A=
+        aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
+        if (s->pending[inpin_group_idx]) {=0A=
             /*=0A=
              * handle pending source interrupt=0A=
              * notify firmware which source interrupt are pending=0A=
              * by setting status register=0A=
              */=0A=
-            s->regs[reg] =3D s->pending[inpin_idx];=0A=
-            s->pending[inpin_idx] =3D 0;=0A=
-            trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx,=0A=
-                                          s->regs[reg]);=0A=
-            aspeed_intc_update(s, route, inpin_idx, outpin_idx, 1);=0A=
+            s->regs[reg] =3D s->pending[inpin_group_idx];=0A=
+            s->pending[inpin_group_idx] =3D 0;=0A=
+            trace_aspeed_intc_trigger_irq(name, inpin_group_idx,=0A=
+                                          outpin_group_idx, s->regs[reg]);=
=0A=
+            aspeed_intc_update(s, route, inpin_group_idx, outpin_group_idx=
, 1);=0A=
         } else {=0A=
             /* clear irq */=0A=
-            trace_aspeed_intc_clear_irq(name, inpin_idx, outpin_idx, 0);=
=0A=
-            aspeed_intc_update(s, route, inpin_idx, outpin_idx, 0);=0A=
+            trace_aspeed_intc_clear_irq(name, inpin_group_idx,=0A=
+                                        outpin_group_idx, 0);=0A=
+            aspeed_intc_update(s, route, inpin_group_idx, outpin_group_idx=
, 0);=0A=
         }=0A=
     }=0A=
 }=0A=
@@ -399,9 +410,9 @@ static void aspeed_intc_status_handler_multi_outpins(As=
peedINTCState *s,=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
     const AspeedINTCIRQ *intc_irq;=0A=
     uint32_t reg =3D offset >> 2;=0A=
-    int num_outpins;=0A=
-    int outpin_idx;=0A=
-    int inpin_idx;=0A=
+    int num_outpin_groups;=0A=
+    int outpin_group_idx;=0A=
+    int inpin_group_idx;=0A=
     int route;=0A=
     int i;=0A=
 =0A=
@@ -411,11 +422,11 @@ static void aspeed_intc_status_handler_multi_outpins(=
AspeedINTCState *s,=0A=
     }=0A=
 =0A=
     intc_irq =3D aspeed_intc_get_irq(aic, reg);=0A=
-    num_outpins =3D intc_irq->num_outpins;=0A=
-    outpin_idx =3D intc_irq->outpin_idx;=0A=
-    inpin_idx =3D intc_irq->inpin_idx;=0A=
+    num_outpin_groups =3D intc_irq->num_outpin_groups;=0A=
+    outpin_group_idx =3D intc_irq->outpin_group_idx;=0A=
+    inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
     route =3D intc_irq->route;=0A=
-    assert(inpin_idx < aic->num_inpins);=0A=
+    assert(inpin_group_idx < aic->num_inpin_groups);=0A=
 =0A=
     /* clear status */=0A=
     s->regs[reg] &=3D ~data;=0A=
@@ -430,26 +441,30 @@ static void aspeed_intc_status_handler_multi_outpins(=
AspeedINTCState *s,=0A=
         return;=0A=
     }=0A=
 =0A=
-    for (i =3D 0; i < num_outpins; i++) {=0A=
+    for (i =3D 0; i < num_outpin_groups; i++) {=0A=
         /* All source ISR executions are done from a specific bit */=0A=
         if (data & BIT(i)) {=0A=
-            trace_aspeed_intc_all_isr_done_bit(name, inpin_idx, i);=0A=
-            aspeed_intc_drop_stale_pending(s, inpin_idx);=0A=
-            if (s->pending[inpin_idx] & BIT(i)) {=0A=
+            trace_aspeed_intc_all_isr_done_bit(name, inpin_group_idx, i);=
=0A=
+            aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
+            if (s->pending[inpin_group_idx] & BIT(i)) {=0A=
                 /*=0A=
                  * Handle pending source interrupt.=0A=
                  * Notify firmware which source interrupt is pending=0A=
                  * by setting the status bit.=0A=
                  */=0A=
                 s->regs[reg] |=3D BIT(i);=0A=
-                s->pending[inpin_idx] &=3D ~BIT(i);=0A=
-                trace_aspeed_intc_trigger_irq(name, inpin_idx, outpin_idx =
+ i,=0A=
+                s->pending[inpin_group_idx] &=3D ~BIT(i);=0A=
+                trace_aspeed_intc_trigger_irq(name, inpin_group_idx,=0A=
+                                              outpin_group_idx + i,=0A=
                                               s->regs[reg]);=0A=
-                aspeed_intc_update(s, route, inpin_idx, outpin_idx + i, 1)=
;=0A=
+                aspeed_intc_update(s, route, inpin_group_idx,=0A=
+                                   outpin_group_idx + i, 1);=0A=
             } else {=0A=
                 /* clear irq for the specific bit */=0A=
-                trace_aspeed_intc_clear_irq(name, inpin_idx, outpin_idx + =
i, 0);=0A=
-                aspeed_intc_update(s, route, inpin_idx, outpin_idx + i, 0)=
;=0A=
+                trace_aspeed_intc_clear_irq(name, inpin_group_idx,=0A=
+                                            outpin_group_idx + i, 0);=0A=
+                aspeed_intc_update(s, route, inpin_group_idx,=0A=
+                                   outpin_group_idx + i, 0);=0A=
             }=0A=
         }=0A=
     }=0A=
@@ -716,8 +731,8 @@ static void aspeed_intc_instance_init(Object *obj)=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
     int i;=0A=
 =0A=
-    assert(aic->num_inpins <=3D ASPEED_INTC_MAX_INPINS);=0A=
-    for (i =3D 0; i < aic->num_inpins; i++) {=0A=
+    assert(aic->num_inpin_groups <=3D ASPEED_INTC_MAX_INPIN_GROUPS);=0A=
+    for (i =3D 0; i < aic->num_inpin_groups; i++) {=0A=
         object_initialize_child(obj, "intc-orgates[*]", &s->orgates[i],=0A=
                                 TYPE_OR_IRQ);=0A=
         object_property_set_int(OBJECT(&s->orgates[i]), "num-lines",=0A=
@@ -748,18 +763,18 @@ static void aspeed_intc_realize(DeviceState *dev, Err=
or **errp)=0A=
                           TYPE_ASPEED_INTC ".regs", aic->nr_regs << 2);=0A=
     sysbus_init_mmio(sbd, &s->iomem);=0A=
 =0A=
-    qdev_init_gpio_in(dev, aspeed_intc_set_irq, aic->num_inpins);=0A=
+    qdev_init_gpio_in(dev, aspeed_intc_set_irq, aic->num_inpin_groups);=0A=
 =0A=
-    for (i =3D 0; i < aic->num_inpins; i++) {=0A=
+    for (i =3D 0; i < aic->num_inpin_groups; i++) {=0A=
         if (!qdev_realize(DEVICE(&s->orgates[i]), NULL, errp)) {=0A=
             return;=0A=
         }=0A=
     }=0A=
 =0A=
     for (i =3D 0; i < aic->num_routes; i++) {=0A=
-        qdev_init_gpio_out_named(dev, s->output_pins[i],=0A=
+        qdev_init_gpio_out_named(dev, s->outpin_groups[i],=0A=
                                  aic->outpin_group_names[i],=0A=
-                                 aic->num_outpins);=0A=
+                                 aic->num_outpin_groups);=0A=
     }=0A=
 }=0A=
 =0A=
@@ -788,7 +803,7 @@ static void aspeed_intc_class_init(ObjectClass *klass, =
const void *data)=0A=
     aic->num_routes =3D ARRAY_SIZE(aspeed_intc_outpin_group_names);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700_intc_irqs[ASPEED_INTC_MAX_INPINS] =3D {=
=0A=
+static AspeedINTCIRQ aspeed_2700_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =
=3D {=0A=
     {0, 0, 10, R_GICINT192_201_EN, R_GICINT192_201_STATUS,=0A=
      ASPEED_INTC_ROUTE_PSP},=0A=
 };=0A=
@@ -800,14 +815,15 @@ static void aspeed_2700_intc_class_init(ObjectClass *=
klass, const void *data)=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 INTC Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 1;=0A=
-    aic->num_outpins =3D 10;=0A=
+    aic->num_inpin_groups =3D 1;=0A=
+    aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x1B08 >> 2;=0A=
     aic->irq_table =3D aspeed_2700_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intc_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700_intcioexp2_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
+static AspeedINTCIRQ=0A=
+aspeed_2700_intcioexp2_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
     {0, 8, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {1, 9, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
 };=0A=
@@ -820,15 +836,16 @@ static void aspeed_2700_intcioexp2_class_init(ObjectC=
lass *klass,=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 IOEXP2 INTC Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 2;=0A=
-    aic->num_outpins =3D 10;=0A=
+    aic->num_inpin_groups =3D 2;=0A=
+    aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x158 >> 2;=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcioexp2_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcioexp2_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700_intcioexp1_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
+static AspeedINTCIRQ=0A=
+aspeed_2700_intcioexp1_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
     {0, 6, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {1, 7, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
 };=0A=
@@ -841,15 +858,15 @@ static void aspeed_2700_intcioexp1_class_init(ObjectC=
lass *klass,=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 IOEXP1 INTC Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 2;=0A=
-    aic->num_outpins =3D 10;=0A=
+    aic->num_inpin_groups =3D 2;=0A=
+    aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x158 >> 2;=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcioexp1_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcioexp1_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700_intcio_irqs[ASPEED_INTC_MAX_INPINS] =3D {=
=0A=
+static AspeedINTCIRQ aspeed_2700_intcio_irqs[ASPEED_INTC_MAX_INPIN_GROUPS]=
 =3D {=0A=
     {0, 0, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {1, 1, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {2, 2, 1, R_GICINT194_EN, R_GICINT194_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
@@ -865,15 +882,15 @@ static void aspeed_2700_intcio_class_init(ObjectClass=
 *klass, const void *data)=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 INTC IO Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 6;=0A=
-    aic->num_outpins =3D 6;=0A=
+    aic->num_inpin_groups =3D 6;=0A=
+    aic->num_outpin_groups =3D 6;=0A=
     aic->nr_regs =3D 0x158 >> 2;=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcio_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcio_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700ssp_intc_irqs[ASPEED_INTC_MAX_INPINS] =3D =
{=0A=
+static AspeedINTCIRQ aspeed_2700ssp_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS=
] =3D {=0A=
     {0, 0, 10, R_SSPINT160_169_EN, R_SSPINT160_169_STATUS,=0A=
      ASPEED_INTC_ROUTE_SSP},=0A=
 };=0A=
@@ -885,15 +902,16 @@ static void aspeed_2700ssp_intc_class_init(ObjectClas=
s *klass, const void *data)=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 SSP INTC Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 1;=0A=
-    aic->num_outpins =3D 10;=0A=
+    aic->num_inpin_groups =3D 1;=0A=
+    aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x2B08 >> 2;=0A=
     aic->reg_ops =3D &aspeed_ssp_intc_ops;=0A=
     aic->irq_table =3D aspeed_2700ssp_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700ssp_intc_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700ssp_intcio_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
+static AspeedINTCIRQ=0A=
+aspeed_2700ssp_intcio_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
     {0, 0, 1, R_SSPINT160_EN, R_SSPINT160_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
     {1, 1, 1, R_SSPINT161_EN, R_SSPINT161_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
     {2, 2, 1, R_SSPINT162_EN, R_SSPINT162_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
@@ -910,15 +928,15 @@ static void aspeed_2700ssp_intcio_class_init(ObjectCl=
ass *klass,=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 SSP INTC IO Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 6;=0A=
-    aic->num_outpins =3D 6;=0A=
+    aic->num_inpin_groups =3D 6;=0A=
+    aic->num_outpin_groups =3D 6;=0A=
     aic->nr_regs =3D 0x1d8 >> 2;=0A=
     aic->reg_ops =3D &aspeed_ssp_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700ssp_intcio_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700ssp_intcio_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700tsp_intc_irqs[ASPEED_INTC_MAX_INPINS] =3D =
{=0A=
+static AspeedINTCIRQ aspeed_2700tsp_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS=
] =3D {=0A=
     {0, 0, 10, R_TSPINT160_169_EN, R_TSPINT160_169_STATUS,=0A=
      ASPEED_INTC_ROUTE_TSP},=0A=
 };=0A=
@@ -930,15 +948,16 @@ static void aspeed_2700tsp_intc_class_init(ObjectClas=
s *klass, const void *data)=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 TSP INTC Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 1;=0A=
-    aic->num_outpins =3D 10;=0A=
+    aic->num_inpin_groups =3D 1;=0A=
+    aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x3B08 >> 2;=0A=
     aic->reg_ops =3D &aspeed_tsp_intc_ops;=0A=
     aic->irq_table =3D aspeed_2700tsp_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700tsp_intc_irqs);=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700tsp_intcio_irqs[ASPEED_INTC_MAX_INPINS] =
=3D {=0A=
+static AspeedINTCIRQ=0A=
+aspeed_2700tsp_intcio_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
     {0, 0, 1, R_TSPINT160_EN, R_TSPINT160_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
     {1, 1, 1, R_TSPINT161_EN, R_TSPINT161_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
     {2, 2, 1, R_TSPINT162_EN, R_TSPINT162_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
@@ -955,8 +974,8 @@ static void aspeed_2700tsp_intcio_class_init(ObjectClas=
s *klass,=0A=
 =0A=
     dc->desc =3D "ASPEED 2700 TSP INTC IO Controller";=0A=
     aic->num_lines =3D 32;=0A=
-    aic->num_inpins =3D 6;=0A=
-    aic->num_outpins =3D 6;=0A=
+    aic->num_inpin_groups =3D 6;=0A=
+    aic->num_outpin_groups =3D 6;=0A=
     aic->nr_regs =3D 0x258 >> 2;=0A=
     aic->reg_ops =3D &aspeed_tsp_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700tsp_intcio_irqs;=0A=
diff --git a/hw/intc/trace-events b/hw/intc/trace-events=0A=
index 003924ddb4..ab3442d050 100644=0A=
--- a/hw/intc/trace-events=0A=
+++ b/hw/intc/trace-events=0A=
@@ -82,17 +82,17 @@ aspeed_vic_write(uint64_t offset, unsigned size, uint32=
_t data) "To 0x%" PRIx64=0A=
 # aspeed_intc.c=0A=
 aspeed_intc_read(const char *s, uint64_t offset, unsigned size, uint32_t v=
alue) "%s: From 0x%" PRIx64 " of size %u: 0x%" PRIx32=0A=
 aspeed_intc_write(const char *s, uint64_t offset, unsigned size, uint32_t =
data) "%s: To 0x%" PRIx64 " of size %u: 0x%" PRIx32=0A=
-aspeed_intc_set_irq(const char *s, int inpin_idx, int level) "%s: Set IRQ =
%d: %d"=0A=
-aspeed_intc_clear_irq(const char *s, int inpin_idx, int outpin_idx, int le=
vel) "%s: Clear IRQ %d-%d: %d"=0A=
-aspeed_intc_update_irq(const char *s, int inpin_idx, int outpin_idx, int l=
evel) "%s: Update IRQ: %d-%d: %d"=0A=
-aspeed_intc_pending_irq(const char *s, int inpin_idx, uint32_t value) "%s:=
 Pending IRQ: %d: 0x%x"=0A=
-aspeed_intc_trigger_irq(const char *s, int inpin_idx, int outpin_idx, uint=
32_t value) "%s: Trigger IRQ: %d-%d: 0x%x"=0A=
-aspeed_intc_all_isr_done(const char *s, int inpin_idx) "%s: All source ISR=
 execution are done: %d"=0A=
+aspeed_intc_set_irq(const char *s, int inpin_group_idx, int level) "%s: Se=
t IRQ %d: %d"=0A=
+aspeed_intc_clear_irq(const char *s, int inpin_group_idx, int outpin_group=
_idx, int level) "%s: Clear IRQ %d-%d: %d"=0A=
+aspeed_intc_update_irq(const char *s, int inpin_group_idx, int outpin_grou=
p_idx, int level) "%s: Update IRQ: %d-%d: %d"=0A=
+aspeed_intc_pending_irq(const char *s, int inpin_group_idx, uint32_t value=
) "%s: Pending IRQ: %d: 0x%x"=0A=
+aspeed_intc_trigger_irq(const char *s, int inpin_group_idx, int outpin_gro=
up_idx, uint32_t value) "%s: Trigger IRQ: %d-%d: 0x%x"=0A=
+aspeed_intc_all_isr_done(const char *s, int inpin_group_idx) "%s: All sour=
ce ISR execution are done: %d"=0A=
 aspeed_intc_enable(const char *s, uint32_t value) "%s: Enable: 0x%x"=0A=
 aspeed_intc_select(const char *s, uint32_t value) "%s: Select: 0x%x"=0A=
 aspeed_intc_mask(const char *s, uint32_t change, uint32_t value) "%s: Mask=
: 0x%x: 0x%x"=0A=
 aspeed_intc_unmask(const char *s, uint32_t change, uint32_t value) "%s: Un=
Mask: 0x%x: 0x%x"=0A=
-aspeed_intc_all_isr_done_bit(const char *s, int inpin_idx, int bit) "%s: A=
ll source ISR execution are done from specific bit: %d-%d"=0A=
+aspeed_intc_all_isr_done_bit(const char *s, int inpin_group_idx, int bit) =
"%s: All source ISR execution are done from specific bit: %d-%d"=0A=
 =0A=
 # arm_gic.c=0A=
 gic_enable_irq(int irq) "irq %d enabled"=0A=
-- =0A=
2.43.0=0A=

