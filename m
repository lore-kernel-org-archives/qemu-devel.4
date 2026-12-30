Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC7F606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=NOVAy9Ai
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcI-00083h-KW; Wed, 30 Dec 2026 00:52:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZW-0004yA-0l; Wed, 30 Dec 2026 00:50:03 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZT-0005QJ-DW; Wed, 30 Dec 2026 00:50:01 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ds1E7v32d9owmCQkXzd3E/B/b5Ylg9yzQZD1MQN0tW8/tev08DeBTAEF2Cfv1bxa+p+qlH+LS02tvrPys3gPbRSJ99J7TAMKc7sc2BY2JQ4sb+k1GLOtd9SpkwAWIIBEyZSoDXq/x3OYIzhg70gOVUYEIBcFIAUOHCwaN+UlzNG5fGOoUFYE/EWSQuN+w79w7sBlwiGYgeRg8iTcdP1jxtA8ca0MQ84cR6icdczdAz8Ns2oKXk9EPxoEZ5ePP62U/mirlrhdtuvsfm+TexBId+75lCPk9kxSBT5NIEycmSjocvxR7J6XMIkwcCiCRkOOGI1KfTwaL4a5mjOZiH0Amw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bhl8i80FECgUNImTqtdsPOnDTZn0ee9HMbuTQ5jovWg=;
 b=TwsKj/P+nFz6ar6vlSD47Qa1TejTS1iHqfSdqdyxcwgnziy/LmYJaCeeTBKbyHAOPvLnxixL2EXAr+XE2d/fjk1eZlBgvktoZV42tYd/5z0wUXmNRB8O6Bu9gZYpsXe0l0vrc2oxd5PMlaPjNcvhdvkKN4bvijZ3nFAiZ+u/SECLoXkHGdGK3s2wOcSlg99BL2bq84FjeDtUBrzhhM27+3cSP56BNYGb2P7xh2K0UfPoE1rSkAyiHcjkTeXYNxNDrSW0PzdlexuWPrOOZT2LB0bqNkmNq/BjrjWOQS6speYntUGXAKGbVs52KZ50x3durwL4Ddo6mOowYmqwXlGboA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bhl8i80FECgUNImTqtdsPOnDTZn0ee9HMbuTQ5jovWg=;
 b=NOVAy9Ai/17W+g3oAP7VWc6yAmiWBKB8n6k8OA0VqHQroNRy8PbYVRZyLLpHvfl3M/RKMcgFq+Hzc9qxyGt3vnqQXb1lTOboAe6h8dVGYH7OWvtxMtRbL4BcpPRrRl8AYhj8KZVxCgY+5pIq6lCk3gnZZ93eZc4HazesIAatCq6c03eCUalS2WYw4sU4ZKJ+S/lyBjpCAjuJ1Z9o7c/trAaaHhgBuEC0+wZ1SuJe7QTlYYdXyoUbC3730xRP1c/JOcvhA4RUS5s5/CQ08xB3hX2SCupeE/yWgfqBxO5S19G/0uRLpDH2A8W/4AqPVjpRQVR3264uqZ5at/vLhfNf/w==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KU2PPF092A20C67.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:52 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:52 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 10/27] hw/intc/aspeed_intc: Add routing to the AST2700 INTC
Thread-Topic: [PATCH v1 10/27] hw/intc/aspeed_intc: Add routing to the AST2700
 INTC
