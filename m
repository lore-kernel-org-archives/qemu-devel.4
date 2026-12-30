Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247E4606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Jn4QTLsj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximZY-0004ys-CQ; Wed, 30 Dec 2026 00:50:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZT-0004wH-7D; Wed, 30 Dec 2026 00:49:59 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZO-0004fT-Ef; Wed, 30 Dec 2026 00:49:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z1UKVK9ByRoWYslHhOuThHifwc2T55N8itr0q3XoPla3Bx/06IMV1qclgEDXKsKhHhEUQ6eqwfqYPtaQDZHcuXjZR3tqkQOb35CoxB+6kgEwne7vn6HbCvTROXxqeQv7vHjPqnUdcKZf1eYfmYpB08zyb9cc8aWQLTXyttpEEY5sOqK3mt1pAFOC+zZrS4BDDaR8N21d7qTSxM/q64K5p1ETQjqws1lwrmFEQjt+W1Kj25hYXlQMqwMP0tJX0bHXL9mxsqIETwObYc2tTTZGd5e5tzEegEWkBIu8khvtN/zjYBD6lA1gtO6hfIzO8YyC1BGLF+BoDHU/uTpoUX532w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AgGDRzBnrd2s9ATqJ1yyiZ1nabdntvE9OPChweyqdyA=;
 b=qjiJLYKCfPgSEOK/ucbIgpHJBuVa5jvCgKuGRN2gAcZHDBsLOb/gAdD+7TOGgYl1kCWWsmmfmBdyvWHYTAYx8w3XeBc5icFzDOTaBEx+zcHZ+9oR3/gk24Vzrpc4hgxJmw5Z4TkJ6vC4mFj0YlwcWdBeDdFtRN0Nam5ccrq1CpbLCg4jfas17ONbsofsZrhe55uWjatcJv4bMpN/u+5egu7/RK3LcnqTooFgXnX4q++jlgXTh/hti1Ex91cOVrSORmcaOs4PTFgRJPLsTyWMKVuS/fF+oQQChRdyOxbLGo5s8gxsu2NiowESvWwDTyvEPINwzk255QaiwTpTj/9MpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AgGDRzBnrd2s9ATqJ1yyiZ1nabdntvE9OPChweyqdyA=;
 b=Jn4QTLsjdnWgLMxU95atgHwzi5p/JbRsgg87AykU0UQupl3HypMdKcsEsRymejVh9xB66juZtXZfmV/+4ou9fXADUXoujTn/PxUN3dcyRTDRX/GBSPte1QPGe/zlmcxFy2CBPXPFJ+2jbKQXBm5dwOE5LMmFfa/3CfBYfmGbu6D5kZTd5lxa/cqOc3H3L+LUzC5nfUxVfcZcXVWebJPu2gtv2jjC7UjvpBgJRg13I5Xs4fq+XiwPqiF1hhBTcCRQUk3Cr+9ed2w6M5KHwKiNNrZd36rqkjTsQLwUPQY9xTV028xaw7FFWEtmrdV0NIO2grjLuMVVnb4uaDeIReTfaA==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TY0PR06MB5836.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:46 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:46 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 05/27] hw/intc/aspeed_intc: Give each interrupt its own
 input pin
Thread-Topic: [PATCH v1 05/27] hw/intc/aspeed_intc: Give each interrupt its
 own input pin
