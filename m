Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77AF606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=C9iSSo+W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcM-00007K-IW; Wed, 30 Dec 2026 00:52:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xima1-00058D-RM; Wed, 30 Dec 2026 00:50:42 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZk-00006P-AZ; Wed, 30 Dec 2026 00:50:19 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bWvGm1iJ+VQF9z8O2LaCqgBRsJ1PfrkpSg5W+Mo6XMj/z4f6D2GGqi7nPSNdM//9ouZlvDDYQ7Gd9D2Xd3wK2udqZPgG7oVOBmv5bMPO8URBzip+bH6DJJzWphiiBH1IZSYbgVyCLMyvvETSNEdLTomQ3qiQxde2lDI/b1P84oWjTEeQMRtSmFP2nZPL+TYfNHMVtEt1gbK/1piZhirr/sf9DFDWDbdvPoLBlef7orN9mYfasSRpJGzTDmLWGmnk/n1ZXXbOXRnp/e0OINJAGU4zmvT4XYAbJE1c53RnCTLAAZYDu5O81VenkceSif8gtsvjcdYQXe0HiHhnwcvdOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bPZbX9g/X2kV1Nq176dFCFBAH5yvXOIoVUkMHkW8iHA=;
 b=A59cRwGkdr3A3+O6YS2vNvbEVkq+O/Wb0zA5UHD9nsCHQNB74QDIuo6vtvcZd7ryuihZH6+rgL8B5gs7AuTcdTospC37k2OuoqIBk24lqz55tfDk0eCvfxTz5JcSnv4UPW6wJ/dcOQCweN52rXiLSzmQFcAjVqfydmjz1hRML4RQ5s1vnKLOGlfdtMHOpwjv4ocVKWnpmKXFfYCzgaIyzL1lBBVgwmNVdbfIaEmaR58XaZ8x5SYOO+/g+gHmZs2ibp8wl3q8iXLA/KDzJeVdq8zzsmzdPN4wIMIDd4jwLUuy1v/86A3myVgfrxz2RC2C0O2IrmUYi95jH959cPdnzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bPZbX9g/X2kV1Nq176dFCFBAH5yvXOIoVUkMHkW8iHA=;
 b=C9iSSo+W1xkdIV9l7zes8upp9Ni3ylZboqhNz+NtW9oajRlUjt2P87M9hrsniNhBa5OpsJZZcqIPNXd3eXkMS0RR8E3pMF7Ead5yNE76ejIDbe2eVMPPT2BOVBHbKOispO2LIjmPcKKkh9amWNpkxVMSQinbnKa3VG1p09LJyfdxBNFFh3Hw3qFcMiOVf6jTW77J7hR2gHFozuNgsiFQlHG4buSFsNG7NJZwUN0wcb2dP0H+8wuM89CZkPSmf7dH/Lj7vLX/q/Gy8d1IsJWSDeSzFt5NtqQAQShMpEjWtj0Le6+1H9uSWKgh4z8OHC2190hETvxVYjMnBMsr54AViw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUXPR06MB8606.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:10 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:10 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 24/27] hw/intc/aspeed_intc: Use the AST2700 INTCIO model
 for the AST1700
Thread-Topic: [PATCH v1 24/27] hw/intc/aspeed_intc: Use the AST2700 INTCIO
 model for the AST1700