Thread-Index: AQHdmCGX067SUxkpKE2GVfAFB4q2/Q==
Date: Wed, 30 Dec 2026 05:49:52 +0000
Message-ID: <20261230054939.2760302-11-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KU2PPF092A20C67:EE_
x-ms-publictraffictype: Email
client-request-id: 61c43147-0027-429d-adc8-3336b210f700
request-id: 10c12c7e-dec5-4296-ee5e-08df6638b98d
x-ms-office365-filtering-correlation-id: 10c12c7e-dec5-4296-ee5e-08df6638b98d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021123027099003|261022105027099003|261021121427099003|261009223327099003|261026140227099003|261026121527099003|261009221227099003|261009221727099003|261009220027099003|261009223027099003|261028144727099003|261102123227099003|56012099006|3023799007;
x-microsoft-antispam-message-info: YeUeRvUF88JG9bQmVhZzhz3iWEscLJldDGc0IePRY3hrHTiilWRf/csjACn+L27mRb4Alf/TwZxFNT0NTBA7V79aVnDzq8BuC9y3bb4YVm8jn+3d8dFrkP5CtySOyHu4lL9rpIicc2qyX3tFA+eOXpvOrZ4jOPHLmEap9yud7xMl9QTCPEBO0jlAFxVBzBFb+lhnIuIw5Xuate8Hr33uEmh0IlaOGWcuQSk6uu/cpTax6CSjVxw9qvw9z0/v6eHmjsmhHJ1yPEfHTBJSJPLUvbEXbb10JFbER2MGd/MPqoKBfIRiZGCuLDYNTPVEx8jiSzGVKY8MOogIywd7g5su0dQEjnTTEGdFiwtTJ5R9hPUXUexRfFWbcd3ZcBU1vhTKV8QtXiNI/UAmRS9bV+k9qvO/OyuK0TMKsBu0lLjEkYPNgoN4vO/0y8QTswMSuenG8Jh3fl4f5/+K3gG7vxVpGV0fOF47bVR3BquhZSzbPZ7TkVxB5+6ytOzMKiUD5c+EOLnhot2TuaSpfcUd7ejE+jZoqizVNIbhCiwt45brn+jRE9zwnx8HeMMCrxeOt0VSZSleZWdVsJhwt/dIS4w0o7uRYWG1e7WnVj0BYD4rH3+x6FplZzb97XZEScyRvC1KWpF1gaWt7TydNuZzJ7OD5HxgS+qoB3FBSeAEiBiGj2/Iydg51GjeKSqzJpoY9n2JC66oB25ycXsb+J+eRbF2oelL+ge1/+o3bXTFa1tD3/k=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223327099003)(261026140227099003)(261026121527099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?rEFep+xbMqo/ZTg4CQhX5xP0sIb+PhvX74e/Cns5Y47otbEZE84VW4rUEB?=
 =?iso-8859-1?Q?RDVxkuTETjXBADikWWdD0BDucQ/FQARdSHCuB0i9lI05Ybh6tICD01cgrB?=
 =?iso-8859-1?Q?CESiQKUZxgx5qGlSbotiyWyMvbXldR0RRUz8ZNrft89xWXZj81DFpFMdfx?=
 =?iso-8859-1?Q?15RlgVNlk3ZVX9ltdJe50rTLa0mnwtMonF4dgf9Q12bm5tj5DjyWNxSvfs?=
 =?iso-8859-1?Q?9ZmKSfLilQj0GOTRnt6r17LwUNRNWoaB51MJPEKpZniSrh8i+MnKSAItR4?=
 =?iso-8859-1?Q?zsBqscL84WXixJa0i/awYLo5WLDpeXVRue/Yx/R6Tsh45fJo6bvN0ubvBG?=
 =?iso-8859-1?Q?adiXpISguxZbEGeNBjQly0t8FnbIwahYKgP0/kL78GX3Dh/lqt5B6uN9Bq?=
 =?iso-8859-1?Q?rGjzTIYf3Eh0LFYdjsAF4XMeJrK8e+wCTvVqoMwpgnDQ+MYMfCQakYKegp?=
 =?iso-8859-1?Q?Dcw9WZ4ITke8tciDR+1lKl8ScQA+/mpSpkS+cKbswEstPJiM+OS+K6SSE6?=
 =?iso-8859-1?Q?eE+5VoUqMyH4LNb+GeLZp/2N8CuwisomD4rt4VKG2elE4bPdNrrOIptMyQ?=
 =?iso-8859-1?Q?FR2hmLq4WqxMkVKSr/Prm5k2Vngw2sqB5Yy63kjBt5NRgxu7Fpd3oLyLJ0?=
 =?iso-8859-1?Q?OuXpLt6dVzFLvcRT/hya0TodwDIEJgSVG1X43BdfUKSwnAPp+4p9HTGatG?=
 =?iso-8859-1?Q?eQIlmEtCWhwbIHgk+gEV4XZAyznnfp9VFZOzPH4p+0n24tQKvQ9n/iTpNL?=
 =?iso-8859-1?Q?FJ+6ZZz6ebokowZltwMWBaruXausUNu7ETSvaWg/dGUpSjHffhq9hWuKYx?=
 =?iso-8859-1?Q?bg+yTzg/hx1zA+RotcKPwLmS9tFg1J/korRTuHxh5kWRomy347fIuWEe2N?=
 =?iso-8859-1?Q?bdKGHuDy+GPOfldtEFmgKXdCpESwwhWsRG1ZAkopauClugdMdKBu2Y5mE8?=
 =?iso-8859-1?Q?zlAJBAf0juvHOb57Gjqwjcz82Jxqlg7rdZkFEXvO77p9W1C96AaGamn+Td?=
 =?iso-8859-1?Q?5Qzi3ACtQKwffn1F6OrnHTGk4tDdxApN4qzCN7U99Z4YDR8zMHpxERwh0u?=
 =?iso-8859-1?Q?ILlbNPcFZxiH5UPi+W8lQJ+9xV82vv4JRDnNEmwQu6pvmPwQwX7rMWOght?=
 =?iso-8859-1?Q?bEFeQhmSiqXmgR7RyrlH2ChhAp8eG6YhoE2rLEiwqo53ttG5kBbsADSzA2?=
 =?iso-8859-1?Q?BUUA3bL6gGgLXJvreFeJHE7WPfl5qXPRyPk7poAURXBtPKU1nBxBaUq1Yu?=
 =?iso-8859-1?Q?f4tn33IeuBejzjHfetG+VOLJvElgkBNwBAlDmX7hahu4feYC/5sMe9zZ9E?=
 =?iso-8859-1?Q?GuKdbSTRJrKpNnVJ6VE+rSGUk6VXyhtwff/Y5JOIo1eU/lWPOy1iRWo+tK?=
 =?iso-8859-1?Q?kHbsXBltEL8ONUiYvSfMmnuFJCRCaXCkbeBB3Ob+bfHoNRF6v9DoJJR6LV?=
 =?iso-8859-1?Q?pf8cj7V7M0sohaOFqfRRT9j1PwC8B5x9N04iOQR6BnwsamUzbnPxYgoEHr?=
 =?iso-8859-1?Q?KJYYw2DZw4m8WdteCyJlRdhWP016QZvGUxLB3TdNDOBbubFaQj0dBxPoFi?=
 =?iso-8859-1?Q?ZatB5TVB9Xfc1Se/+f+gqG+gdU7ZSauW3h9lROHB+oflLKq76da+1o6vJo?=
 =?iso-8859-1?Q?QSINXvGWUwsInLYXeoXzk+/2ToZ1zwIEVEfgTIyqe3FI50Ls1C3/BJwjYv?=
 =?iso-8859-1?Q?NZ8FnLQIPam4couqgd043RqFOfH6ze4S+uQPVpxnbSctX3A+Yp0pU9zj83?=
 =?iso-8859-1?Q?DnBy+9zSAjgEppdZnd981b2VYl9pBwqxVbXp3Jyhrl/3wLQdysNrgwP36y?=
 =?iso-8859-1?Q?7Ftjkkd4Qw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10c12c7e-dec5-4296-ee5e-08df6638b98d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:52.6812 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tz3Vwuzv+o7kN9eWtMNL+LfpjDG8csEw1BPz+Eu05F5FQSgDgyCwKYNoBcTPWDIpfZofUyHPgdnHzt6ydDdoHKyd3FDXjYgB+w8dI0Nz0bA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPF092A20C67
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

INT0 to INT127 also have route registers, in INTC:=0A=
=0A=
  0: PSP (default)=0A=
  1: SSP=0A=
  2: TSP=0A=
=0A=
QEMU connects these interrupts to the GIC of the PSP and does not use INTC.=
=0A=
So the SSP and the TSP cannot get them.=0A=
=0A=
Connect INT0 to INT127 to the new input pins "int-in" of INTC. INTC checks=
=0A=
the route registers and uses the output pins of the selected processor:=0A=
=0A=
  PSP: "psp-int-out"=0A=
  SSP: "ssp-int-out"=0A=
  TSP: "tsp-int-out"=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |  10 +++=0A=
 hw/arm/aspeed_ast27x0.c       |  12 +++-=0A=
 hw/intc/aspeed_intc.c         | 123 ++++++++++++++++++++++++++++++++++=0A=
 hw/intc/trace-events          |   1 +=0A=
 4 files changed, 145 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index 08785ffd91..cb29babf9f 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -25,6 +25,9 @@ OBJECT_DECLARE_TYPE(AspeedINTCState, AspeedINTCClass, ASP=
EED_INTC)=0A=
 =0A=
 #define ASPEED_INTC_MAX_INPIN_GROUPS 10=0A=
 #define ASPEED_INTC_MAX_OUTPIN_GROUPS 10=0A=
+/* INT0 to INT127 */=0A=
+#define ASPEED_INTC_MAX_INPINS 128=0A=
+#define ASPEED_INTC_MAX_OUTPINS 128=0A=
 =0A=
 enum {=0A=
     ASPEED_INTC_ROUTE_PSP,=0A=
@@ -62,6 +65,9 @@ struct AspeedINTCState {=0A=
     uint32_t enable[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_INPIN_GROUPS];=
=0A=
     uint32_t mask[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
     uint32_t pending[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_INPIN_GROUPS];=
=0A=
+=0A=
+    uint32_t inpin_levels[BITS_TO_U32S(ASPEED_INTC_MAX_INPINS)];=0A=
+    qemu_irq output_pins[ASPEED_INTC_ROUTE_NUM][ASPEED_INTC_MAX_OUTPINS];=
=0A=
 };=0A=
 =0A=
 struct AspeedINTCClass {=0A=
@@ -71,12 +77,16 @@ struct AspeedINTCClass {=0A=
     uint32_t num_inpin_groups;=0A=
     uint32_t num_outpin_groups;=0A=
     uint32_t num_routes;=0A=
+    uint32_t num_inpins;=0A=
+    uint32_t num_outpins;=0A=
     uint64_t nr_regs;=0A=
     const MemoryRegionOps *reg_ops;=0A=
     const AspeedINTCIRQ *irq_table;=0A=
     int irq_table_count;=0A=
     const char * const *inpin_group_names;=0A=
     const char * const *outpin_group_names;=0A=
+    const char *inpin_name;=0A=
+    const char * const *outpin_names;=0A=
     bool has_group_route_regs;=0A=
 };=0A=
 =0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index fa13a7e307..6aa48a84d6 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -287,7 +287,9 @@ static qemu_irq aspeed_soc_ast2700_get_irq(AspeedSoCSta=
te *s, int dev)=0A=
         }=0A=
     }=0A=
 =0A=
-    return qdev_get_gpio_in(DEVICE(&a->gic), sc->irqmap[dev]);=0A=
+    aic =3D ASPEED_INTC_GET_CLASS(&a->intc[0]);=0A=
+    return qdev_get_gpio_in_named(DEVICE(&a->intc[0]), aic->inpin_name,=0A=
+                                  sc->irqmap[dev]);=0A=
 }=0A=
 =0A=
 static qemu_irq aspeed_soc_ast2700_get_irq_index(AspeedSoCState *s, int de=
v,=0A=
@@ -763,6 +765,14 @@ static void aspeed_soc_ast2700_realize(DeviceState *de=
v, Error **errp)=0A=
     aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intcioexp[1]), 0,=0A=
                     sc->memmap[ASPEED_DEV_IOEXP1_INTCIO]);=0A=
 =0A=