Thread-Index: AQHdmCGTNQ6spQgZfUaQsaEYQeoYRg==
Date: Wed, 30 Dec 2026 05:49:46 +0000
Message-ID: <20261230054939.2760302-6-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TY0PR06MB5836:EE_
x-ms-publictraffictype: Email
client-request-id: 4e77b29b-a4b0-4edc-8002-c0b08b7188d0
request-id: e12c4755-074d-4edc-83a2-08df6638b5c6
x-ms-office365-filtering-correlation-id: e12c4755-074d-4edc-83a2-08df6638b5c6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|376014|1800799024|56012099006|3023799007|38070700021|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261009223327099003|261009221227099003|261009223027099003|261009221727099003|261021123027099003|261021121427099003|261009220027099003|261022105027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: MM2pjJIANUv516eEeh7wDkfuTDtSejp7MkseNeLPbon92Ey4v2Vt2oVnFA05aeqk8TiVPaLeRLefDIWSKtlW2656MZISEyJS/FlqcidtGLi0CauUKCdG6dU2bSCksMWoHTIQooAH0TxcLl7Mbl72sv53hk3+TxYLtOEnui/2e2EdtapgXL6yI8naMEeh2sTp4pu+pWe1Y1p9RYtpA/RJvxnoehZ/FFvU5IhFb7Im1PWkNI/r5QES/dReK82/h/g0aohrsANTG6r0edjPw4RiPSse2H0JamGPX+dBP8UObJcgIdQ6eghWcVtLmViRgcwXwRdYR0h46SofUkg0qfuNbgASrEioxXKnh6KbuXSjnN35uYoMbMODPTm8Q9EP43CuqYl296+LRF+2Xb1DHiqgmGEI6kQ4wB7EkxGQHLfCJijEstbo1yLyWklfJPSEwqN27twqpZ5LJyDd4maK5RFaUtQgYBGQu2huUoJAzG7ZAmfa3ZtxD1OpvSXqBndmRpgor0sVmy+H/Jyp7Yj+Vi8lnoasTk76QYkT1fAT3T4PV8u+FjESAu37enNmoXusVcYWeBSDgpg5wF8T3ZQ1UrsglwFR5/Zbdn94Oh9sieXaUtYHq1yC7JlmtvCFa5TTbNFlg6MiPrd5xKV6r+DyT0YNfrw31NYoAP1leAVP690Gg4rUvkNfybht8PBiRZee1SioHBn9rP6LFqJnd9c6Nwc0Px9qwOz5z2UC6jk+00yB6Fg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(1800799024)(56012099006)(3023799007)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223327099003)(261009221227099003)(261009223027099003)(261009221727099003)(261021123027099003)(261021121427099003)(261009220027099003)(261022105027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?HdJ2JITULJKBnsDxbLqGsl2O/EiXaIG1FzvfkGtPEJwEkV2+W1jN0HOtR8?=
 =?iso-8859-1?Q?weoat1u0+xhF5lnFo0gj6NmvKsGPk0ow/6YXNm09anwOeenUWVNQocfAop?=
 =?iso-8859-1?Q?IavDjWA4637Z3IiI93UvhCc83T1BTH40fZovpwOR41JS52maWr2eUhndj/?=
 =?iso-8859-1?Q?mxrQGy5M2Y3GJjikuzZA+664ZanRhchV5Vw139nw6mFxIRdmVaIyrjZ/vi?=
 =?iso-8859-1?Q?ChILBDWVl0wUCy1jLhmk6lHu2DWPVXDcMTSe21i/IZoNbnfu4ljzBZsl9j?=
 =?iso-8859-1?Q?3hQGDyl60jLR8EtoegQ/OMm15pYtPoCbaPrpB+vrpaf7Hnuf3R5QUuHaFP?=
 =?iso-8859-1?Q?LAb+u7b0Ch18/HRCufi79O7g3czLqu8IB0InQnbqrqzU4vrK58CRaZ6lT9?=
 =?iso-8859-1?Q?Y4+DF7VyqxcB1xKrgnHE/X3lC37buzPhlFEYwyVtcABNUM4p7XXEbqOPhQ?=
 =?iso-8859-1?Q?lrk0uQlmgMYPqSFhDJQBsKTneacFAGUrNKycXY4yRARjT663QhiBV/7ExL?=
 =?iso-8859-1?Q?DAn9d6GEzwfqE3K0H//eGzPUR6eXZf4zzmjGhmEm0LTGpn6Xi+a3i6Pr9C?=
 =?iso-8859-1?Q?b8h2aJdS0x8j2tcVobXc3JwCe2qWepprUJNGlrl+r1vuFwwKoOJGxR5Cof?=
 =?iso-8859-1?Q?Q/Vk1/iOavyVG+wnHeeY3nU8KiAzasQg9y82z6mLFr1/jV4LSmgDsf+PGT?=
 =?iso-8859-1?Q?qACyFsBJskVRrJA8nsqh6YQ/ir2kmnzICCeOd3+cAxmupeXSfTatdkYYHl?=
 =?iso-8859-1?Q?EcgNPhl/6v3QlCP1V24YXoqpd6DOa+F0uDv4n27ZfmFCMwEssPLCego+NJ?=
 =?iso-8859-1?Q?PQwgVVZGx5vXcSi11ja7B36Uf6s/q6JpnSzXHVjXQP8s/PA/BpIRRD/AUH?=
 =?iso-8859-1?Q?B4NvuKqb7eBjtlYnSmVi3RCUnAL7QlFjhWiAixbrqMCIaSaLpMGqywGy14?=
 =?iso-8859-1?Q?R8nm/ZPsW3qfpPV7Y+/dX6rSMdBemhYAMoKAo59/1Pr589yay17k4+MjiF?=
 =?iso-8859-1?Q?pIL0nek3R7PRZ0zdmrx0gsFadM4NzsYwQoJpjPGO9rMdnrOlrpxQe7mfIr?=
 =?iso-8859-1?Q?0Wo/EI7Qhn1RYirc59JReHX70O5A+NSwWH29i8K15ezVv+yitEC2KeqPN8?=
 =?iso-8859-1?Q?wauldPHB2qin2NPM9qYxoHb6cJuHLE35oaOgIzGGnep+dDPEOzp32aeHWK?=
 =?iso-8859-1?Q?09OxJIC+2UUTdnB0xifmJDhwY3LhZgxqF4a8VlkSMf19EmYUa2yAWp6llu?=
 =?iso-8859-1?Q?ZTCp9BFoDQDBrK/sjcNlsFX+B8KtnzLKB0M/+zA1jLLGYtR9bFGMp6P29y?=
 =?iso-8859-1?Q?I5sERVrmGgQamVNGGzpSDouCmoLe273LDybn7lPHn9tX95WKZlPITuueCc?=
 =?iso-8859-1?Q?KfTIrOEA85uTW56iYem5h7EpPIB2eFrTx953e85wnAf39Q1Y7eLUEP/q3p?=
 =?iso-8859-1?Q?pZbFcMpmfSCswBVGCQ4y5XBqt3RIK87dnm++iscN0+EyjEQuITSfEGuOMf?=
 =?iso-8859-1?Q?VrhYY91lYssW5stjnzRgA4W+z03ww7DVTrDciaI8cJNHt3XzpLKJI8O9yC?=
 =?iso-8859-1?Q?sEh6hCRy85OerSA4lMS3k4BqRCGmC9l7c8ULuP17DeGotcYr9pcRyfFtFi?=
 =?iso-8859-1?Q?0TawwkW2EmYi83pwr2Bo90YsGPw37Gin1sBc1A/lk/Qfv/1vLYosMabL0a?=
 =?iso-8859-1?Q?YWxNeoT9W/6Z6MBXA87Ld+LmvpZ4LPu9tXXBjt+IrbCQaFxc/PLi+I9Bad?=
 =?iso-8859-1?Q?/snvl9b314y3OaiQmjXTgIj+WaknXDLU/Bhm7c0sReai1yQTkn6NKneUHU?=
 =?iso-8859-1?Q?tOufw2J+fw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e12c4755-074d-4edc-83a2-08df6638b5c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:46.3390 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e5KXENQclkx32oxvJ99FhiHDqdGi6V4QyJB8/FrqPigbTCNaUebnS5SWOCcSI9aMXiaFSBkbz8Rqf5u8i0JbuNofFXymfFToWw8Y917WHVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR06MB5836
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

In the hardware, the PSP, SSP and TSP share one INTCIO. Each interrupt has =
a=0A=
route, which selects the processor that gets this interrupt. For example,=
=0A=
the firmware can send UART0 to the PSP and UART1 to the SSP.=0A=
=0A=
The hardware does it in this order:=0A=
=0A=
1. Each interrupt goes into INTCIO with its own input pin.=0A=
2. INTCIO checks the route of each interrupt.=0A=
3. INTCIO merges the interrupts that go to the same processor.=0A=
=0A=
  UART0 (INT263) --> in[135] --> route is PSP --> merge --> PSP=0A=
  UART1 (INT264) --> in[136] --> route is SSP --> merge --> SSP=0A=
=0A=
The first input pin, in[0], is INT128. So INT263 is in[135].=0A=
=0A=
QEMU does it in a different order. An OR gate merges 32 interrupts before=
=0A=
they go into INTCIO:=0A=
=0A=
  UART0 --|=0A=
          |--> OR gate --> one input pin --> INTCIO=0A=
  UART1 --|=0A=
=0A=
This works when INTCIO sends all the interrupts to one processor. But when=
=0A=
three processors share one INTCIO, the OR gate is in the wrong place.=0A=
=0A=
The output of the OR gate is 1 when UART0 or UART1 has an interrupt. From=
=0A=
this signal, INTCIO cannot tell which UART it is, so it does not know which=
=0A=
route to use.=0A=
=0A=
Follow the hardware and give each interrupt its own input pin. Then INTCIO=
=0A=
can check the route first and merge the interrupts after it.=0A=
=0A=
There are three changes:=0A=
=0A=
1. The model has one input pin for each interrupt.=0A=
2. The SoC code of the PSP, SSP and TSP connects each device to its own=0A=
   input pin.=0A=
3. The OR gates are removed. The model merges the interrupts in the code.=
=0A=
=0A=
The input pins are:=0A=
=0A=
  INTCIO                 0 to 191 (INT128 to INT319)=0A=
  INTCIO of IO expander  0 to 63=0A=
  INTC                   psp-group-in, ssp-group-in, tsp-group-in=0A=
=0A=
INTC has one set of input pins for each processor, so they need names.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |  11 +++-=0A=
 hw/arm/aspeed_ast27x0-ssp.c   |  26 ++++-----=0A=
 hw/arm/aspeed_ast27x0-tsp.c   |  26 ++++-----=0A=
 hw/arm/aspeed_ast27x0.c       |  85 +++++++++++----------------=0A=
 hw/intc/aspeed_intc.c         | 104 ++++++++++++----------------------=0A=
 5 files changed, 100 insertions(+), 152 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index b2a085be66..ee8761aea9 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -10,7 +10,6 @@=0A=
 =0A=
 #include "hw/core/sysbus.h"=0A=
 #include "qom/object.h"=0A=
-#include "hw/core/or-irq.h"=0A=
 =0A=
 #define TYPE_ASPEED_INTC "aspeed.intc"=0A=
 #define TYPE_ASPEED_2700_INTC TYPE_ASPEED_INTC "-ast2700"=0A=
@@ -43,13 +42,20 @@ typedef struct AspeedINTCIRQ {=0A=
     int route;=0A=
 } AspeedINTCIRQ;=0A=
 =0A=
+/* A group of input pins. Each interrupt has its own pin. */=0A=
+typedef struct AspeedINTCInpinGroup {=0A=
+    AspeedINTCState *intc;=0A=
+    int inpin_group_idx;=0A=
+    uint32_t levels;=0A=
+} AspeedINTCInpinGroup;=0A=
+=0A=
 struct AspeedINTCState {=0A=
     SysBusDevice parent_obj;=0A=
 =0A=
     MemoryRegion iomem;=0A=
 =0A=
     uint32_t *regs;=0A=
-    OrIRQState orgates[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
+    AspeedINTCInpinGroup inpin_groups[ASPEED_INTC_MAX_INPIN_GROUPS];=0A=
     qemu_irq outpin_groups[ASPEED_INTC_ROUTE_NUM]=0A=
                           [ASPEED_INTC_MAX_OUTPIN_GROUPS];=0A=
 =0A=
@@ -69,6 +75,7 @@ struct AspeedINTCClass {=0A=
     const MemoryRegionOps *reg_ops;=0A=
     const AspeedINTCIRQ *irq_table;=0A=
     int irq_table_count;=0A=
+    const char * const *inpin_group_names;=0A=
     const char * const *outpin_group_names;=0A=
 };=0A=
 =0A=
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c=0A=
index a958fba3df..e148e7fbc8 100644=0A=
--- a/hw/arm/aspeed_ast27x0-ssp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-ssp.c=0A=
@@ -84,7 +84,7 @@ static const int ast2700_ssp164_intcmap[] =3D {=0A=
 struct nvic_intc_irq_info {=0A=
     int irq;=0A=
     int intc_idx;=0A=
-    int orgate_idx;=0A=
+    int inpin_group_idx;=0A=
     const int *ptr;=0A=
 };=0A=
 =0A=
@@ -116,18 +116,20 @@ static qemu_irq aspeed_soc_ast27x0ssp_get_irq(AspeedC=
oprocessorState *s,=0A=
 {=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0SSP_COPROCESSOR(s);=0A=
     AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
+    AspeedINTCClass *aic;=0A=
 =0A=
-    int or_idx;=0A=
+    int inpin_idx;=0A=
     int idx;=0A=
     int i;=0A=
 =0A=
     for (i =3D 0; i < ARRAY_SIZE(ast2700_ssp_intcmap); i++) {=0A=
         if (sc->irqmap[dev] =3D=3D ast2700_ssp_intcmap[i].irq) {=0A=
             assert(ast2700_ssp_intcmap[i].ptr);=0A=
-            or_idx =3D ast2700_ssp_intcmap[i].orgate_idx;=0A=
             idx =3D ast2700_ssp_intcmap[i].intc_idx;=0A=
-            return qdev_get_gpio_in(DEVICE(&a->intc[idx].orgates[or_idx]),=
=0A=
-                                    ast2700_ssp_intcmap[i].ptr[dev]);=0A=
+            aic =3D ASPEED_INTC_GET_CLASS(&a->intc[idx]);=0A=
+            inpin_idx =3D ast2700_ssp_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
+            inpin_idx +=3D ast2700_ssp_intcmap[i].ptr[dev];=0A=
+            return qdev_get_gpio_in(DEVICE(&a->intc[idx]), inpin_idx);=0A=
         }=0A=
     }=0A=
 =0A=
@@ -270,11 +272,7 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intc[1]), 0,=0A=
                     sc->memmap[ASPEED_DEV_INTCIO]);=0A=
 =0A=
-    /* irq source orgates -> INTC0 */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_inpin_groups=
; i++) {=0A=
-        qdev_connect_gpio_out(DEVICE(&a->intc[0].orgates[i]), 0,=0A=
-                              qdev_get_gpio_in(DEVICE(&a->intc[0]), i));=
=0A=
-    }=0A=
+    /* INTC -> NVIC160 - NVIC169 */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpin_group=
s;=0A=
          i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_ssp_intcmap));=0A=
@@ -283,15 +281,11 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
                         intc->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
                         i, irq);=0A=
     }=0A=
