Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FFB606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=qB0W+QV+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcL-0008UY-Ug; Wed, 30 Dec 2026 00:52:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZg-00052n-6s; Wed, 30 Dec 2026 00:50:13 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZd-0007aN-BK; Wed, 30 Dec 2026 00:50:11 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rrm53AcvYvl+KewX1InmncGqN8LkxF5uq5/TZtBEnx/c0g2zWZGpyx4CrPRJOijZx7uKFnukVKRiRL/bhkuJOGo1obgUBiFFMnF7WmUz1h81DjB1mui07X8IyQCsA7Ath7tEo3SSVPUq4pjBmc2lsQpYIJtVzaDJ3tevkYcjIhyje7qbZSlsSZKLmMW6crkU9C9F8ye4MA5lubHCLGUWQ78WTDAYv6fyoTh4Wl63n3JO80i+gaCam44/K8DKUUcGlfrSOcpFHlIu/uq05gb5bszFgXhy31mSHMb40B56cYazgA6tnIiHdwVMQGP1TKlAHyFIXFNFNaqU72YtO8b/2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y5wSxAOCBmFF5u/4ZYLD1N8eDCJrr867NNTvNd3vGDc=;
 b=xXohGwrBKPtyjqB2wp3tq0wVFKHAS+i4G/LWSLq039wlKqi/C15cHjDY98w4nWc2BYMQUWacSsWItuoxlKPTese47CScPb+gfi1VXIvGk2BEbmFZciM0tGAVOj/4V/fofeIw4b/e+uETS9z+JJCZcMDX813qmfdJOoyF+6IVEg83UQPsRGsD4aan+suUhUmry2WaFendJrBXvVJ8cIb48UIBqvbjHwAkshKe+JmclYd1WgfVoqI4SC2rez8tAOpCf81MWJoFA9a0lN2ESzBrjLt85raHWGw9cu0V2m6ZsHLwQcRHPEtJb7IZdCN/G15+xkb35uk/acYU3TR6Sc9woA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y5wSxAOCBmFF5u/4ZYLD1N8eDCJrr867NNTvNd3vGDc=;
 b=qB0W+QV+zAMStC/EwCfcc3cIShB7rHNDIC8jMfffhGLq0ojhFYfj2+5ZmQaH5mXwSSZBAmfpssmXW2maDvWR6VYUcZAmVLsEcmyRNQbNMCTgp4uAQ/dPI30CmArJzebUzXUIMhh8ClnoP6o1G+RmPdPJn8aY6MOLgfUbFn1U7Toh6IbLiAZKBP2i4kIRgdNPyiJsOqs3XatDs34pY15nmu79u+8e5Q8KiE3xMXg2zulGGBn+fOKQMe2vGtirjzO5wPVABRWBlgG480DTU7YoAQan3otYTGwH5dDp6rAtWS6al/1R76jCG4PcZJbODgyKO2I5iVau0h+dCPfsAwG36A==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by PU5PR06MB667825.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:04 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:04 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 19/27] hw/arm/aspeed_ast27x0-ssp: Share all the UARTs with
 the SSP
Thread-Topic: [PATCH v1 19/27] hw/arm/aspeed_ast27x0-ssp: Share all the UARTs
 with the SSP