+    /* INTC -> GIC0 - GIC127 */=0A=
+    for (i =3D 0; i < ic->num_outpins; i++) {=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&a->gic), i);=0A=
+        qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
+                                    ic->outpin_names[ASPEED_INTC_ROUTE_PSP=
],=0A=
+                                    i, irq);=0A=
+    }=0A=
+=0A=
     /* INTC -> GIC192 - GIC201 */=0A=
     for (i =3D 0; i < ic->num_outpin_groups; i++) {=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->gic), ast2700_gic_intcmap[i].i=
rq);=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index 253af6bdc3..e1518cc826 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -20,6 +20,18 @@=0A=
 REG32(PSP_SWINT_STATUS,         0x014)=0A=
 REG32(SSP_SWINT_STATUS,         0x024)=0A=
 REG32(TSP_SWINT_STATUS,         0x034)=0A=
+REG32(INTC_ROUTE_SEL0_0,        0x200)=0A=
+REG32(INTC_ROUTE_SEL0_1,        0x204)=0A=
+REG32(INTC_ROUTE_SEL0_2,        0x208)=0A=
+REG32(INTC_ROUTE_SEL0_3,        0x20C)=0A=
+REG32(INTC_ROUTE_SEL1_0,        0x300)=0A=
+REG32(INTC_ROUTE_SEL1_1,        0x304)=0A=
+REG32(INTC_ROUTE_SEL1_2,        0x308)=0A=
+REG32(INTC_ROUTE_SEL1_3,        0x30C)=0A=
+REG32(INTC_ROUTE_SEL2_0,        0x400)=0A=
+REG32(INTC_ROUTE_SEL2_1,        0x404)=0A=
+REG32(INTC_ROUTE_SEL2_2,        0x408)=0A=
+REG32(INTC_ROUTE_SEL2_3,        0x40C)=0A=
 REG32(GICINT192_201_EN,         0x1B00)=0A=
 REG32(GICINT192_201_STATUS,     0x1B04)=0A=
 REG32(SSPINT160_169_EN,         0x2B00)=0A=
