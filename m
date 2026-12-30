Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7275F606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=oFxTWBYh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximch-0000V4-EW; Wed, 30 Dec 2026 00:53:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximaB-0005HC-0i; Wed, 30 Dec 2026 00:50:48 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xima2-00006P-Jw; Wed, 30 Dec 2026 00:50:38 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DlgSDUl0EmS56KZUmgyDnyIWZkXshBgb70tNZYmFTWJ/ttlrqBemCQWCptDuK87AGf/Lkh/+b7ol+5qGwDX9u/f+IeDWJAc9oAuESHNbl0MgGkOWieujt7tWqNpFCjzdNgP7LT0BGMXzBCQ5nBKnYr1otv5lthR2IFUs+eKLjcfxf93gIUlTUv/q5ztKrmT9jsNIWTf+mMWfGHqpb0JqikqttK3LcvOgTlODHwOg+OXOkA5PMh2VMtlCncQ5FUcdRkEmDD8EGR5Jxrpl6iH2V0Y/a0xdm1B9GG+8rbRiIA1aNYxbVeYDO0AVRPo+gxUg5Eq1tC0xad3XySPQllTpBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gu+JOw95AwvFu9gntYDr5Ud29giMWIMeaKTSNvG8nqs=;
 b=O+2YfE834PhJExyYPiLBEXOaU1igmLDXkrkfVIkKe3ZAEeF07j/Dp7toAOLVCG+lAsT8Rb/pwKZ/UZb3C5fsOWpBVCOsztULKEwG761mXNC9ffaH+QWRnLxazt8tWe60vb1BnMhwImjdTUjuPZzavoTqsnPoo7c7zFu7ghARxY6bqRJiWAJSDTrhxizBXYfsMTpsnrIU+i6E99fW734QFq+1rpbYbdTgeBSQkpaZU3IyvIQXAOAEbX9QHVEnNs2CRFvb1q9S2ndiMaS8Uo7Tvi8pPUdY+66dwh97tR02y3x5upNtS7EJXrJdzookSQveox84Nl1IHDxccM+SMuTcZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gu+JOw95AwvFu9gntYDr5Ud29giMWIMeaKTSNvG8nqs=;
 b=oFxTWBYhFRw3pPnh9HEuLEM/osBY5mi0AXAUFH94M9npNsfXpf3B5wfBBhOrXc82kq65pi+LinlOPVYX5JfhUQKlnWIElwuBZME905n8i9DcrKXnJLjyeU4aGqO5sjSBSV5HIlLcQtjt8wjAvuT6bbvO+CGHso4YsIhlECthbLppjaMDB71QJRfeyNAxmfzIrKarZbfInXu8AIA9GSao99DPoAbnzCODjkqulppH4rjJf2Tb4Cwp2hjCiezd1IaW8+NlxlWjD5/TKqc5N789aq/HuFB0KSqlYN9y8oaX3f/IRt4gMxHegBu13bD9Gr/rCUPDUpPUOF5EPPtx8Uu/1w==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUXPR06MB8606.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:11 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:11 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 25/27] hw/arm/aspeed_ast1700: Move the AST1700 INTCIO into
 the AST1700 model
Thread-Topic: [PATCH v1 25/27] hw/arm/aspeed_ast1700: Move the AST1700 INTCIO
 into the AST1700 model