-    /* irq source orgates -> INTCIO */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpin_groups=
; i++) {=0A=
-        qdev_connect_gpio_out(DEVICE(&a->intc[1].orgates[i]), 0,=0A=
-                              qdev_get_gpio_in(DEVICE(&a->intc[1]), i));=
=0A=
-    }=0A=
     /* INTCIO -> INTC */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpin_group=
s;=0A=
          i++) {=0A=
-        irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
+        irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
+                        intc->inpin_group_names[ASPEED_INTC_ROUTE_SSP], i)=
;=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
                         intcio->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
                         i, irq);=0A=
diff --git a/hw/arm/aspeed_ast27x0-tsp.c b/hw/arm/aspeed_ast27x0-tsp.c=0A=
index f96c070040..552561591a 100644=0A=
--- a/hw/arm/aspeed_ast27x0-tsp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-tsp.c=0A=
@@ -84,7 +84,7 @@ static const int ast2700_tsp164_intcmap[] =3D {=0A=
 struct nvic_intc_irq_info {=0A=
     int irq;=0A=
     int intc_idx;=0A=
-    int orgate_idx;=0A=
+    int inpin_group_idx;=0A=
     const int *ptr;=0A=
 };=0A=
 =0A=
@@ -116,18 +116,20 @@ static qemu_irq aspeed_soc_ast27x0tsp_get_irq(AspeedC=
oprocessorState *s,=0A=
 {=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0TSP_COPROCESSOR(s);=0A=
     AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
+    AspeedINTCClass *aic;=0A=
 =0A=
-    int or_idx;=0A=
+    int inpin_idx;=0A=
     int idx;=0A=
     int i;=0A=
 =0A=
     for (i =3D 0; i < ARRAY_SIZE(ast2700_tsp_intcmap); i++) {=0A=
         if (sc->irqmap[dev] =3D=3D ast2700_tsp_intcmap[i].irq) {=0A=
             assert(ast2700_tsp_intcmap[i].ptr);=0A=
-            or_idx =3D ast2700_tsp_intcmap[i].orgate_idx;=0A=
             idx =3D ast2700_tsp_intcmap[i].intc_idx;=0A=
-            return qdev_get_gpio_in(DEVICE(&a->intc[idx].orgates[or_idx]),=
=0A=
-                                    ast2700_tsp_intcmap[i].ptr[dev]);=0A=
+            aic =3D ASPEED_INTC_GET_CLASS(&a->intc[idx]);=0A=
+            inpin_idx =3D ast2700_tsp_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
+            inpin_idx +=3D ast2700_tsp_intcmap[i].ptr[dev];=0A=
+            return qdev_get_gpio_in(DEVICE(&a->intc[idx]), inpin_idx);=0A=
         }=0A=
     }=0A=
 =0A=
@@ -263,11 +265,7 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intc[1]), 0,=0A=
                     sc->memmap[ASPEED_DEV_INTCIO]);=0A=
 =0A=
-    /* irq source orgates -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_inpin_groups=
; i++) {=0A=
-        qdev_connect_gpio_out(DEVICE(&a->intc[0].orgates[i]), 0,=0A=
-                              qdev_get_gpio_in(DEVICE(&a->intc[0]), i));=
=0A=
-    }=0A=
+    /* INTC -> NVIC160 - NVIC169 */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpin_group=
s;=0A=
          i++) {=0A=
         assert(i < ARRAY_SIZE(ast2700_tsp_intcmap));=0A=
@@ -276,15 +274,11 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState=
 *dev_soc, Error **errp)=0A=
                         intc->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
                         i, irq);=0A=
     }=0A=