@@ -102,6 +114,14 @@ static const char * const aspeed_intc_outpin_group_nam=
es[] =3D {=0A=
 QEMU_BUILD_BUG_ON(ARRAY_SIZE(aspeed_intc_outpin_group_names) !=3D=0A=
                   ASPEED_INTC_ROUTE_NUM);=0A=
 =0A=
+static const char * const aspeed_intc_outpin_names[] =3D {=0A=
+    [ASPEED_INTC_ROUTE_PSP] =3D "psp-int-out",=0A=
+    [ASPEED_INTC_ROUTE_SSP] =3D "ssp-int-out",=0A=
+    [ASPEED_INTC_ROUTE_TSP] =3D "tsp-int-out",=0A=
+};=0A=
+QEMU_BUILD_BUG_ON(ARRAY_SIZE(aspeed_intc_outpin_names) !=3D=0A=
+                  ASPEED_INTC_ROUTE_NUM);=0A=
+=0A=
 static const AspeedINTCIRQ *aspeed_intc_get_irq(AspeedINTCClass *aic,=0A=
                                                 uint32_t reg)=0A=
 {=0A=
@@ -367,6 +387,53 @@ static void aspeed_intc_set_irq(void *opaque, int irq,=
 int level)=0A=
     }=0A=
 }=0A=
 =0A=