Thread-Index: AQHdmCGhj7sCKuu/IEyuvMoaj9ZRqg==
Date: Wed, 30 Dec 2026 05:50:10 +0000
Message-ID: <20261230054939.2760302-25-jamin_lin@aspeedtech.com>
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
client-request-id: be2e0484-4e11-4d94-9b3b-c4f7b9bbea5b
request-id: 6abe0ea2-6580-46fe-0510-08df6638c41a
x-ms-office365-filtering-correlation-id: 6abe0ea2-6580-46fe-0510-08df6638c41a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261009221227099003|261102123227099003|261026140227099003|261028144727099003|56012099006|3023799007;
x-microsoft-antispam-message-info: Z9ihe8wazVZlZNhJlSgFm3aQD2hrvciqsDVLPErWOgU/paR11L5kX1OqlGtN6scj4JaMSEMmPMcRHylDNxXrSIn7EsG4Gj3dC2u0UDGpeS24O5TJxtok035S1YPVh0KDHWsLRK96Oh/4w6I5JNjaFWU1fOx8vvwdrgl3AR2Ra7nIzwAkiVizTlgFLtdgnz7K/RCTBcsh1eum92+eHBCEJK8JptNOwh1N0ybqegxA9qVjMJjTI4KiGgihGOvHIa2v6ZIbQReCL4ZBaCbIbuIlMbfGfwWY2sYW99OEzbREAZD35WQuxrqrkdSv8TLxmYIpqMVnmuFXVG7+aij6lCY+tIRGis7NAlgHgws0h44kMfvR6ckt4MXL0nkqQo8y48qkSY0SzPFSzYZmAvdeW/dhMCUZ2RSYu+iKZEA1N1Auk1ISNzQlOWn/s/xj9D32Waq0es25IYjsYDuWmtT/xHtj9o/hPeXXCT7Ib4ZzTvQxjquAfvh1zwm45IcjhGVPdEaus8iXnpIyEEygRZRqv8UXT+2yAQHfpd9eYH12mKm4TWLlffYM9ToWPPSAPZUh15HOEYDsw8RLAQZCjXliZy2k6EJg7p3MDRThFBlu9HkTK49WGP3KVgC7I9UPgwFK/3tXbihqLvj3GvR7g9fCz49dFjt3UCf+BpFkIV1UriUoHitbiov5y+R6asyrpkDeOsSA/nUowpxpJeeev4DKfrCda0EEUNvN5xZzzE+RL2BKOBg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261026140227099003)(261028144727099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?6Vyuzwak4Vu4wBYQgSEljU2XboCUzvCFebq5fAvSRoA8WsEHVv5j+tBF6K?=
 =?iso-8859-1?Q?UYgb2tb9aI70MH/IAirCDrOuZ1gNO8AlWS08424cCZpE5f/wEBdLMGaumg?=
 =?iso-8859-1?Q?BDiL9r+jP0E1u2mIbggMpdOnpV9+zPPFWThxwCk8UABlepXHL3OnRlIKN3?=
 =?iso-8859-1?Q?1V4ZOjX2vOveXSwpkJOUzpQzkIIV4ukcDH20/SGiDTR4R3VXhoGp5PPJWd?=
 =?iso-8859-1?Q?WKuZIQM7OEn6kSO3S9KuBhRBRrCPqXLN1eznE4X0rOoPBFTvHiv17Noz5K?=
 =?iso-8859-1?Q?LKjshEr2fxUgTl9fdHNdIi3ZSa4vzlJz5wsx7TB/XDdeuUs3ZWCQLQoC1c?=
 =?iso-8859-1?Q?YXesDS3dX50tt+VgT3XX1jvkcT1+sDqobBrbVpm+qelqIdVUb2XP6d86vA?=
 =?iso-8859-1?Q?b7sJ7Cw9VP94GxDa+t/z+oiTid7JVkgk2lQzOHOIFvv3fiOc6ZQCEE3F2S?=
 =?iso-8859-1?Q?g+LYxQwRCo3rLMr0SfK/1LIK/NhkqRSaGBwPdbjuSOsOlrl25r0DxcFCUX?=
 =?iso-8859-1?Q?JW4ticOBSUEN0cSh912ev3g/ZFXPMIPVsS04StVlXe1oHMgCEvu3Qco+9U?=
 =?iso-8859-1?Q?oVscSqafPnMCkBiFqvftBDBKP3w7rrcGVekDvFN2VOLgGh6evMfo2Puo/M?=
 =?iso-8859-1?Q?p9WuLMg3zoiVIyV/vbctSEcT2HGKDMFgPCO0df21GImHO1LEPOUFrC3GuE?=
 =?iso-8859-1?Q?Lej4J6wIPxc/MdtiQ6GOMgftigpTjY+kxubu13Gr5DytoDaCsAYT7V1aJi?=
 =?iso-8859-1?Q?dXYtbrlB6MP/m6QlgP4qe6j4xTdtBxJw9Hhipj7j8lPKsVpYTNfrWnZMKr?=
 =?iso-8859-1?Q?aPgtwv3GZdEbtWBSs+HvOqNPpQn/2+K29uGeT7O7mfBMoKzQTRdUPkd2K0?=
 =?iso-8859-1?Q?DRackugUwWbjqRRogGm+oJvhfW9IZYiZw9ukhn9rfGk3rLnAdDBelq2osS?=
 =?iso-8859-1?Q?G/SuL8i20dR6VJZy1ot6mqiOjlJQKVM2WvNUkRR8lcIcK5lYAsrYtLTAKX?=
 =?iso-8859-1?Q?BLS5J7JtQcgvX+z6cs66qS6UjsReGchhPmp0IFKsKR5RmhpfU7Q8sxf4rF?=
 =?iso-8859-1?Q?AmFwnRqokgnlohq+F3DGJHzLue2VxdWhgtLCLanXG8rMjQtWMooINITEz6?=
 =?iso-8859-1?Q?MfzGb5HL/C5U0zpRRg6bc/gKEYPl3IJjnstTsq41xCn5lBBihAo9+gx0Su?=
 =?iso-8859-1?Q?p+bQuLwyL1yEoqqjSAwgDuEbcM/mgKVYfOKo8+VlH7KZ4WYhHFR3itm4eu?=
 =?iso-8859-1?Q?x5UXc4MWAI29nHsKhSQYlCHeeEMZCHMao42slYyNeAWG2k6gHcREuprsLG?=
 =?iso-8859-1?Q?MmoH4zwf+jZLC1i/jlf+8O1hI3sRu/VNqbOVEHx5qZZJOK2Wadxb1Rc7Q/?=
 =?iso-8859-1?Q?z/iEzfscAr/G3w5pX/r5hbTjjr9B+z+jzrscMoAptMhNFQdsEVqZhp3NDZ?=
 =?iso-8859-1?Q?CcBzeUXkahwZGspfiwvmzcJ9hRLGwLqtDlCXLcMi9k902APXX9ctlPtriM?=
 =?iso-8859-1?Q?IIUszxGvw7Lsgl8bB6rkm8pg38ZOc14qanxG9qypT8W9dWK6LdqLMQVC9a?=
 =?iso-8859-1?Q?fjWnKh3EquBwEQhlF2dnJoOzPFm0VGZU/J9A12uHI7lZwzGVR5bna/7ebF?=
 =?iso-8859-1?Q?ZJvqnBaJa06IYK8p8NHLHOkiwuzMcjzfSC1j8FJdRthClSU/FNPDMypJi3?=
 =?iso-8859-1?Q?0RnflL6ZvAQDIlyRTy+V6m0GhSGHbF43naeniXgAJ+jjky2pbRXXUk8KLF?=
 =?iso-8859-1?Q?OeIfMtcK6pnc9gqqQB+yckXniCB7EgCugIcImx/IhPTaAL6+BQM5Mj+HKQ?=
 =?iso-8859-1?Q?WtZfUwGJ2A=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6abe0ea2-6580-46fe-0510-08df6638c41a
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:10.3718 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3xnmTMeIrIkYinAEht+xFcbN9R9NOGj1MlQ3z54AX9lolsOReqnax/zAFeI7I3fLHdzg2RlVipIDOyMMEjUvi1rZNgS8Kf8NzNCfcbKTCUI=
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2700 SoC has two IO expanders (AST1700). Each AST1700 has its own=0A=
INTCIO, and it is the same hardware as the AST2700 INTCIO.=0A=
=0A=
But QEMU has one AST2700 INTCIO model and two AST1700 INTCIO models. The tw=
o=0A=
AST1700 INTCIO models are the same. Only the AST2700 INTC pins are=0A=
different:=0A=
=0A=
  AST1700 INTCIO 0 -> AST2700 INTC "psp-group-in" 6 and 7=0A=
  AST1700 INTCIO 1 -> AST2700 INTC "psp-group-in" 8 and 9=0A=
=0A=
The AST2700 SoC code can connect these pins, so the two AST1700 INTCIO=0A=
models are not needed. Remove them, and use the AST2700 INTCIO model.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |  2 --=0A=
 hw/arm/aspeed_ast27x0.c       | 33 ++++++++++++++-------=0A=
 hw/intc/aspeed_intc.c         | 54 -----------------------------------=0A=
 3 files changed, 23 insertions(+), 66 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index 0414e17a5e..d65b1f1c92 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -14,8 +14,6 @@=0A=
 #define TYPE_ASPEED_INTC "aspeed.intc"=0A=
 #define TYPE_ASPEED_2700_INTC TYPE_ASPEED_INTC "-ast2700"=0A=
 #define TYPE_ASPEED_2700_INTCIO TYPE_ASPEED_INTC "io-ast2700"=0A=
-#define TYPE_ASPEED_2700_INTCIOEXP1 TYPE_ASPEED_INTC "-ast2700-ioexp1"=0A=
-#define TYPE_ASPEED_2700_INTCIOEXP2 TYPE_ASPEED_INTC "-ast2700-ioexp2"=0A=
 =0A=
 OBJECT_DECLARE_TYPE(AspeedINTCState, AspeedINTCClass, ASPEED_INTC)=0A=
 =0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index 2043ad0e73..5fbb0b740a 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -100,6 +100,13 @@ static const hwaddr aspeed_soc_ast2700_memmap[] =3D {=
=0A=
 =0A=
 #define AST2700_MAX_IRQ 256=0A=
 =0A=
+/*=0A=
+ * AST2700 INTC input pin groups 6 to 9 (GIC198 to GIC201) are for the IO=
=0A=
+ * expanders (AST1700). Each AST1700 uses two groups.=0A=
+ */=0A=
+#define AST2700_IOEXP_GROUP_BASE 6=0A=
+#define AST2700_IOEXP_GROUP_NUM 2=0A=
+=0A=
 /* Shared Peripheral Interrupt values below are offset by -32 from datashe=
et */=0A=
 static const int aspeed_soc_ast2700a1_irqmap[] =3D {=0A=
     [ASPEED_DEV_SDMC]      =3D 0,=0A=
@@ -510,9 +517,9 @@ static void aspeed_soc_ast2700_init(Object *obj)=0A=
     object_initialize_child(obj, "intcio", &a->intc[1],=0A=
                             TYPE_ASPEED_2700_INTCIO);=0A=
     object_initialize_child(obj, "intc-ioexp0", &a->intcioexp[0],=0A=
-                            TYPE_ASPEED_2700_INTCIOEXP1);=0A=
+                            TYPE_ASPEED_2700_INTCIO);=0A=
     object_initialize_child(obj, "intc-ioexp1", &a->intcioexp[1],=0A=
-                            TYPE_ASPEED_2700_INTCIOEXP2);=0A=
+                            TYPE_ASPEED_2700_INTCIO);=0A=
 =0A=
     snprintf(typename, sizeof(typename), "aspeed.adc-%s", socname);=0A=
     object_initialize_child(obj, "adc", &s->adc, typename);=0A=
@@ -699,13 +706,14 @@ static bool aspeed_soc_ast2700_pcie_realize(DeviceSta=
te *dev, Error **errp)=0A=
 static void aspeed_soc_ast2700_realize(DeviceState *dev, Error **errp)=0A=
 {=0A=
     int i;=0A=
+    int j;=0A=
     Aspeed27x0SoCState *a =3D ASPEED27X0_SOC(dev);=0A=
     AspeedSoCState *s =3D ASPEED_SOC(dev);=0A=
     AspeedSoCClass *sc =3D ASPEED_SOC_GET_CLASS(s);=0A=
     AspeedINTCClass *ic =3D ASPEED_INTC_GET_CLASS(&a->intc[0]);=0A=
     AspeedINTCClass *icio =3D ASPEED_INTC_GET_CLASS(&a->intc[1]);=0A=
     g_autofree char *name =3D NULL;=0A=
-    const char *outpin_name;=0A=
+    int group_base;=0A=
     qemu_irq irq;=0A=
     int uart;=0A=
 =0A=
@@ -1097,14 +1105,19 @@ static void aspeed_soc_ast2700_realize(DeviceState =
*dev, Error **errp)=0A=
         aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&s->ioexp[i]), 0,=0A=
                         sc->memmap[ASPEED_DEV_LTPI_IO0 + i]);=0A=
 =0A=