-    /* irq source orgates -> INTC */=0A=
-    for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpin_groups=
; i++) {=0A=
-        qdev_connect_gpio_out(DEVICE(&a->intc[1].orgates[i]), 0,=0A=
-                              qdev_get_gpio_in(DEVICE(&a->intc[1]), i));=
=0A=
-    }=0A=
     /* INTCIO -> INTC */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpin_group=
s;=0A=
          i++) {=0A=
-        irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
+        irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
+                        intc->inpin_group_names[ASPEED_INTC_ROUTE_TSP], i)=
;=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
                         intcio->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
                         i, irq);=0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index ea2b1ed0b2..fa13a7e307 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -242,7 +242,7 @@ static const int ast2700_gic201_intcmap[] =3D {=0A=
 struct gic_intc_irq_info {=0A=
     int irq;=0A=
     int intc_idx;=0A=
-    int orgate_idx;=0A=
+    int inpin_group_idx;=0A=
     const int *ptr;=0A=
 };=0A=
 =0A=
@@ -271,17 +271,19 @@ static qemu_irq aspeed_soc_ast2700_get_irq(AspeedSoCS=
tate *s, int dev)=0A=
 {=0A=
     Aspeed27x0SoCState *a =3D ASPEED27X0_SOC(s);=0A=
     AspeedSoCClass *sc =3D ASPEED_SOC_GET_CLASS(s);=0A=
-    int or_idx;=0A=
+    AspeedINTCClass *aic;=0A=
+    int inpin_idx;=0A=
     int idx;=0A=
     int i;=0A=
 =0A=
     for (i =3D 0; i < ARRAY_SIZE(ast2700_gic_intcmap); i++) {=0A=
         if (sc->irqmap[dev] =3D=3D ast2700_gic_intcmap[i].irq) {=0A=
             assert(ast2700_gic_intcmap[i].ptr);=0A=
-            or_idx =3D ast2700_gic_intcmap[i].orgate_idx;=0A=
             idx =3D ast2700_gic_intcmap[i].intc_idx;=0A=
-            return qdev_get_gpio_in(DEVICE(&a->intc[idx].orgates[or_idx]),=
=0A=
-                                    ast2700_gic_intcmap[i].ptr[dev]);=0A=
+            aic =3D ASPEED_INTC_GET_CLASS(&a->intc[idx]);=0A=
+            inpin_idx =3D ast2700_gic_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
+            inpin_idx +=3D ast2700_gic_intcmap[i].ptr[dev];=0A=
+            return qdev_get_gpio_in(DEVICE(&a->intc[idx]), inpin_idx);=0A=
         }=0A=
     }=0A=
 =0A=
@@ -293,31 +295,31 @@ static qemu_irq aspeed_soc_ast2700_get_irq_index(Aspe=
edSoCState *s, int dev,=0A=
 {=0A=
     Aspeed27x0SoCState *a =3D ASPEED27X0_SOC(s);=0A=
     AspeedSoCClass *sc =3D ASPEED_SOC_GET_CLASS(s);=0A=
-    int or_idx;=0A=
+    AspeedINTCClass *aic;=0A=
+    AspeedINTCState *intc;=0A=
+    int inpin_idx;=0A=
     int idx;=0A=
     int i;=0A=
-    OrIRQState *porgates;=0A=
 =0A=
     for (i =3D 0; i < ARRAY_SIZE(ast2700_gic_intcmap); i++) {=0A=
         if (sc->irqmap[dev] =3D=3D ast2700_gic_intcmap[i].irq) {=0A=
             assert(ast2700_gic_intcmap[i].ptr);=0A=
-            or_idx =3D ast2700_gic_intcmap[i].orgate_idx;=0A=
             idx =3D ast2700_gic_intcmap[i].intc_idx;=0A=
             if (idx < ASPEED_INTC_NUM) {=0A=
-                porgates =3D &a->intc[idx].orgates[or_idx];=0A=
-                return qdev_get_gpio_in(DEVICE(porgates),=0A=
-                                    ast2700_gic_intcmap[i].ptr[dev] + inde=
x);=0A=
+                intc =3D &a->intc[idx];=0A=
             } else {=0A=
                 idx -=3D ASPEED_INTC_NUM;=0A=
-                porgates =3D &a->intcioexp[idx].orgates[or_idx];=0A=
-                return qdev_get_gpio_in(DEVICE(porgates),=0A=
-                                    ast2700_gic_intcmap[i].ptr[dev] + inde=
x);=0A=
+                intc =3D &a->intcioexp[idx];=0A=
             }=0A=
+            aic =3D ASPEED_INTC_GET_CLASS(intc);=0A=
+            inpin_idx =3D ast2700_gic_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
+            inpin_idx +=3D ast2700_gic_intcmap[i].ptr[dev] + index;=0A=
+            return qdev_get_gpio_in(DEVICE(intc), inpin_idx);=0A=
         }=0A=
     }=0A=
 =0A=
     /*=0A=
-     * Invalid OR gate index, device IRQ should be between 192 to 201.=0A=
+     * Invalid input pin index, device IRQ should be between 192 to 201.=
=0A=
      */=0A=
     g_assert_not_reached();=0A=
 }=0A=
@@ -761,12 +763,6 @@ static void aspeed_soc_ast2700_realize(DeviceState *de=
v, Error **errp)=0A=
     aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intcioexp[1]), 0,=0A=
                     sc->memmap[ASPEED_DEV_IOEXP1_INTCIO]);=0A=
 =0A=
-    /* irq sources -> orgates -> INTC */=0A=
-    for (i =3D 0; i < ic->num_inpin_groups; i++) {=0A=
-        qdev_connect_gpio_out(DEVICE(&a->intc[0].orgates[i]), 0,=0A=
-                              qdev_get_gpio_in(DEVICE(&a->intc[0]), i));=
=0A=
-    }=0A=
-=0A=
     /* INTC -> GIC192 - GIC201 */=0A=
     for (i =3D 0; i < ic->num_outpin_groups; i++) {=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->gic), ast2700_gic_intcmap[i].i=
rq);=0A=
@@ -775,15 +771,10 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
                         i, irq);=0A=
     }=0A=
 =0A=