+/*=0A=
+ * INT0 to INT127 are not in a group, so they have no enable and status=0A=
+ * registers. Each one goes to the same pin number of the selected process=
or.=0A=
+ */=0A=
+static void aspeed_intc_set_irq_no_group(void *opaque, int irq, int level)=
=0A=
+{=0A=
+    AspeedINTCState *s =3D ASPEED_INTC(opaque);=0A=
+    AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
+    const char *name =3D object_get_typename(OBJECT(s));=0A=
+    int sel_idx =3D irq / aic->num_lines;=0A=
+    int bit =3D irq % aic->num_lines;=0A=
+    uint32_t sel0;=0A=
+    uint32_t sel1;=0A=
+    uint32_t sel2;=0A=
+    uint32_t sel;=0A=
+    int i;=0A=
+=0A=
+    if (level) {=0A=
+        s->inpin_levels[sel_idx] |=3D BIT(bit);=0A=
+    } else {=0A=
+        s->inpin_levels[sel_idx] &=3D ~BIT(bit);=0A=
+    }=0A=
+=0A=
+    /*=0A=
+     * The route (sel) has 3 bits, one bit in each register. For example,=
=0A=
+     * INT40 is bit 8 of register 1:=0A=
+     *=0A=
+     *   sel0: bit 8 of INTC_ROUTE_SEL0_1=0A=
+     *   sel1: bit 8 of INTC_ROUTE_SEL1_1=0A=
+     *   sel2: bit 8 of INTC_ROUTE_SEL2_1=0A=
+     */=0A=
+    sel0 =3D extract32(s->regs[R_INTC_ROUTE_SEL0_0 + sel_idx], bit, 1);=0A=
+    sel1 =3D extract32(s->regs[R_INTC_ROUTE_SEL1_0 + sel_idx], bit, 1);=0A=
+    sel2 =3D extract32(s->regs[R_INTC_ROUTE_SEL2_0 + sel_idx], bit, 1);=0A=
+    sel =3D sel2 << 2 | sel1 << 1 | sel0;=0A=
+    trace_aspeed_intc_set_irq_no_group(name, irq, level, sel);=0A=
+=0A=
+    /* Only the selected processor gets the interrupt, clear the others */=
=0A=
+    for (i =3D 0; i < aic->num_routes; i++) {=0A=
+        if (i =3D=3D sel) {=0A=
+            qemu_set_irq(s->output_pins[i][irq], level);=0A=
+        } else {=0A=
+            qemu_set_irq(s->output_pins[i][irq], 0);=0A=
+        }=0A=
+    }=0A=
+}=0A=
+=0A=
 static void aspeed_intc_enable_handler(AspeedINTCState *s, hwaddr offset,=
=0A=
                                        uint64_t data)=0A=
 {=0A=
@@ -547,6 +614,19 @@ static void aspeed_intc_status_handler_multi_outpins(A=
speedINTCState *s,=0A=
     }=0A=
 }=0A=
 =0A=