+        /*=0A=
+         * AST1700 INTCIO 0 -> AST2700 INTC input pin groups 6 and 7=0A=
+         * AST1700 INTCIO 1 -> AST2700 INTC input pin groups 8 and 9=0A=
+         */=0A=
         icio =3D ASPEED_INTC_GET_CLASS(&a->intcioexp[i]);=0A=
-        /* INTC_IOEXP output[i] -> INTC0.input[i] */=0A=
-        outpin_name =3D icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP];=
=0A=
-        for (int j =3D 0; j < icio->num_outpin_groups; j++) {=0A=
+        group_base =3D AST2700_IOEXP_GROUP_BASE + i * AST2700_IOEXP_GROUP_=
NUM;=0A=
+        for (j =3D 0; j < AST2700_IOEXP_GROUP_NUM; j++) {=0A=
             irq =3D qdev_get_gpio_in_named(DEVICE(&a->intc[0]),=0A=
-                            ic->inpin_group_names[ASPEED_INTC_ROUTE_PSP], =
j);=0A=
-            qdev_connect_gpio_out_named(DEVICE(&a->intcioexp[i]), outpin_n=
ame,=0A=
-                                        j, irq);=0A=
+                            ic->inpin_group_names[ASPEED_INTC_ROUTE_PSP],=
=0A=
+                            group_base + j);=0A=
+            qdev_connect_gpio_out_named(DEVICE(&a->intcioexp[i]),=0A=
+                            icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP=
],=0A=
+                            j, irq);=0A=
         }=0A=
 =0A=
         /* ADC */=0A=