-    /* irq source -> orgates -> INTCIO */=0A=
-    for (i =3D 0; i < icio->num_inpin_groups; i++) {=0A=
-        qdev_connect_gpio_out(DEVICE(&a->intc[1].orgates[i]), 0,=0A=
-                              qdev_get_gpio_in(DEVICE(&a->intc[1]), i));=
=0A=
-    }=0A=
-=0A=
     /* INTCIO -> INTC */=0A=
     for (i =3D 0; i < icio->num_outpin_groups; i++) {=0A=
-        irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
+        irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
+                        ic->inpin_group_names[ASPEED_INTC_ROUTE_PSP], i);=
=0A=
         qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
                         icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP],=
=0A=
                         i, irq);=0A=
@@ -975,14 +966,13 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
         /*=0A=
          * The AST2700 I2C controller has one source INTC per bus.=0A=
          *=0A=
-         * I2C bus interrupts are connected to the OR gate from bit 0 to b=
it=0A=
-         * 15, and the OR gate output pin is connected to the input pin of=
=0A=
-         * GICINT194 of INTCIO (IO Die). Then, the output pin is connected=
=0A=
-         * to the INTC (CPU Die) input pin, and its output pin is connecte=
d=0A=
-         * to the GIC.=0A=
+         * I2C bus interrupts are connected to the input pins of GICINT194=
 of=0A=
+         * INTCIO (IO Die), from bit 0 to bit 15. Then, the output pin is=
=0A=
+         * connected to the INTC (CPU Die) input pin, and its output pin i=
s=0A=
+         * connected to the GIC.=0A=
          *=0A=
-         * I2C bus 0 is connected to the OR gate at bit 0.=0A=
-         * I2C bus 15 is connected to the OR gate at bit 15.=0A=
+         * I2C bus 0 is connected to the input pin at bit 0.=0A=
+         * I2C bus 15 is connected to the input pin at bit 15.=0A=
          */=0A=
         irq =3D aspeed_soc_ast2700_get_irq_index(s, ASPEED_DEV_I2C, i);=0A=
         sysbus_connect_irq(SYS_BUS_DEVICE(&s->i2c.busses[i]), 0, irq);=0A=