+static void aspeed_intc_route_handler_no_group(AspeedINTCState *s, int sel=
_idx)=0A=
+{=0A=
+    AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
+    int irq =3D sel_idx * aic->num_lines;=0A=
+    int i;=0A=
+=0A=
+    for (i =3D 0; i < aic->num_lines; i++) {=0A=
+        if (s->inpin_levels[sel_idx] & BIT(i)) {=0A=
+            aspeed_intc_set_irq_no_group(s, irq + i, 1);=0A=
+        }=0A=
+    }=0A=
+}=0A=
+=0A=
 static void aspeed_intc_route_handler(AspeedINTCState *s,=0A=
                                       AspeedINTCInpinGroup *inpin_group)=
=0A=
 {=0A=
@@ -588,6 +668,30 @@ static void aspeed_intc_write(void *opaque, hwaddr off=
set, uint64_t data,=0A=
     case R_TSP_SWINT_STATUS:=0A=
         s->regs[reg] &=3D ~data;=0A=
         break;=0A=
+    case R_INTC_ROUTE_SEL0_0:=0A=
+    case R_INTC_ROUTE_SEL1_0:=0A=
+    case R_INTC_ROUTE_SEL2_0:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler_no_group(s, 0);=0A=
+        break;=0A=
+    case R_INTC_ROUTE_SEL0_1:=0A=
+    case R_INTC_ROUTE_SEL1_1:=0A=
+    case R_INTC_ROUTE_SEL2_1:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler_no_group(s, 1);=0A=
+        break;=0A=
+    case R_INTC_ROUTE_SEL0_2:=0A=
+    case R_INTC_ROUTE_SEL1_2:=0A=
+    case R_INTC_ROUTE_SEL2_2:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler_no_group(s, 2);=0A=
+        break;=0A=
+    case R_INTC_ROUTE_SEL0_3:=0A=
+    case R_INTC_ROUTE_SEL1_3:=0A=
+    case R_INTC_ROUTE_SEL2_3:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler_no_group(s, 3);=0A=
+        break;=0A=
     case R_GICINT192_201_EN:=0A=
     case R_SSPINT160_169_EN:=0A=
     case R_TSPINT160_169_EN:=0A=
@@ -911,6 +1015,13 @@ static void aspeed_intc_realize(DeviceState *dev, Err=
or **errp)=0A=
                           TYPE_ASPEED_INTC ".regs", aic->nr_regs << 2);=0A=
     sysbus_init_mmio(sbd, &s->iomem);=0A=
 =0A=
+    /* Input pins of the interrupts that are not in a group */=0A=
+    if (aic->num_inpins) {=0A=
+        qdev_init_gpio_in_named(dev, aspeed_intc_set_irq_no_group,=0A=
+                                aic->inpin_name, aic->num_inpins);=0A=
+    }=0A=
+=0A=
+    /* Input pins of the groups, each group has num_lines input pins */=0A=
     for (i =3D 0; i < aic->num_inpin_groups; i++) {=0A=
         s->inpin_groups[i].intc =3D s;=0A=
         s->inpin_groups[i].inpin_group_idx =3D i;=0A=
@@ -923,7 +1034,15 @@ static void aspeed_intc_realize(DeviceState *dev, Err=
or **errp)=0A=
                                             aic->num_lines);=0A=
     }=0A=
 =0A=