@@ -1117,7 +1130,7 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
 =0A=
         /* I2C */=0A=
         i2c_ctl =3D ASPEED_I2C_GET_CLASS(&s->ioexp[i].i2c);=0A=
-        for (int j =3D 0; j < i2c_ctl->num_busses; j++) {=0A=
+        for (j =3D 0; j < i2c_ctl->num_busses; j++) {=0A=
             /*=0A=
              * For I2C on AST1700:=0A=
              * I2C bus interrupts are connected to the input pins of GICIN=
T192=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index 31c658786c..89b9dbeea4 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -950,50 +950,6 @@ static void aspeed_2700_intc_class_init(ObjectClass *k=
lass, const void *data)=0A=
     aic->outpin_names =3D aspeed_intc_outpin_names;=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ=0A=
-aspeed_2700_intcioexp2_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
-    {0, 8, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
-    {1, 9, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
-};=0A=
-=0A=
-static void aspeed_2700_intcioexp2_class_init(ObjectClass *klass,=0A=
-                                              const void *data)=0A=
-{=0A=
-    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_CLASS(klass);=0A=
-=0A=
-    dc->desc =3D "ASPEED 2700 IOEXP2 INTC Controller";=0A=
-    aic->num_lines =3D 32;=0A=
-    aic->num_inpin_groups =3D 2;=0A=
-    aic->num_outpin_groups =3D 10;=0A=
-    aic->nr_regs =3D 0x158 >> 2;=0A=
-    aic->reg_ops =3D &aspeed_intcio_ops;=0A=
-    aic->irq_table =3D aspeed_2700_intcioexp2_irqs;=0A=
-    aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcioexp2_irqs);=0A=
-}=0A=
-=0A=
-static AspeedINTCIRQ=0A=
-aspeed_2700_intcioexp1_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
-    {0, 6, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
-    {1, 7, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
-};=0A=
-=0A=
-static void aspeed_2700_intcioexp1_class_init(ObjectClass *klass,=0A=
-                                              const void *data)=0A=
-{=0A=
-    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_CLASS(klass);=0A=
-=0A=
-    dc->desc =3D "ASPEED 2700 IOEXP1 INTC Controller";=0A=
-    aic->num_lines =3D 32;=0A=
-    aic->num_inpin_groups =3D 2;=0A=
-    aic->num_outpin_groups =3D 10;=0A=
-    aic->nr_regs =3D 0x158 >> 2;=0A=
-    aic->reg_ops =3D &aspeed_intcio_ops;=0A=
-    aic->irq_table =3D aspeed_2700_intcioexp1_irqs;=0A=
-    aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcioexp1_irqs);=0A=
-}=0A=
-=0A=
 static AspeedINTCIRQ aspeed_2700_intcio_irqs[] =3D {=0A=
     {0, 0, 1, R_GICINT192_EN, R_GICINT192_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
     {1, 1, 1, R_GICINT193_EN, R_GICINT193_STATUS, ASPEED_INTC_ROUTE_PSP},=
=0A=
@@ -1049,16 +1005,6 @@ static const TypeInfo aspeed_intc_types[] =3D {=0A=
         .name =3D TYPE_ASPEED_2700_INTCIO,=0A=
         .parent =3D TYPE_ASPEED_INTC,=0A=
         .class_init =3D aspeed_2700_intcio_class_init,=0A=
-    },=0A=
-    {=0A=
-        .name =3D TYPE_ASPEED_2700_INTCIOEXP1,=0A=
-        .parent =3D TYPE_ASPEED_INTC,=0A=
-        .class_init =3D aspeed_2700_intcioexp1_class_init,=0A=
-    },=0A=
-    {=0A=
-        .name =3D TYPE_ASPEED_2700_INTCIOEXP2,=0A=
-        .parent =3D TYPE_ASPEED_INTC,=0A=
-        .class_init =3D aspeed_2700_intcioexp2_class_init,=0A=
     }=0A=
 };=0A=
 =0A=
-- =0A=
2.43.0=0A=