@@ -1092,17 +1082,11 @@ static void aspeed_soc_ast2700_realize(DeviceState =
*dev, Error **errp)=0A=
                         sc->memmap[ASPEED_DEV_LTPI_IO0 + i]);=0A=
 =0A=
         icio =3D ASPEED_INTC_GET_CLASS(&a->intcioexp[i]);=0A=
-        /* INTC_IOEXP internal: orgate[i] -> input[i] */=0A=
-        for (int j =3D 0; j < icio->num_inpin_groups; j++) {=0A=
-            irq =3D qdev_get_gpio_in(DEVICE(&a->intcioexp[i]), j);=0A=
-            qdev_connect_gpio_out(DEVICE(&a->intcioexp[i].orgates[j]), 0,=
=0A=
-                                  irq);=0A=
-        }=0A=
-=0A=
-        /* INTC_IOEXP output[i] -> INTC0.orgate[0].input[i] */=0A=
+        /* INTC_IOEXP output[i] -> INTC0.input[i] */=0A=
         outpin_name =3D icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP];=
=0A=
         for (int j =3D 0; j < icio->num_outpin_groups; j++) {=0A=
-            irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), j);=
=0A=
+            irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
+                            ic->inpin_group_names[ASPEED_INTC_ROUTE_PSP], =
j);=0A=
             qdev_connect_gpio_out_named(DEVICE(&a->intcioexp[i]), outpin_n=
ame,=0A=
                                         j, irq);=0A=
         }=0A=