Thread-Index: AQHdmCGdn759p4dCqka1YxpaNfyZWw==
Date: Wed, 30 Dec 2026 05:50:04 +0000
Message-ID: <20261230054939.2760302-20-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|PU5PR06MB667825:EE_
x-ms-publictraffictype: Email
client-request-id: 12bb3cd4-32d1-4ea7-a95c-749b0f576eb9
request-id: ddb5eef9-1420-4789-b2ae-08df6638c072
x-ms-office365-filtering-correlation-id: ddb5eef9-1420-4789-b2ae-08df6638c072
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|56012099006|38070700021|22082099003|18002099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: JXznudoe6ovFni+pdUL6Al988qerOGA4FEuROydjhFFORxisdWcCRCPgFRXhRF7dFX89zdP3gsh3ApsLLlaaXXsU266JpfP6lHmdawHjdfTlf+klUagj/At3Nlo9YW2dYGMnu6iZW2gf1NnrWVtDaeC+kY31EKoIgUH1TQoSqqjqLt8fGKelIuTPKOhJ6JhXw2z7OuvwzqePnFhnjbDRVD0MIFjI6wmMhiSk8D23KsQ0wTMVdD/ROec0CM2I5YW7P7SQRNv1FQ80Hx7F1hA+G0QzrL9tsOhj3fSax8N1ySDLYZ1RN6LzvcWJvTH/NbKYkJjIlQfQVMsscZ9jE5AYqW4b3whUgnCW1L+hiUb7RiB6hUn/4rGYmeEADexR2rSfG2az3Y8Am0qLgDV/x7W1UWljJPAGegy0uWIY/6F7gNBdop+Qf3evxFKbb+ylK1/quEt2ZvnLQuwcfeccktalcMJvBzVFE+PAIfoRGTiBhuh0RSyGB3TuQOOifEqDBTSOtJa8NCqBMjRTRAireWTt/9AgBzzkHQXtBhNohjuN6y3jLNC5KG1HV+ePzBoHxZa8g89Y3nh2UT4P7XDDAYndi7g3oJjnLVjPrBXu1y5Crg28PXkql8QPGUbkguALYBsfON33yeVz7TkzyMnE2K/wfHhP+FOWQS1GlMDCO0tvZbfTwvFij8828TV4KUUJ6Dcoxt8p/oKJRt4ZCAVG/tewRv9wDPpj6OBvrGriUU4pdFg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(56012099006)(38070700021)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?xg08wRqNMxu+dhLSYOypSn5IEqnOxwFNAOaR29t5KteNWKc1Op9gSa2C1X?=
 =?iso-8859-1?Q?VHzXLV4EuIFIVyWOnaTWQ3cqxruYEY+w6cI5hrD33z/Yf1uDd0fGYCTKZi?=
 =?iso-8859-1?Q?ofvd8kwr3FAJfRbX9lE5/TspHPz/nT466MVxeq+Mdeq7iNRW686kJwjrBp?=
 =?iso-8859-1?Q?0dbtAQed8n3i2y6QnFjy9iNXSN1dcHtpnr57JkbyHdmSiGhJ8zeIYqA64Y?=
 =?iso-8859-1?Q?geMPCAQh9n5Heq4hkj1oGWK8yADgcXY0y2ctK96MqszYuZ6320JERb4hRk?=
 =?iso-8859-1?Q?/J961NDmXt+va3+jvEOzN2hUGaVflF6N2c/JKYWX/4wnA9AxrzpUzfYosR?=
 =?iso-8859-1?Q?0Q+z07omSgMQDhrOX/mWme/sUMbz6HjyBnMEPAVptZJyBiG3oKY3vnnpV0?=
 =?iso-8859-1?Q?msJM/2SD6GCwC4v3eY5BqrsXxSKY7gjYicBWXZCgA9LUVgTJzXm+sqpiQk?=
 =?iso-8859-1?Q?9Vitjs2T68ALIlUnwulHl2wOCAV4l+c1VgCNTEODlmQ4qBt0QscjJPZGso?=
 =?iso-8859-1?Q?sVrUpZuNn0aZ3JeVWCZW1n9DKY9OscyUY/XC8IZAmfe9t4SZAC6uRpVGvF?=
 =?iso-8859-1?Q?JyNi5BNJVxkwTUhR1oQyBiFy06HZgvvY9TfO65jIXCDgo+mS/HGZG+pYHM?=
 =?iso-8859-1?Q?qMe2F4UGFxtXU+qN2kh06XjvAYWW9pqd5BWuyAZvqtRbPpsCw6dMYvxIKA?=
 =?iso-8859-1?Q?J662jNiiAiqeWR6Ufr30JiTVyTzipbsMzLBjdI7j71wpSKYlSDBCAdbo9N?=
 =?iso-8859-1?Q?ZRDInkanRvmMM5IEaV4QRSTR4dtKAXgsN8ZqOIH4PS1c6ZpQpowMI1IRgb?=
 =?iso-8859-1?Q?e3c3uv4wDvF4B3mcU9RARKxGymsZR6Bbw7rD6aGuBPZ9u/Wi7EK0FO0mVN?=
 =?iso-8859-1?Q?lzXs/ruxdPBPeumITvxlfghmRdXh27rmpGKF03pKMHddFQSpP/loYb62Lb?=
 =?iso-8859-1?Q?Qot2FBoyJKoLQ4/po3T6do5uvmbWVBuk5OWJVIPqdvH58CCjvO1hXE8LxN?=
 =?iso-8859-1?Q?gCjDL+T0Bt/832vTb9TLlg0btzahz0cLSUEKhLCH69TWiseezWrb39xwPW?=
 =?iso-8859-1?Q?xsVM8oP8FBTPv0tsQ03Rm0S0B912meNyzpktbD/TH1kZOweB5+WNqhDFq0?=
 =?iso-8859-1?Q?ksHfcJV/mN3CXcQpVZvLwb87HQg5QyHDvfvptbSFzwzsnvEQ+6OuhNz/uW?=
 =?iso-8859-1?Q?kKGIWEF1qNZ2LXs29nQiKYWE7QWQJfmD+zejqU2ZNaCz6IPSRdj2volEiv?=
 =?iso-8859-1?Q?Z5f2EhB0zxIyrc8uKart9xqIx1GhpkEd9zLEOYGwPfgkXENeMaCCDgTLrS?=
 =?iso-8859-1?Q?7SPN7nX7X6TND8EOV5WBKfrH1g6XLFOVS4Z3lHbyvpuBxrn4wXy7g2dMXo?=
 =?iso-8859-1?Q?kOnL/1hclN8a5l830I8ybXKiYkE1bJnKgwhnLPibv6JQCro4Tcbss1t9jG?=
 =?iso-8859-1?Q?MsP6rrqhz7G2hxTXEdAsD+LM0wqxl3JCmo3swwlO0C1uWxpf5lZY/pUgq+?=
 =?iso-8859-1?Q?71g9l5O6FD4GXSssMfc7UuGKYtd2zpGp0rNkKKHK2BkHkoG5KpfpwJsvgI?=
 =?iso-8859-1?Q?ztuqrXZloe3GYI1/Av55KrzWrlYBBuAJrRPnqlIJC7oZyuUQhgzG/TFYEc?=
 =?iso-8859-1?Q?FpIHPOiI/tj4/5wTbvwcu3u2cb9Voe3MPUmsnkNCs+pGhUM3f97htRMmVj?=
 =?iso-8859-1?Q?q5bIJUBHwL4lgHQrAXzJ4ej2yAUIevsYaZ82OE/p1c8vwip1n1fvsl8kfV?=
 =?iso-8859-1?Q?olhOStVH/LNXZ3ZjKPtNc6amdIxI8aJa2fI/l5X2kNvwDccZW7k6esLVBG?=
 =?iso-8859-1?Q?EB52yvqx5g=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddb5eef9-1420-4789-b2ae-08df6638c072
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:04.2243 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: J2GKMF9tTHCIfQoo4+QAo1jlE9zPf5u3XK+lL52gstXvpWa6OfA8Vl1aLJ0eHEw5QzC80k83UtI3/oCx3F+Lh+K6n7GebUFRwo/RZkoMftA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU5PR06MB667825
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
But the SSP only has UART4, so its firmware cannot use another UART.=0A=
=0A=
Add an alias of each UART of the PSP to the SSP memory. The interrupts do=
=0A=
not need a change. The SSP firmware sets the route registers for the UARTs=
=0A=
that it uses.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/arm/aspeed_coprocessor.h |  8 +++--=0A=
 hw/arm/aspeed_ast27x0-fc.c          | 12 ++++---=0A=
 hw/arm/aspeed_ast27x0-ssp.c         | 49 ++++++++++++++++++++++++++---=0A=
 3 files changed, 57 insertions(+), 12 deletions(-)=0A=