+    /* Output pins of each processor */=0A=
     for (i =3D 0; i < aic->num_routes; i++) {=0A=
+        /* The interrupts that are not in a group */=0A=
+        if (aic->num_outpins) {=0A=
+            qdev_init_gpio_out_named(dev, s->output_pins[i],=0A=
+                                     aic->outpin_names[i], aic->num_outpin=
s);=0A=
+        }=0A=
+=0A=
+        /* The groups */=0A=
         qdev_init_gpio_out_named(dev, s->outpin_groups[i],=0A=
                                  aic->outpin_group_names[i],=0A=
                                  aic->num_outpin_groups);=0A=
@@ -973,10 +1092,14 @@ static void aspeed_2700_intc_class_init(ObjectClass =
*klass, const void *data)=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpin_groups =3D 3;=0A=
     aic->num_outpin_groups =3D 10;=0A=
+    aic->num_inpins =3D ASPEED_INTC_MAX_INPINS;=0A=
+    aic->num_outpins =3D ASPEED_INTC_MAX_OUTPINS;=0A=
     aic->nr_regs =3D 0x3B08 >> 2;=0A=
     aic->inpin_group_names =3D aspeed_intc_inpin_group_names;=0A=
     aic->irq_table =3D aspeed_2700_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intc_irqs);=0A=
+    aic->inpin_name =3D "int-in";=0A=
+    aic->outpin_names =3D aspeed_intc_outpin_names;=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ=0A=
diff --git a/hw/intc/trace-events b/hw/intc/trace-events=0A=
index 46c1a825ac..7f984ab69d 100644=0A=
--- a/hw/intc/trace-events=0A=
+++ b/hw/intc/trace-events=0A=
@@ -84,6 +84,7 @@ aspeed_intc_read(const char *s, uint64_t offset, unsigned=
 size, uint32_t value)=0A=
 aspeed_intc_write(const char *s, uint64_t offset, unsigned size, uint32_t =
data) "%s: To 0x%" PRIx64 " of size %u: 0x%" PRIx32=0A=
 aspeed_intc_set_irq(const char *s, int inpin_group_idx, int level) "%s: Se=
t IRQ %d: %d"=0A=
 aspeed_intc_route_irq(const char *s, int inpin_group_idx, int line_idx, in=
t route) "%s: Route IRQ %d-%d: %d"=0A=
+aspeed_intc_set_irq_no_group(const char *s, int irq, int level, int route)=
 "%s: Set INT %d: %d: %d"=0A=
 aspeed_intc_clear_irq(const char *s, int inpin_group_idx, int outpin_group=
_idx, int level) "%s: Clear IRQ %d-%d: %d"=0A=
 aspeed_intc_update_irq(const char *s, int inpin_group_idx, int outpin_grou=
p_idx, int level) "%s: Update IRQ: %d-%d: %d"=0A=
 aspeed_intc_pending_irq(const char *s, int inpin_group_idx, uint32_t value=
) "%s: Pending IRQ: %d: 0x%x"=0A=
-- =0A=
2.43.0=0A=