Thread-Index: AQHdmCGiSElSxWBjXU6VnpNNKRlH6g==
Date: Wed, 30 Dec 2026 05:50:11 +0000
Message-ID: <20261230054939.2760302-26-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUXPR06MB8606:EE_
x-ms-publictraffictype: Email
client-request-id: 032f43d5-1592-463a-a133-9a4f36fbe80e
request-id: 17597ab4-d80b-4512-c4b0-08df6638c4cb
x-ms-office365-filtering-correlation-id: 17597ab4-d80b-4512-c4b0-08df6638c4cb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261009220027099003|261021133027099003|261021130227099003|261021121427099003|261021135927099003|261009223327099003|261021123027099003|261009223027099003|261009221727099003|261009221227099003|261102123227099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|56012099006|3023799007;
x-microsoft-antispam-message-info: uBdeWgaMLvKXDToDUFc+84WnZaDt7mYUv3254sBiWk4pHcac/DmIG1zcJyNS13IxO72iBno8JBIlPzotfNuF1ncx6f17ZJpP5SAy/T2XGPnTXauu6bdC7XR/w3RCDMJXTh+rkdwLXWoznYtq1UeTjPRIiEuIzac9lds8PG+ZWknpP2RWWEaeuv1hh1GhE7NhP0+JWplx6DNEh179qBLebpiaTaSWS1e7/TP1vuyY/cYcHzl3q+eJAJxc1ThTipSxc0nLVr+nOgYD9wPGZvV2K4BSyz8pWRgJV08swSKvBtL7uf8VUmV0xivwxs7iKUg3S8Vz+n4SGy6TzgzHPG7IgzLI/bGv44DLpkFiI+A4sjIU0Ty7v8I3LIRGSUccmsE9Uo6s9+eEfgdDpwYI4DdjlZhv4uAX0gxtgcqMJIcj/MTpw6vhQtT6bfvptnU+uCWBlv7CFHJiMRg4ORBkUWYkcBZhOqTYEHl35SK0VGC7Wt5rGtgk81PABG8sM2cfKusPSdGgbcAW/OYgYuP+IIdulS7APpzGOcpfF83Eqqe4AQXB0+7ftLNGlPIfrtvmmnFTeSSksb56JKNKuvQ3hS/s2jaIcDSQzmENVDYCvpo/1Ai1wdWz6hPWsHutiE5F+uzxsCEgv9PnaLlGTW7TYIDd23enS5sA4F1dit+mxmH5s3faQeblpD1VO57CPoPKXqqPMIVJm6L1PyPJOgDuj5piaA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009220027099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261009223327099003)(261021123027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261102123227099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?/oO/HK7QrTjGUMRHIl6uHk/Aw6WuScj+5Ey3kenGpWy5akY8byCiCuXdXK?=
 =?iso-8859-1?Q?mv5yKjE9QcV3RTreHsydvs0GptJGa39mKqT0TpWh3bLMRsslqbLS4I2/VB?=
 =?iso-8859-1?Q?N+Om2PnhWXluNnIgsBN5F3eSbqFQV5OXTeddkrBXQgWRwFENZZNchVf7Fx?=
 =?iso-8859-1?Q?Kh9dTTgfv0SgRjVFXsLfvs8uktkCizf2R1tGPJi0UB1x8JhD7IEkZ3Lzlf?=
 =?iso-8859-1?Q?QomlsNR7TvaTp2YBFX2adK25iwLoSd1XvwjnO28JIl6gUlCSe50MthwZhZ?=
 =?iso-8859-1?Q?/5C4GrBEopP7RatEYOIxawGotEWRhNdhvNR89TPlgPP5nMGsdaqCmGEGNk?=
 =?iso-8859-1?Q?5O70aJDiwdJBmsiwPPwabW8qKPaLwlQTsIH8IfIfT5Jg3glYoThLeKniBn?=
 =?iso-8859-1?Q?jq/e7sunCuphwtISDV/G2+ANdgNo/E9d2OXZmi7w+b4NUIjeINRPUyMA3t?=
 =?iso-8859-1?Q?pV9xGegS9nenOU6cAufQPhqpEXHXn+mZAP5cZ/kk0L8G01UMoM3JsNlELA?=
 =?iso-8859-1?Q?wZ02+/YPHk4sDiXbAu1LLLEM4M/qoLWDXTC3JJit2qUVH6qzPGNKzPTLQl?=
 =?iso-8859-1?Q?TBVwb0kTpYpd10MS1S9sn6FrOgSLX1K8SSZt07n6kZ1kyi6eRuywNwMIsC?=
 =?iso-8859-1?Q?sDNs1FOFjxllzAuAjU0uiB57oFsTGnX9yDki7/TkWtLynVl1VnhonnbsEG?=
 =?iso-8859-1?Q?Y6KwqzU43IiwD91X/doj9Nk7Ukc15NpLrhIyQgBNDckEjKJgu7paXfMBe4?=
 =?iso-8859-1?Q?WxnAe9eAkTuxx7La/hJSXsLmAjkS86iDoX8ow92vI/z+FTLtvmlF9AmRue?=
 =?iso-8859-1?Q?zxV83D11svuxbUF0Pamuxt5/SSZvDZT5bnoLdo7zHI6f/k7mGAgwUmf882?=
 =?iso-8859-1?Q?nNVuJTvUfmjSaF1FZzhIoeh3WFhr7L57B6GDVxzQpO93aeLVSC7wpJc6oI?=
 =?iso-8859-1?Q?VRuY4jcqzhcM5C0meMwMqlT0UUr/X8LJgdUf2agFAhAaW2tmdtotx9bikX?=
 =?iso-8859-1?Q?aPlhdjaazoUcegoE7cZRHheBcLXPNT4RhRMUhfeL3RWoIXZXhjNtpao49k?=
 =?iso-8859-1?Q?ojSa9NUTlwwbuDfTnzRqWmFHJq8u9lJziGqLHRBdvaojMQOy6qlBVYrMT/?=
 =?iso-8859-1?Q?RZEqjg4HLH5M7SBI1pVC/mg1mgLZiQYNkQ+O/jmErxCG93SByCZCSQqDY6?=
 =?iso-8859-1?Q?iqr4TxJkGJtxmpyFEB4c1gYTbClS0n+eEZH1zD864tM4eKM9eKIK1YErjZ?=
 =?iso-8859-1?Q?EkZCQPWY9uubN7s05b7Mj3htTUDMHel1wuOsRoa6JdfDDkJanMqiY1Vu//?=
 =?iso-8859-1?Q?2ueQWM7VfJfo1Rv/hjFPFTebZnZ79xg6sAzeQlUeRexP4Bkx1+ALXn+8QI?=
 =?iso-8859-1?Q?OMkgSBcVr5zQT0YIIwSRqv/5PUlK9K7Ae31i6JEQN1STudhe+dEM3CR2Ii?=
 =?iso-8859-1?Q?OYYyCeJyMrPjcZycMMLEAeymm/4n+neRqxYlj+ip+uh5CeGYCFxUFXRHY1?=
 =?iso-8859-1?Q?G77ossp/QxXK6j2BMqSFUvGWI34HLdtvw96lLoz4FOJ1wzv1k075NGjQTV?=
 =?iso-8859-1?Q?yMQJl3LO9IliaQKJMJ+/2iBXieU3lZYPJ76OhgSFFjKxa68/Ht25mDCtOa?=
 =?iso-8859-1?Q?C0mMeCdgbbr7terf0AEa8Paj4L1ZGx0AynG/sc0FQdlFYJ2CzxqBM1C1j9?=
 =?iso-8859-1?Q?WEs2G38mG1En34MrZop1cgbNmmV3IDItHd68JDbzucMK3Y8nWtWN6PzpB+?=
 =?iso-8859-1?Q?EU2fNmdfJXsX5e9hBsN66tpWMjcmFlSrP3DGOuPKPydjR6N0TIWx9JqVwU?=
 =?iso-8859-1?Q?wLK0RUI3qQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17597ab4-d80b-4512-c4b0-08df6638c4cb
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:11.5403 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RXAACT56UYe2IbSfGdGQ0MWCijYw/jTa9wAfnG57yUzVs2fo/UnRXo0mpHB/M+H8JdjK82liOKEfJ1RBkm0KwZvp5OGeG7lZrfvl+d3nNhA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB8606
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

The INTCIO of the IO expander is inside the AST1700. But QEMU creates it=0A=
in the AST2700 SoC code, and that code also connects the I2C interrupts=0A=
of the IO expander to it.=0A=
=0A=
Move the INTCIO into the AST1700 model:=0A=
=0A=
  AST1700: connects its I2C interrupts to its INTCIO=0A=
  AST2700: connects the AST1700 INTCIO to its INTC (PSP only)=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/arm/aspeed_ast1700.h |  2 +=0A=
 include/hw/arm/aspeed_soc.h     |  7 ---=0A=
 hw/arm/aspeed_ast1700.c         | 32 ++++++++++-=0A=
 hw/arm/aspeed_ast27x0.c         | 95 +++------------------------------=0A=
 4 files changed, 40 insertions(+), 96 deletions(-)=0A=
=0A=
diff --git a/include/hw/arm/aspeed_ast1700.h b/include/hw/arm/aspeed_ast170=
0.h=0A=
index 878d9d5420..1a95ecf717 100644=0A=
--- a/include/hw/arm/aspeed_ast1700.h=0A=
+++ b/include/hw/arm/aspeed_ast1700.h=0A=
@@ -14,6 +14,7 @@=0A=
 #include "hw/gpio/aspeed_gpio.h"=0A=
 #include "hw/gpio/aspeed_sgpio.h"=0A=
 #include "hw/i2c/aspeed_i2c.h"=0A=
+#include "hw/intc/aspeed_intc.h"=0A=
 #include "hw/misc/aspeed_ltpi.h"=0A=
 #include "hw/misc/aspeed_pwm.h"=0A=
 #include "hw/ssi/aspeed_smc.h"=0A=
@@ -36,6 +37,7 @@ struct AspeedAST1700SoCState {=0A=
     uint8_t board_idx;=0A=
     uint32_t silicon_rev;=0A=
 =0A=
+    AspeedINTCState intcio;=0A=
     AspeedLTPIState ltpi;=0A=
     SerialMM uart;=0A=
     MemoryRegion sram;=0A=
diff --git a/include/hw/arm/aspeed_soc.h b/include/hw/arm/aspeed_soc.h=0A=
index 338496a421..25c4a95743 100644=0A=
--- a/include/hw/arm/aspeed_soc.h=0A=
+++ b/include/hw/arm/aspeed_soc.h=0A=
@@ -144,7 +144,6 @@ struct Aspeed27x0SoCState {=0A=
 =0A=
     ARMCPU cpu[ASPEED_CPUS_NUM];=0A=
     AspeedINTCState intc[ASPEED_INTC_NUM];=0A=
-    AspeedINTCState intcioexp[ASPEED_IOEXP_NUM];=0A=
     GICv3State gic;=0A=
     MemoryRegion dram_empty;=0A=
     Aspeed2700SCUState scu;=0A=
@@ -215,12 +214,6 @@ enum {=0A=
     ASPEED_DEV_IOMEM,=0A=
     ASPEED_DEV_IOMEM0,=0A=
     ASPEED_DEV_IOMEM1,=0A=
-    ASPEED_DEV_IOEXP0_I2C,=0A=
-    ASPEED_DEV_IOEXP1_I2C,=0A=
-    ASPEED_DEV_IOEXP0_I3C,=0A=
-    ASPEED_DEV_IOEXP1_I3C,=0A=
-    ASPEED_DEV_IOEXP0_INTCIO,=0A=
-    ASPEED_DEV_IOEXP1_INTCIO,=0A=
     ASPEED_DEV_IPC0,=0A=
     ASPEED_DEV_IPC1,=0A=
     ASPEED_DEV_JTAG0,=0A=
diff --git a/hw/arm/aspeed_ast1700.c b/hw/arm/aspeed_ast1700.c=0A=
index d92d9ee46c..dbefa3f66e 100644=0A=
--- a/hw/arm/aspeed_ast1700.c=0A=
+++ b/hw/arm/aspeed_ast1700.c=0A=
@@ -26,6 +26,7 @@ enum {=0A=
     ASPEED_AST1700_DEV_SGPIOM0,=0A=
     ASPEED_AST1700_DEV_SGPIOM1,=0A=
     ASPEED_AST1700_DEV_I2C,=0A=
+    ASPEED_AST1700_DEV_INTCIO,=0A=
     ASPEED_AST1700_DEV_I3C,=0A=
     ASPEED_AST1700_DEV_UART12,=0A=
     ASPEED_AST1700_DEV_LTPI_CTRL,=0A=
@@ -43,6 +44,7 @@ static const hwaddr aspeed_ast1700_io_memmap[] =3D {=0A=
     [ASPEED_AST1700_DEV_SGPIOM0]   =3D  0x00C0C000,=0A=
     [ASPEED_AST1700_DEV_SGPIOM1]   =3D  0x00C0D000,=0A=
     [ASPEED_AST1700_DEV_I2C]       =3D  0x00C0F000,=0A=
+    [ASPEED_AST1700_DEV_INTCIO]    =3D  0x00C18000,=0A=
     [ASPEED_AST1700_DEV_I3C]       =3D  0x00C20000,=0A=
     [ASPEED_AST1700_DEV_UART12]    =3D  0x00C33B00,=0A=
     [ASPEED_AST1700_DEV_LTPI_CTRL] =3D  0x00C34000,=0A=
@@ -50,6 +52,12 @@ static const hwaddr aspeed_ast1700_io_memmap[] =3D {=0A=
     [ASPEED_AST1700_DEV_SPI0_MEM]  =3D  0x04000000,=0A=
 };=0A=
 =0A=
+/* INTCIO input pin number of each device */=0A=
+static const int aspeed_ast1700_irqmap[] =3D {=0A=
+    [ASPEED_AST1700_DEV_I2C]       =3D  0,  /* 0 - 15 */=0A=
+    [ASPEED_AST1700_DEV_I3C]       =3D  32, /* 32 - 47 */=0A=
+};=0A=
+=0A=
 static const UnimplementedDeviceConfig aspeed_ast1700_unimp_devs[] =3D {=
=0A=
     { "ioexp-i3c", "ioexp-i3c", 0x00C20000, 0x00010000, -1000 },=0A=
     { }=0A=
@@ -60,6 +68,8 @@ static void aspeed_ast1700_realize(DeviceState *dev, Erro=
r **errp)=0A=
     AspeedAST1700SoCState *s =3D ASPEED_AST1700(dev);=0A=
     SysBusDevice *sbd =3D SYS_BUS_DEVICE(dev);=0A=
     char dev_name[32];=0A=
+    qemu_irq irq;=0A=
+    int i;=0A=
 =0A=
     if (!s->dram_mr) {=0A=
         error_setg(errp, TYPE_ASPEED_AST1700 ": 'dram' link not set");=0A=
@@ -79,6 +89,14 @@ static void aspeed_ast1700_realize(DeviceState *dev, Err=
or **errp)=0A=
                             aspeed_ast1700_io_memmap[ASPEED_AST1700_DEV_SR=
AM],=0A=
                             &s->sram);=0A=
 =0A=
+    /* INTCIO */=0A=
+    if (!sysbus_realize(SYS_BUS_DEVICE(&s->intcio), errp)) {=0A=
+        return;=0A=
+    }=0A=
+    memory_region_add_subregion(&s->iomem,=0A=
+                        aspeed_ast1700_io_memmap[ASPEED_AST1700_DEV_INTCIO=
],=0A=
+                        sysbus_mmio_get_region(SYS_BUS_DEVICE(&s->intcio),=
 0));=0A=
+=0A=
     /* UART */=0A=
     qdev_prop_set_uint8(DEVICE(&s->uart), "regshift", 2);=0A=
     qdev_prop_set_uint32(DEVICE(&s->uart), "baudbase", 38400);=0A=
@@ -143,6 +161,12 @@ static void aspeed_ast1700_realize(DeviceState *dev, E=
rror **errp)=0A=
                         aspeed_ast1700_io_memmap[ASPEED_AST1700_DEV_I2C],=
=0A=
                         sysbus_mmio_get_region(SYS_BUS_DEVICE(&s->i2c), 0)=
);=0A=
 =0A=
+    for (i =3D 0; i < ASPEED_I2C_GET_CLASS(&s->i2c)->num_busses; i++) {=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&s->intcio),=0A=
+                        aspeed_ast1700_irqmap[ASPEED_AST1700_DEV_I2C] + i)=
;=0A=
+        sysbus_connect_irq(SYS_BUS_DEVICE(&s->i2c.busses[i]), 0, irq);=0A=
+    }=0A=
+=0A=
     /* PWM */=0A=
     if (!sysbus_realize(SYS_BUS_DEVICE(&s->pwm), errp)) {=0A=
         return;=0A=
@@ -160,7 +184,7 @@ static void aspeed_ast1700_realize(DeviceState *dev, Er=
ror **errp)=0A=
                         sysbus_mmio_get_region(SYS_BUS_DEVICE(&s->ltpi), 0=
));=0A=
 =0A=
     /* SGPIOM */=0A=
-    for (int i =3D 0; i < AST1700_SGPIO_NUM; i++) {=0A=
+    for (i =3D 0; i < AST1700_SGPIO_NUM; i++) {=0A=
         if (!sysbus_realize(SYS_BUS_DEVICE(&s->sgpiom[i]), errp)) {=0A=
             return;=0A=
         }=0A=
@@ -170,7 +194,7 @@ static void aspeed_ast1700_realize(DeviceState *dev, Er=
ror **errp)=0A=
     }=0A=
 =0A=
     /* WDT */=0A=
-    for (int i =3D 0; i < AST1700_WDT_NUM; i++) {=0A=
+    for (i =3D 0; i < AST1700_WDT_NUM; i++) {=0A=
         AspeedWDTClass *awc =3D ASPEED_WDT_GET_CLASS(&s->wdt[i]);=0A=
         hwaddr wdt_offset =3D aspeed_ast1700_io_memmap[ASPEED_AST1700_DEV_=
WDT] +=0A=
                             i * awc->iosize;=0A=
@@ -194,6 +218,10 @@ static void aspeed_ast1700_instance_init(Object *obj)=
=0A=
 {=0A=
     AspeedAST1700SoCState *s =3D ASPEED_AST1700(obj);=0A=
 =0A=
+    /* AST1700 INTCIO is compatible with AST2700 INTCIO, so use its model =
*/=0A=
+    object_initialize_child(obj, "ioexp-intcio", &s->intcio,=0A=
+                            TYPE_ASPEED_2700_INTCIO);=0A=
+=0A=
     /* UART */=0A=
     object_initialize_child(obj, "uart", &s->uart,=0A=
                             TYPE_SERIAL_MM);=0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index 5fbb0b740a..c0b0385695 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -88,9 +88,7 @@ static const hwaddr aspeed_soc_ast2700_memmap[] =3D {=0A=
     [ASPEED_DEV_LTPI_CTRL2] =3D  0x14C35000,=0A=
     [ASPEED_DEV_WDT]       =3D  0x14C37000,=0A=
     [ASPEED_DEV_LTPI_IO0]  =3D  0x30000000,=0A=
-    [ASPEED_DEV_IOEXP0_INTCIO] =3D 0x30C18000,=0A=
     [ASPEED_DEV_LTPI_IO1]  =3D  0x50000000,=0A=
-    [ASPEED_DEV_IOEXP1_INTCIO] =3D 0x50C18000,=0A=
     [ASPEED_DEV_PCIE_MMIO0] =3D 0x60000000,=0A=
     [ASPEED_DEV_PCIE_MMIO1] =3D 0x80000000,=0A=
     [ASPEED_DEV_PCIE_MMIO2] =3D 0xA0000000,=0A=
@@ -164,10 +162,6 @@ static const int aspeed_soc_ast2700a1_irqmap[] =3D {=
=0A=
     [ASPEED_DEV_EHCI4]     =3D 196,=0A=
     [ASPEED_DEV_PECI]      =3D 197,=0A=
     [ASPEED_DEV_SDHCI]     =3D 197,=0A=
-    [ASPEED_DEV_IOEXP0_I2C] =3D 198,=0A=
-    [ASPEED_DEV_IOEXP0_I3C] =3D 199,=0A=
-    [ASPEED_DEV_IOEXP1_I2C] =3D 200,=0A=
-    [ASPEED_DEV_IOEXP1_I3C] =3D 201,=0A=
 };=0A=
 =0A=
 /* GICINT 192 */=0A=
@@ -227,30 +221,6 @@ static const int ast2700_gic197_intcmap[] =3D {=0A=
     [ASPEED_DEV_PECI]      =3D 4,=0A=
 };=0A=
 =0A=
-/* Primary AST1700 Interrupts */=0A=
-/* A1: GICINT 198 */=0A=
-static const int ast2700_gic198_intcmap[] =3D {=0A=
-    [ASPEED_DEV_IOEXP0_I2C]       =3D 0, /* 0 - 15 */=0A=
-};=0A=
-=0A=
-/* Primary AST1700 Interrupts */=0A=
-/* A1: GINTC 199 */=0A=
-static const int ast2700_gic199_intcmap[] =3D {=0A=
-    [ASPEED_DEV_IOEXP0_I3C]       =3D 0, /* 0 - 15 */=0A=
-};=0A=
-=0A=
-/* Secondary AST1700 Interrupts */=0A=
-/* A1: GINTC 200 */=0A=
-static const int ast2700_gic200_intcmap[] =3D {=0A=
-    [ASPEED_DEV_IOEXP1_I2C]       =3D 0, /* 0 - 15 */=0A=
-};=0A=
-=0A=
-/* Secondary AST1700 Interrupts */=0A=
-/* A1: GINTC 201 */=0A=
-static const int ast2700_gic201_intcmap[] =3D {=0A=
-    [ASPEED_DEV_IOEXP1_I3C]       =3D 0, /* 0 - 15 */=0A=
-};=0A=
-=0A=
 /* GICINT 192 ~ 201 */=0A=
 struct gic_intc_irq_info {=0A=
     int irq;=0A=
@@ -266,10 +236,10 @@ static const struct gic_intc_irq_info ast2700_gic_int=
cmap[] =3D {=0A=
     {195, 1, 3, ast2700_gic195_intcmap},=0A=
     {196, 1, 4, ast2700_gic196_intcmap},=0A=
     {197, 1, 5, ast2700_gic197_intcmap},=0A=
-    {198, 2, 0, ast2700_gic198_intcmap},=0A=
-    {199, 2, 1, ast2700_gic199_intcmap},=0A=
-    {200, 3, 0, ast2700_gic200_intcmap},=0A=
-    {201, 3, 1, ast2700_gic201_intcmap},=0A=
+    {198, 1, 6, NULL},=0A=
+    {199, 1, 7, NULL},=0A=
+    {200, 1, 8, NULL},=0A=
+    {201, 1, 9, NULL},=0A=
 };=0A=
 =0A=
 static const UnimplementedDeviceConfig aspeed_soc_ast2700_unimp_devs[] =3D=
 {=0A=
@@ -311,7 +281,6 @@ static qemu_irq aspeed_soc_ast2700_get_irq_index(Aspeed=
SoCState *s, int dev,=0A=
     Aspeed27x0SoCState *a =3D ASPEED27X0_SOC(s);=0A=
     AspeedSoCClass *sc =3D ASPEED_SOC_GET_CLASS(s);=0A=
     AspeedINTCClass *aic;=0A=
-    AspeedINTCState *intc;=0A=
     int inpin_idx;=0A=
     int idx;=0A=
     int i;=0A=
@@ -320,16 +289,10 @@ static qemu_irq aspeed_soc_ast2700_get_irq_index(Aspe=
edSoCState *s, int dev,=0A=
         if (sc->irqmap[dev] =3D=3D ast2700_gic_intcmap[i].irq) {=0A=
             assert(ast2700_gic_intcmap[i].ptr);=0A=
             idx =3D ast2700_gic_intcmap[i].intc_idx;=0A=
-            if (idx < ASPEED_INTC_NUM) {=0A=
-                intc =3D &a->intc[idx];=0A=
-            } else {=0A=
-                idx -=3D ASPEED_INTC_NUM;=0A=
-                intc =3D &a->intcioexp[idx];=0A=
-            }=0A=
-            aic =3D ASPEED_INTC_GET_CLASS(intc);=0A=
+            aic =3D ASPEED_INTC_GET_CLASS(&a->intc[idx]);=0A=
             inpin_idx =3D ast2700_gic_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
             inpin_idx +=3D ast2700_gic_intcmap[i].ptr[dev] + index;=0A=
-            return qdev_get_gpio_in(DEVICE(intc), inpin_idx);=0A=
+            return qdev_get_gpio_in(DEVICE(&a->intc[idx]), inpin_idx);=0A=
         }=0A=
     }=0A=
 =0A=
@@ -516,10 +479,6 @@ static void aspeed_soc_ast2700_init(Object *obj)=0A=
     object_initialize_child(obj, "intc", &a->intc[0], TYPE_ASPEED_2700_INT=
C);=0A=
     object_initialize_child(obj, "intcio", &a->intc[1],=0A=
                             TYPE_ASPEED_2700_INTCIO);=0A=
-    object_initialize_child(obj, "intc-ioexp0", &a->intcioexp[0],=0A=
-                            TYPE_ASPEED_2700_INTCIO);=0A=
-    object_initialize_child(obj, "intc-ioexp1", &a->intcioexp[1],=0A=
-                            TYPE_ASPEED_2700_INTCIO);=0A=
 =0A=
     snprintf(typename, sizeof(typename), "aspeed.adc-%s", socname);=0A=
     object_initialize_child(obj, "adc", &s->adc, typename);=0A=
@@ -763,22 +722,6 @@ static void aspeed_soc_ast2700_realize(DeviceState *de=
v, Error **errp)=0A=
     aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intc[1]), 0,=0A=
                     sc->memmap[ASPEED_DEV_INTCIO]);=0A=
 =0A=
-    /* INTCIOEXP0 */=0A=
-    if (!sysbus_realize(SYS_BUS_DEVICE(&a->intcioexp[0]), errp)) {=0A=
-        return;=0A=
-    }=0A=
-=0A=
-    aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intcioexp[0]), 0,=0A=
-                    sc->memmap[ASPEED_DEV_IOEXP0_INTCIO]);=0A=
-=0A=
-    /* INTCIOEXP1 */=0A=
-    if (!sysbus_realize(SYS_BUS_DEVICE(&a->intcioexp[1]), errp)) {=0A=
-        return;=0A=
-    }=0A=
-=0A=
-    aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&a->intcioexp[1]), 0,=0A=
-                    sc->memmap[ASPEED_DEV_IOEXP1_INTCIO]);=0A=
-=0A=
     /* INTC -> GIC0 - GIC127 */=0A=
     for (i =3D 0; i < ic->num_outpins; i++) {=0A=
         irq =3D qdev_get_gpio_in(DEVICE(&a->gic), i);=0A=
@@ -1094,8 +1037,6 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
 =0A=
     /* IO Expander */=0A=
     for (i =3D 0; i < sc->ioexp_num; i++) {=0A=
-        AspeedI2CClass *i2c_ctl;=0A=
-=0A=
         qdev_prop_set_uint8(DEVICE(&s->ioexp[i]), "board-idx", i);=0A=
         object_property_set_link(OBJECT(&s->ioexp[i]), "dram",=0A=
                                  OBJECT(s->dram_mr), &error_abort);=0A=
@@ -1109,13 +1050,13 @@ static void aspeed_soc_ast2700_realize(DeviceState =
*dev, Error **errp)=0A=
          * AST1700 INTCIO 0 -> AST2700 INTC input pin groups 6 and 7=0A=
          * AST1700 INTCIO 1 -> AST2700 INTC input pin groups 8 and 9=0A=
          */=0A=
-        icio =3D ASPEED_INTC_GET_CLASS(&a->intcioexp[i]);=0A=
+        icio =3D ASPEED_INTC_GET_CLASS(&s->ioexp[i].intcio);=0A=
         group_base =3D AST2700_IOEXP_GROUP_BASE + i * AST2700_IOEXP_GROUP_=
NUM;=0A=
         for (j =3D 0; j < AST2700_IOEXP_GROUP_NUM; j++) {=0A=
             irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
                             ic->inpin_group_names[ASPEED_INTC_ROUTE_PSP],=
=0A=
                             group_base + j);=0A=
-            qdev_connect_gpio_out_named(DEVICE(&a->intcioexp[i]),=0A=
+            qdev_connect_gpio_out_named(DEVICE(&s->ioexp[i].intcio),=0A=
                             icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP=
],=0A=
                             j, irq);=0A=
         }=0A=
@@ -1127,26 +1068,6 @@ static void aspeed_soc_ast2700_realize(DeviceState *=
dev, Error **errp)=0A=
         /* GPIO */=0A=
         sysbus_connect_irq(SYS_BUS_DEVICE(&s->ioexp[i].gpio), 0,=0A=
                            aspeed_soc_ast2700_get_irq(s, ASPEED_DEV_GPIO))=
;=0A=
-=0A=
-        /* I2C */=0A=
-        i2c_ctl =3D ASPEED_I2C_GET_CLASS(&s->ioexp[i].i2c);=0A=
-        for (j =3D 0; j < i2c_ctl->num_busses; j++) {=0A=
-            /*=0A=
-             * For I2C on AST1700:=0A=
-             * I2C bus interrupts are connected to the input pins of GICIN=
T192=0A=
-             * of IO expander Interrupt controller (INTC2/3), from bit 0 t=
o bit=0A=
-             * 15. Then, the output pin is connected to the INTC (CPU Die)=
 input=0A=
-             * pin, and its output pin is connected to the GIC.=0A=
-             *=0A=
-             * I2C bus 0 is connected to the input pin at bit 0.=0A=
-             * I2C bus 15 is connected to the input pin at bit 15.=0A=
-             */=0A=
-            irq =3D aspeed_soc_ast2700_get_irq_index(s,=0A=
-                                                   ASPEED_DEV_IOEXP0_I2C +=
 i,=0A=
-                                                   j);=0A=
-            sysbus_connect_irq(SYS_BUS_DEVICE(&s->ioexp[i].i2c.busses[j]),=
=0A=
-                               0, irq);=0A=
-        }=0A=
     }=0A=
 =0A=
     /* Unimplemented devices */=0A=
-- =0A=
2.43.0=0A=