=0A=
diff --git a/include/hw/arm/aspeed_coprocessor.h b/include/hw/arm/aspeed_co=
processor.h=0A=
index 007a46614f..26e42b0de2 100644=0A=
--- a/include/hw/arm/aspeed_coprocessor.h=0A=
+++ b/include/hw/arm/aspeed_coprocessor.h=0A=
@@ -44,15 +44,16 @@ struct Aspeed27x0CoprocessorState {=0A=
     ARMv7MState armv7m;=0A=
 =0A=
     /*=0A=
-     * SCU, SCUIO, FMC, INTC and INTCIO are not owned by this coprocessor:=
=0A=
-     * they are shared with the main PSP SoC, and only aliased into this=
=0A=
-     * coprocessor's own address space here.=0A=
+     * SCU, SCUIO, FMC, INTC, INTCIO and UART are not owned by this=0A=
+     * coprocessor: they are shared with the main PSP SoC, and only aliase=
d=0A=
+     * into this coprocessor's own address space here.=0A=
      */=0A=
     MemoryRegion scu_alias;=0A=
     MemoryRegion scuio_alias;=0A=
     MemoryRegion fmc_alias;=0A=
     MemoryRegion intc_alias;=0A=
     MemoryRegion intcio_alias;=0A=
+    MemoryRegion uart_alias[ASPEED_UARTS_NUM];=0A=
     MemoryRegion dram_remap[2];=0A=
     MemoryRegion *dram;=0A=
     Aspeed2700SCUState *scu;=0A=
@@ -60,6 +61,7 @@ struct Aspeed27x0CoprocessorState {=0A=
     AspeedSMCState *fmc;=0A=
     AspeedINTCState *intc;=0A=
     AspeedINTCState *intcio;=0A=
+    SerialMM *uart[ASPEED_UARTS_NUM];=0A=
 };=0A=
 =0A=
 #define TYPE_ASPEED27X0SSP_COPROCESSOR "aspeed27x0ssp-coprocessor"=0A=
diff --git a/hw/arm/aspeed_ast27x0-fc.c b/hw/arm/aspeed_ast27x0-fc.c=0A=
index f93c1af60b..ca9e82cd50 100644=0A=
--- a/hw/arm/aspeed_ast27x0-fc.c=0A=
+++ b/hw/arm/aspeed_ast27x0-fc.c=0A=
@@ -135,6 +135,8 @@ static bool ast2700fc_ca35_init(MachineState *machine, =
Error **errp)=0A=
 static bool ast2700fc_ssp_init(Ast2700FCState *s, AspeedSoCState *psp,=0A=
                                Error **errp)=0A=
 {=0A=
+    int i;=0A=
+=0A=
     s->ssp_sysclk =3D clock_new(OBJECT(s), "SSP_SYSCLK");=0A=
     clock_set_hz(s->ssp_sysclk, 200000000ULL);=0A=
 =0A=
@@ -147,10 +149,6 @@ static bool ast2700fc_ssp_init(Ast2700FCState *s, Aspe=
edSoCState *psp,=0A=
     object_property_set_link(OBJECT(&s->ssp), "memory",=0A=
                              OBJECT(&s->ssp_memory), &error_abort);=0A=
 =0A=
-    object_property_set_link(OBJECT(&s->ssp), "uart",=0A=
-                             OBJECT(&psp->uart[4]), &error_abort);=0A=
-    object_property_set_int(OBJECT(&s->ssp), "uart-dev", ASPEED_DEV_UART4,=
=0A=
-                            &error_abort);=0A=
     object_property_set_link(OBJECT(&s->ssp), "sram",=0A=
                              OBJECT(&psp->sram), &error_abort);=0A=
     object_property_set_link(OBJECT(&s->ssp), "dram",=0A=
@@ -165,6 +163,12 @@ static bool ast2700fc_ssp_init(Ast2700FCState *s, Aspe=
edSoCState *psp,=0A=
                              OBJECT(&s->ca35.intc[0]), &error_abort);=0A=
     object_property_set_link(OBJECT(&s->ssp), "intcio",=0A=
                              OBJECT(&s->ca35.intc[1]), &error_abort);=0A=
+    for (i =3D 0; i < ASPEED_UARTS_NUM; i++) {=0A=
+        g_autofree char *name =3D g_strdup_printf("uart%d", i);=0A=
+=0A=
+        object_property_set_link(OBJECT(&s->ssp), name,=0A=
+                                 OBJECT(&psp->uart[i]), &error_abort);=0A=
+    }=0A=
     if (!qdev_realize(DEVICE(&s->ssp), NULL, errp)) {=0A=
         return false;=0A=
     }=0A=
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c=0A=
index 1727f70580..b30a210c71 100644=0A=
--- a/hw/arm/aspeed_ast27x0-ssp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-ssp.c=0A=
@@ -126,6 +126,14 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     intc =3D ASPEED_INTC_GET_CLASS(a->intc);=0A=
     intcio =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
 =0A=
+    for (i =3D 0; i < ASPEED_UARTS_NUM; i++) {=0A=
+        if (!a->uart[i]) {=0A=
+            error_setg(errp, TYPE_ASPEED27X0SSP_COPROCESSOR=0A=
+                       ": 'uart%d' link is not set", i);=0A=
+            return;=0A=
+        }=0A=
+    }=0A=
+=0A=
     /* AST27X0 SSP Core */=0A=
     armv7m =3D DEVICE(&a->armv7m);=0A=
     qdev_prop_set_uint32(armv7m, "num-irq", 256);=0A=
@@ -230,11 +238,16 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState=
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
@@ -260,6 +273,32 @@ static const Property aspeed_27x0_coprocessor_properti=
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
 static void aspeed_soc_ast27x0ssp_class_init(ObjectClass *klass,=0A=
-- =0A=
2.43.0=0A=