@@ -1120,14 +1104,13 @@ static void aspeed_soc_ast2700_realize(DeviceState =
*dev, Error **errp)=0A=
         for (int j =3D 0; j < i2c_ctl->num_busses; j++) {=0A=
             /*=0A=
              * For I2C on AST1700:=0A=
-             * I2C bus interrupts are connected to the OR gate from bit 0 =
to bit=0A=
-             * 15, and the OR gate output pin is connected to the input pi=
n of=0A=
-             * GICINT192 of IO expander Interrupt controller (INTC2/3). Th=
en,=0A=
-             * the output pin is connected to the INTC (CPU Die) input pin=
, and=0A=
-             * its output pin is connected to the GIC.=0A=
+             * I2C bus interrupts are connected to the input pins of GICIN=
T192=0A=
+             * of IO expander Interrupt controller (INTC2/3), from bit 0 t=
o bit=0A=
+             * 15. Then, the output pin is connected to the INTC (CPU Die)=
 input=0A=
+             * pin, and its output pin is connected to the GIC.=0A=
              *=0A=
-             * I2C bus 0 is connected to the OR gate at bit 0.=0A=
-             * I2C bus 15 is connected to the OR gate at bit 15.=0A=
+             * I2C bus 0 is connected to the input pin at bit 0.=0A=
+             * I2C bus 15 is connected to the input pin at bit 15.=0A=
              */=0A=
             irq =3D aspeed_soc_ast2700_get_irq_index(s,=0A=
                                                    ASPEED_DEV_IOEXP0_I2C +=
 i,=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index 740251a038..a9c32e2583 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -81,6 +81,14 @@ REG32(TSPINT164_STATUS,     0x244)=0A=
 REG32(TSPINT165_EN,         0x250)=0A=
 REG32(TSPINT165_STATUS,     0x254)=0A=
 =0A=
+static const char * const aspeed_intc_inpin_group_names[] =3D {=0A=
+    [ASPEED_INTC_ROUTE_PSP] =3D "psp-group-in",=0A=
+    [ASPEED_INTC_ROUTE_SSP] =3D "ssp-group-in",=0A=
+    [ASPEED_INTC_ROUTE_TSP] =3D "tsp-group-in",=0A=
+};=0A=
+QEMU_BUILD_BUG_ON(ARRAY_SIZE(aspeed_intc_inpin_group_names) !=3D=0A=
+                  ASPEED_INTC_ROUTE_NUM);=0A=
+=0A=
 static const char * const aspeed_intc_outpin_group_names[] =3D {=0A=
     [ASPEED_INTC_ROUTE_PSP] =3D "psp-group-out",=0A=
     [ASPEED_INTC_ROUTE_SSP] =3D "ssp-group-out",=0A=
@@ -107,28 +115,11 @@ static const AspeedINTCIRQ *aspeed_intc_get_irq(Aspee=
dINTCClass *aic,=0A=
     g_assert_not_reached();=0A=
 }=0A=
 =0A=
-static uint32_t aspeed_intc_orgate_levels(AspeedINTCState *s,=0A=
-                                          int inpin_group_idx)=0A=
-{=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
-    uint32_t levels =3D 0;=0A=
-    int i;=0A=
-=0A=
-    for (i =3D 0; i < aic->num_lines && i < 32; i++) {=0A=
-        if (s->orgates[inpin_group_idx].levels[i]) {=0A=
-            levels |=3D BIT(i);=0A=
-        }=0A=
-    }=0A=
-=0A=
-    return levels;=0A=
-}=0A=
-=0A=
 static void aspeed_intc_drop_stale_pending(AspeedINTCState *s,=0A=
                                            int inpin_group_idx)=0A=
 {=0A=
-    uint32_t levels =3D aspeed_intc_orgate_levels(s, inpin_group_idx);=0A=
-=0A=
-    s->pending[inpin_group_idx] &=3D levels & s->enable[inpin_group_idx];=
=0A=
+    s->pending[inpin_group_idx] &=3D s->inpin_groups[inpin_group_idx].leve=
ls &=0A=
+                                   s->enable[inpin_group_idx];=0A=
 }=0A=
 =0A=
 /*=0A=
@@ -241,51 +232,38 @@ static void aspeed_intc_set_irq_handler_multi_outpins=
(AspeedINTCState *s,=0A=
 }=0A=
 =0A=
 /*=0A=
- * GICINT192_201 maps 1:10 to input IRQ 0 and output IRQs 0 to 9.=0A=
- * GICINT128 to GICINT136 map 1:1 to input IRQs 1 to 9 and output=0A=
- * IRQs 10 to 18. The value of input IRQ should be between 0 and=0A=
- * the number of input pins.=0A=
+ * Each interrupt has its own input pin. The input pins of one group use t=
he=0A=
+ * same enable and status registers, and each pin is one bit of them.=0A=
  */=0A=
 static void aspeed_intc_set_irq(void *opaque, int irq, int level)=0A=
 {=0A=
-    AspeedINTCState *s =3D (AspeedINTCState *)opaque;=0A=
+    AspeedINTCInpinGroup *inpin_group =3D opaque;=0A=
+    AspeedINTCState *s =3D inpin_group->intc;=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
     const char *name =3D object_get_typename(OBJECT(s));=0A=
+    int inpin_group_idx =3D inpin_group->inpin_group_idx;=0A=
+    int line_idx =3D irq % aic->num_lines;=0A=
     const AspeedINTCIRQ *intc_irq;=0A=
-    uint32_t select =3D 0;=0A=
-    uint32_t enable;=0A=
-    int num_outpin_groups;=0A=
-    int inpin_group_idx;=0A=
-    int i;=0A=
-=0A=
-    assert(irq < aic->num_inpin_groups);=0A=
+    uint32_t select;=0A=
 =0A=
-    intc_irq =3D &aic->irq_table[irq];=0A=
-    num_outpin_groups =3D intc_irq->num_outpin_groups;=0A=
-    inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
+    intc_irq =3D &aic->irq_table[inpin_group_idx];=0A=
     trace_aspeed_intc_set_irq(name, inpin_group_idx, level);=0A=
-    enable =3D s->enable[inpin_group_idx];=0A=
 =0A=
-    aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
-=0A=
-    if (!level) {=0A=
-        return;=0A=
+    if (level) {=0A=
+        inpin_group->levels |=3D BIT(line_idx);=0A=
+    } else {=0A=
+        inpin_group->levels &=3D ~BIT(line_idx);=0A=
     }=0A=
 =0A=
-    for (i =3D 0; i < aic->num_lines; i++) {=0A=
-        if (s->orgates[inpin_group_idx].levels[i]) {=0A=
-            if (enable & BIT(i)) {=0A=
-                select |=3D BIT(i);=0A=
-            }=0A=
-        }=0A=
-    }=0A=
+    aspeed_intc_drop_stale_pending(s, inpin_group_idx);=0A=
 =0A=
+    select =3D inpin_group->levels & s->enable[inpin_group_idx];=0A=
     if (!select) {=0A=
         return;=0A=
     }=0A=
 =0A=
     trace_aspeed_intc_select(name, select);=0A=
-    if (num_outpin_groups > 1) {=0A=
+    if (intc_irq->num_outpin_groups > 1) {=0A=
         aspeed_intc_set_irq_handler_multi_outpins(s, intc_irq, select);=0A=
     } else {=0A=
         aspeed_intc_set_irq_handler(s, intc_irq, select);=0A=
@@ -725,21 +703,6 @@ static const MemoryRegionOps aspeed_tsp_intcio_ops =3D=
 {=0A=
     }=0A=
 };=0A=
 =0A=
-static void aspeed_intc_instance_init(Object *obj)=0A=
-{=0A=
-    AspeedINTCState *s =3D ASPEED_INTC(obj);=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
-    int i;=0A=
-=0A=
-    assert(aic->num_inpin_groups <=3D ASPEED_INTC_MAX_INPIN_GROUPS);=0A=
-    for (i =3D 0; i < aic->num_inpin_groups; i++) {=0A=
-        object_initialize_child(obj, "intc-orgates[*]", &s->orgates[i],=0A=
-                                TYPE_OR_IRQ);=0A=
-        object_property_set_int(OBJECT(&s->orgates[i]), "num-lines",=0A=
-                                aic->num_lines, &error_abort);=0A=
-    }=0A=
-}=0A=
-=0A=
 static void aspeed_intc_reset_hold(Object *obj, ResetType type)=0A=
 {=0A=
     AspeedINTCState *s =3D ASPEED_INTC(obj);=0A=
@@ -756,6 +719,7 @@ static void aspeed_intc_realize(DeviceState *dev, Error=
 **errp)=0A=
     SysBusDevice *sbd =3D SYS_BUS_DEVICE(dev);=0A=
     AspeedINTCState *s =3D ASPEED_INTC(dev);=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
+    const char *name =3D NULL;=0A=
     int i;=0A=
 =0A=
     s->regs =3D g_new(uint32_t, aic->nr_regs);=0A=
@@ -763,12 +727,16 @@ static void aspeed_intc_realize(DeviceState *dev, Err=
or **errp)=0A=
                           TYPE_ASPEED_INTC ".regs", aic->nr_regs << 2);=0A=
     sysbus_init_mmio(sbd, &s->iomem);=0A=
 =0A=
-    qdev_init_gpio_in(dev, aspeed_intc_set_irq, aic->num_inpin_groups);=0A=
-=0A=
     for (i =3D 0; i < aic->num_inpin_groups; i++) {=0A=
-        if (!qdev_realize(DEVICE(&s->orgates[i]), NULL, errp)) {=0A=
-            return;=0A=
+        s->inpin_groups[i].intc =3D s;=0A=
+        s->inpin_groups[i].inpin_group_idx =3D i;=0A=
+=0A=
+        if (aic->inpin_group_names) {=0A=
+            name =3D aic->inpin_group_names[aic->irq_table[i].route];=0A=
         }=0A=
+        qdev_init_gpio_in_named_with_opaque(dev, aspeed_intc_set_irq,=0A=
+                                            &s->inpin_groups[i], name,=0A=
+                                            aic->num_lines);=0A=
     }=0A=
 =0A=
     for (i =3D 0; i < aic->num_routes; i++) {=0A=
@@ -818,6 +786,7 @@ static void aspeed_2700_intc_class_init(ObjectClass *kl=
ass, const void *data)=0A=
     aic->num_inpin_groups =3D 1;=0A=
     aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x1B08 >> 2;=0A=
+    aic->inpin_group_names =3D aspeed_intc_inpin_group_names;=0A=
     aic->irq_table =3D aspeed_2700_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intc_irqs);=0A=
 }=0A=
@@ -906,6 +875,7 @@ static void aspeed_2700ssp_intc_class_init(ObjectClass =
*klass, const void *data)=0A=
     aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x2B08 >> 2;=0A=
     aic->reg_ops =3D &aspeed_ssp_intc_ops;=0A=
+    aic->inpin_group_names =3D aspeed_intc_inpin_group_names;=0A=
     aic->irq_table =3D aspeed_2700ssp_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700ssp_intc_irqs);=0A=
 }=0A=
@@ -952,6 +922,7 @@ static void aspeed_2700tsp_intc_class_init(ObjectClass =
*klass, const void *data)=0A=
     aic->num_outpin_groups =3D 10;=0A=
     aic->nr_regs =3D 0x3B08 >> 2;=0A=
     aic->reg_ops =3D &aspeed_tsp_intc_ops;=0A=
+    aic->inpin_group_names =3D aspeed_intc_inpin_group_names;=0A=
     aic->irq_table =3D aspeed_2700tsp_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700tsp_intc_irqs);=0A=
 }=0A=
@@ -986,7 +957,6 @@ static const TypeInfo aspeed_intc_types[] =3D {=0A=
     {=0A=
         .name =3D TYPE_ASPEED_INTC,=0A=
         .parent =3D TYPE_SYS_BUS_DEVICE,=0A=
-        .instance_init =3D aspeed_intc_instance_init,=0A=
         .instance_size =3D sizeof(AspeedINTCState),=0A=
         .class_init =3D aspeed_intc_class_init,=0A=
         .class_size =3D sizeof(AspeedINTCClass),=0A=
-- =0A=
2.43.0=0A=

