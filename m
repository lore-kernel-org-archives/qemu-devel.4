Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50935606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=VmolhODB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximb9-0005jB-Sb; Wed, 30 Dec 2026 00:51:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZX-0004yl-2I; Wed, 30 Dec 2026 00:50:03 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZU-0004rZ-T7; Wed, 30 Dec 2026 00:50:02 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L40g0RIu5Q9iqqsQiAQYiTj7NrWyMebEujvYiiIszoRSLzHNFB7GySg7uGM7kuwv0MyX1UdevmzDTIWPlEkoaxvVX59iI8/lCINcLydSxBUICJsTwvtrzZWm5TdHzOZhXLUzbg8ioFVnTvwBwC2dDTqK+Fwoa3xMgL6RZ0wyzhvRXdJQRo1AnloUl6CYERgH1DLHE2U8PiZjvGRTOo3niN4SzmdUeVurVm957Zr3MnQ7KGB008wBU9T4fDsCJeVpSFbfjtESCpZavWlrL+6deTmCMaoeooI9VrO2rpp6Z3e2ecPfpyp5bnY0uBNQzANTQ+CPmkaANMeJKyEc7hYzxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f+dE1VjTS8Mo7AyA1Of8gG8hzFYHn2LhXAqkpZxbSqs=;
 b=gZ9Jh1SQwNSpGsH6buMAZW8ghtD8qUwZYEr+2qgqsHVgwxffyZK6tsDlaCiS420b0zEyLkshyoLE3Fifp9RDlwB3W/2MpK0+kVoaKcc1o75s8t1s2zRnS/JyZnFFAaABGx8YGiUIRXUxaFzLwuz7/a0h92MVc8zTsGU5cM7Kjy0AdOxuIIx8Kekgu8Vfw2XsJRCJNacwR5QxkDFRh3xnWo8/4ZQtiz7imKB/FjfTfVka5V6ei5RNulaDR/yAxynJR3gZ9PzhE2AUCAPu2IXrBkm4E1vRVPNlJN3ldx5lEFWefpau9kkQPlL+p7b2ObSFBmIXnXbHhte7D3KGZ02Q9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f+dE1VjTS8Mo7AyA1Of8gG8hzFYHn2LhXAqkpZxbSqs=;
 b=VmolhODBsaLL87MQVHg5RbyDULONA3W3WCQtZMGBHvcWc2AmkcmId6P5yPrY/qAf/7f6Whm1gYe9XkgSDKX2cfzibWf1XeZxZx/WYPHdfyIvVtSVLcmTR3La0Ff62CdB2KvTWM1DIX0vwLX3/P9DoyG4zUjHdewF1JB88wyIXDznPV8qXZWCdF7UZnrrBtScewttBkI5ZtO/vuFgjy7RvuBusF/mc7HQkPqzkDeGke3BS3XnjZM1BcUHMpVf7mBKhulga91XtSQocsYJHZwEKbGMtAfMHhRCQK1Q2GCPMxkisQ9lNPLvF1Pb2f6rAW4/AkeGINsUkRrH3NsnG0C5Gg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUYPR06MB8939.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:56 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:56 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 13/27] hw/intc/aspeed_intc: Remove the old TSP models
Thread-Topic: [PATCH v1 13/27] hw/intc/aspeed_intc: Remove the old TSP models
Thread-Index: AQHdmCGZX3tHS0XTSUWNXAUgdo+P5g==
Date: Wed, 30 Dec 2026 05:49:56 +0000
Message-ID: <20261230054939.2760302-14-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUYPR06MB8939:EE_
x-ms-publictraffictype: Email
client-request-id: 44fc6bfd-096e-4f43-b769-ecb2a6e9fffa
request-id: eb792706-d50d-4d37-17e9-08df6638bbdf
x-ms-office365-filtering-correlation-id: eb792706-d50d-4d37-17e9-08df6638bbdf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|1800799024|376014|5023799004|56012099006|38070700021|22082099003|18002099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261009221227099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: Gct+PeGrT7iTURa0I125+Q5WIIcoFFvRH7wBZ1wDF0Fn1vKwZ/x1nQvZK3QMmnAbMeJJT6u1qtzfjE8mVXnsd8zODzO5N949FJ7QzL4HZjelQVtF73MMbQojZVW3jCpNLwga42olaPFBK5LSSanDj+sDM2QPw0UaQI/ufodPyoTh3VoeFY/S+0fS+yz7mrcu2Hi5WyZeBWB7C8K8kqU/ATYI3HAQz+lV4PqQaUqXP29k07eC4V3zVvDUYzTuwYioYKuOaK4OPaUkGyPrFMDdx7/7UknFTqIbgU2DVGqZGwliTDqUCXIQ7DtLextnxgQmEV+pDlWygnDO1jffJu2EUED5nR69NXyQlFtUs0k+N7h45smd5/8sRefTfiPevUCqRtsWqBENOXqPdO6PJ94d+PyB3oke0jLat7TBLV3Zs8mZK+WMOyMdNyMMHzAszwVGD55H0BsKCzndtsmp/NZwHsVxF58L+2pHJSoY8SorLdP6NKwRC++g30jK/83luYNSot6F9JBAGOfQn7LZNWj9V+DsRxAsGcOs20Ud4eGmIlrUwemGcVmrqhVTi6/RiwgFQmbABpHh0IKKXQXmfyetQRvZ0gYEYhFXV7i9FCPADuYzPoSr9Bgnb8SPp6yvyu9xa8uyHx93K90qPZH0kjuUiiNmNq9ROgjWdlVzFbtXKpsElV+nphYAVtqx2kkRcWsZ3t/qaz9HkO4oQCZKroLFiTTRp/PnclU5dJ7XzwisxnI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(5023799004)(56012099006)(38070700021)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261009221227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?nuoeY5Jpqu/xEjfLtcstKtqpujFBghztsTpqsL8+XJKYrpj5kQ8kuHaX3c?=
 =?iso-8859-1?Q?wt2KXsY3yzLbk6qV7qZTM8mAZ/tXX8zFFVUQQEklIQq1gUK8dWOBt/erAw?=
 =?iso-8859-1?Q?4oERoQ/hHJoBJNkZDJ1IZVoSSYo3m1aKU26EISGOsOgCylv5xetQhcMNPn?=
 =?iso-8859-1?Q?ZJ5+SNZJkFiWtmw2VfOwrvWNJHChCJQeRBfTrRmhVhvBJfrHQ8VmAseyPT?=
 =?iso-8859-1?Q?2qpBVVMILZ/ksk0mQG6AgyLQFD8Mk55jOx4ipYNELEDkDkiCuQOpHgRPNt?=
 =?iso-8859-1?Q?TtLQV5fcCvNqADSsvmPxRftiZsnINQAcZpWeqV1ih3aFPKpOLzfgIJLgIi?=
 =?iso-8859-1?Q?11+OUTbXA1FTq9BdPcN4BgI/JwFzCAAmXkD3Ry/EI/bEuDNIVfJNqS9NNC?=
 =?iso-8859-1?Q?zWYFPOncKOELOMidB0AYzpZAO3ixvdpOHO8PLEILrsBZ3C4Q6c2ThltqzI?=
 =?iso-8859-1?Q?F4UVU/IDaG80w/sV2mD/s1EZAJ5VZmeRrpFFfnQs1k+cIwGRvwHmfY+PCQ?=
 =?iso-8859-1?Q?ch3iQh3qXJXkYH94tHtFrbCGi9y1ijCVSCCexmwTLzgSemK3tTx72ONDjq?=
 =?iso-8859-1?Q?PsMYBNKRgGNqzLz/b+iNGcBEhAdiidhePBZmNBdgOfP7UasP16KHVZze+b?=
 =?iso-8859-1?Q?sM+V4dlbvr1BmljuR8P1PQ3X9qQaBuxcv0sMUlRYNQXpPmAc5OMFXdbFWF?=
 =?iso-8859-1?Q?9lRSfoXdPqgjO5WXv74I9naM8F1aQaWS6opINXxCLJoN+W69oBeb10hHnf?=
 =?iso-8859-1?Q?SZ8OKNPswOtg9AiXwi9Cw76GivDDiRM35GRp/bdXbngLjc6GbTsys0NkrU?=
 =?iso-8859-1?Q?apTrmlqm3umxQPxG7C60r07H2DSOoBJU52uXVp2OJX0xDP/Uba42PYLfAP?=
 =?iso-8859-1?Q?C4OQsXVzV7jrUsLllq/qxaR/s2cqdJ6Z+1jU7MjPQwu38XOpSgg0lNw1fS?=
 =?iso-8859-1?Q?BCcgjfTMBQj0/RT5doxqhjbOZFRp0ZBe0LhTXLH4d3Vlgrgog/k/N0hIix?=
 =?iso-8859-1?Q?/SotX68bEEROCW4SIYNM9ukK0es5sOh5IDFho35A6RHR2XI24De8xH0ZhL?=
 =?iso-8859-1?Q?O7wYBQqKGzLH5L7cNx5cN8xE8JdgsDwJtGBoVvNZDslqzEI8JYJg//7Rpl?=
 =?iso-8859-1?Q?pCzmAMgIcJdjOHzt/WHl8cxpZinebG/l3nzNHwMnzNOkoWs8BaAtgTpA8p?=
 =?iso-8859-1?Q?j7CugBHtStnRMJMNk/7eCuNcE9kTdDzQ5y7tp0KEAhESnmEm4JUSAVJJZR?=
 =?iso-8859-1?Q?b/ye8SO62UwOvaiIVWoq24gX2Se9ZepXgSANvnB2dgfMx/iMWveInCBDDk?=
 =?iso-8859-1?Q?8+3AawJwQlLLLtN73ILs1FDf3IusduH0rsELAEjlNdYCb0j7PKKjuXoeA+?=
 =?iso-8859-1?Q?BNpiiuXDFDsp6dQ8QTMhS/FUwR6fgbk8fFAemriQUdravyhJvPBRckI28+?=
 =?iso-8859-1?Q?nTJBcv18Squ2lm18Bk7aqpBz/CSp2k72uCi8bvEdmuDi/MP7xleFoIarM8?=
 =?iso-8859-1?Q?/UdpF4gyEbjMx8u2vgT8W40AaeKJID7SgVe+RPtMdpjdtqPu2XIvBkALoJ?=
 =?iso-8859-1?Q?HihwX8P0EL+X5wGBKEG81U1Rzd/pNJzi1C5ilIAsuPexRnLhd2y2Q8Kmke?=
 =?iso-8859-1?Q?MwYNSgRAu+OJpOKk0IBPFmhHgYPb96rOcjcvy/NbzvICTlhCdYsFQaplCr?=
 =?iso-8859-1?Q?xxEg4pUZw/A0n/Vu9bFiwQhg7OLQSjU9VKhX4z6RzNEOb1ZnZJ61beCynk?=
 =?iso-8859-1?Q?s/W4lKQA5+S+jgOkQE1eUd6mWyX+RPoTpT+9VI/4nYwQbxCvTNMqjivYgX?=
 =?iso-8859-1?Q?VRYVdwqZKg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb792706-d50d-4d37-17e9-08df6638bbdf
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:56.5682 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vutv6GZyD6Z+I7vT4Xcd9elA/AnpVn645i/iLrLDZLR+s6nLy0JpirmA6rxAJEb+y6M8CbbgBIdIBzpgLdp4Jz1J150Gt+uhwO4e9fY9mF0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR06MB8939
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

The TSP uses the INTC and INTCIO of the PSP. Nothing uses the TSP INTC and=
=0A=
TSP INTCIO models, so remove them.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |   2 -=0A=
 hw/intc/aspeed_intc.c         | 133 ----------------------------------=0A=
 2 files changed, 135 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index ab495d4117..0414e17a5e 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -16,8 +16,6 @@=0A=
 #define TYPE_ASPEED_2700_INTCIO TYPE_ASPEED_INTC "io-ast2700"=0A=
 #define TYPE_ASPEED_2700_INTCIOEXP1 TYPE_ASPEED_INTC "-ast2700-ioexp1"=0A=
 #define TYPE_ASPEED_2700_INTCIOEXP2 TYPE_ASPEED_INTC "-ast2700-ioexp2"=0A=
-#define TYPE_ASPEED_2700TSP_INTC TYPE_ASPEED_INTC "-ast2700tsp"=0A=
-#define TYPE_ASPEED_2700TSP_INTCIO TYPE_ASPEED_INTC "io-ast2700tsp"=0A=
 =0A=
 OBJECT_DECLARE_TYPE(AspeedINTCState, AspeedINTCClass, ASPEED_INTC)=0A=
 =0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index 62a51653e1..31c658786c 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -708,28 +708,6 @@ static void aspeed_intc_write(void *opaque, hwaddr off=
set, uint64_t data,=0A=
     }=0A=
 }=0A=
 =0A=
-static void aspeed_tsp_intc_write(void *opaque, hwaddr offset, uint64_t da=
ta,=0A=
-                                        unsigned size)=0A=
-{=0A=
-    AspeedINTCState *s =3D ASPEED_INTC(opaque);=0A=
-    const char *name =3D object_get_typename(OBJECT(s));=0A=
-    uint32_t reg =3D offset >> 2;=0A=
-=0A=
-    trace_aspeed_intc_write(name, offset, size, data);=0A=
-=0A=
-    switch (reg) {=0A=
-    case R_TSPINT160_169_EN:=0A=
-        aspeed_intc_enable_handler(s, offset, data);=0A=
-        break;=0A=
-    case R_TSPINT160_169_STATUS:=0A=
-        aspeed_intc_status_handler_multi_outpins(s, offset, data);=0A=
-        break;=0A=
-    default:=0A=
-        s->regs[reg] =3D data;=0A=
-        break;=0A=
-    }=0A=
-}=0A=
-=0A=
 static uint64_t aspeed_intcio_read(void *opaque, hwaddr offset,=0A=
                                    unsigned int size)=0A=
 {=0A=
@@ -839,38 +817,6 @@ static void aspeed_intcio_write(void *opaque, hwaddr o=
ffset, uint64_t data,=0A=
     }=0A=
 }=0A=
 =0A=
-static void aspeed_tsp_intcio_write(void *opaque, hwaddr offset, uint64_t =
data,=0A=
-                                unsigned size)=0A=
-{=0A=
-    AspeedINTCState *s =3D ASPEED_INTC(opaque);=0A=
-    const char *name =3D object_get_typename(OBJECT(s));=0A=
-    uint32_t reg =3D offset >> 2;=0A=
-=0A=
-    trace_aspeed_intc_write(name, offset, size, data);=0A=
-=0A=
-    switch (reg) {=0A=
-    case R_TSPINT160_EN:=0A=
-    case R_TSPINT161_EN:=0A=
-    case R_TSPINT162_EN:=0A=
-    case R_TSPINT163_EN:=0A=
-    case R_TSPINT164_EN:=0A=
-    case R_TSPINT165_EN:=0A=
-        aspeed_intc_enable_handler(s, offset, data);=0A=
-        break;=0A=
-    case R_TSPINT160_STATUS:=0A=
-    case R_TSPINT161_STATUS:=0A=
-    case R_TSPINT162_STATUS:=0A=
-    case R_TSPINT163_STATUS:=0A=
-    case R_TSPINT164_STATUS:=0A=
-    case R_TSPINT165_STATUS:=0A=
-        aspeed_intc_status_handler(s, offset, data);=0A=
-        break;=0A=
-    default:=0A=
-        s->regs[reg] =3D data;=0A=
-        break;=0A=
-    }=0A=
-}=0A=
-=0A=
 static const MemoryRegionOps aspeed_intc_ops =3D {=0A=
     .read =3D aspeed_intc_read,=0A=
     .write =3D aspeed_intc_write,=0A=
@@ -893,28 +839,6 @@ static const MemoryRegionOps aspeed_intcio_ops =3D {=
=0A=
     }=0A=
 };=0A=
 =0A=
-static const MemoryRegionOps aspeed_tsp_intc_ops =3D {=0A=
-    .read =3D aspeed_intc_read,=0A=
-    .write =3D aspeed_tsp_intc_write,=0A=
-    .endianness =3D DEVICE_LITTLE_ENDIAN,=0A=
-    .impl.min_access_size =3D 4,=0A=
-    .valid =3D {=0A=
-        .min_access_size =3D 4,=0A=
-        .max_access_size =3D 4,=0A=
-    }=0A=
-};=0A=
-=0A=
-static const MemoryRegionOps aspeed_tsp_intcio_ops =3D {=0A=
-    .read =3D aspeed_intcio_read,=0A=
-    .write =3D aspeed_tsp_intcio_write,=0A=
-    .endianness =3D DEVICE_LITTLE_ENDIAN,=0A=
-    .impl.min_access_size =3D 4,=0A=
-    .valid =3D {=0A=
-        .min_access_size =3D 4,=0A=
-        .max_access_size =3D 4,=0A=
-    }=0A=
-};=0A=
-=0A=
 static void aspeed_intc_reset_hold(Object *obj, ResetType type)=0A=
 {=0A=
     AspeedINTCState *s =3D ASPEED_INTC(obj);=0A=
@@ -1107,53 +1031,6 @@ static void aspeed_2700_intcio_class_init(ObjectClas=
s *klass, const void *data)=0A=
     aic->has_group_route_regs =3D true;=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700tsp_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS=
] =3D {=0A=
-    {0, 0, 10, R_TSPINT160_169_EN, R_TSPINT160_169_STATUS,=0A=
-     ASPEED_INTC_ROUTE_TSP},=0A=
-};=0A=
-=0A=
-static void aspeed_2700tsp_intc_class_init(ObjectClass *klass, const void =
*data)=0A=
-{=0A=
-    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_CLASS(klass);=0A=
-=0A=
-    dc->desc =3D "ASPEED 2700 TSP INTC Controller";=0A=
-    aic->num_lines =3D 32;=0A=
-    aic->num_inpin_groups =3D 1;=0A=
-    aic->num_outpin_groups =3D 10;=0A=
-    aic->nr_regs =3D 0x3B08 >> 2;=0A=
-    aic->reg_ops =3D &aspeed_tsp_intc_ops;=0A=
-    aic->inpin_group_names =3D aspeed_intc_inpin_group_names;=0A=
-    aic->irq_table =3D aspeed_2700tsp_intc_irqs;=0A=
-    aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700tsp_intc_irqs);=0A=
-}=0A=
-=0A=
-static AspeedINTCIRQ=0A=
-aspeed_2700tsp_intcio_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
-    {0, 0, 1, R_TSPINT160_EN, R_TSPINT160_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
-    {1, 1, 1, R_TSPINT161_EN, R_TSPINT161_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
-    {2, 2, 1, R_TSPINT162_EN, R_TSPINT162_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
-    {3, 3, 1, R_TSPINT163_EN, R_TSPINT163_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
-    {4, 4, 1, R_TSPINT164_EN, R_TSPINT164_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
-    {5, 5, 1, R_TSPINT165_EN, R_TSPINT165_STATUS, ASPEED_INTC_ROUTE_TSP},=
=0A=
-};=0A=
-=0A=
-static void aspeed_2700tsp_intcio_class_init(ObjectClass *klass,=0A=
-                                             const void *data)=0A=
-{=0A=
-    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_CLASS(klass);=0A=
-=0A=
-    dc->desc =3D "ASPEED 2700 TSP INTC IO Controller";=0A=
-    aic->num_lines =3D 32;=0A=
-    aic->num_inpin_groups =3D 6;=0A=
-    aic->num_outpin_groups =3D 6;=0A=
-    aic->nr_regs =3D 0x258 >> 2;=0A=
-    aic->reg_ops =3D &aspeed_tsp_intcio_ops;=0A=
-    aic->irq_table =3D aspeed_2700tsp_intcio_irqs;=0A=
-    aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700tsp_intcio_irqs);=0A=
-}=0A=
-=0A=
 static const TypeInfo aspeed_intc_types[] =3D {=0A=
     {=0A=
         .name =3D TYPE_ASPEED_INTC,=0A=
@@ -1173,16 +1050,6 @@ static const TypeInfo aspeed_intc_types[] =3D {=0A=
         .parent =3D TYPE_ASPEED_INTC,=0A=
         .class_init =3D aspeed_2700_intcio_class_init,=0A=
     },=0A=
-    {=0A=
-        .name =3D TYPE_ASPEED_2700TSP_INTC,=0A=
-        .parent =3D TYPE_ASPEED_INTC,=0A=
-        .class_init =3D aspeed_2700tsp_intc_class_init,=0A=
-    },=0A=
-    {=0A=
-        .name =3D TYPE_ASPEED_2700TSP_INTCIO,=0A=
-        .parent =3D TYPE_ASPEED_INTC,=0A=
-        .class_init =3D aspeed_2700tsp_intcio_class_init,=0A=
-    },=0A=
     {=0A=
         .name =3D TYPE_ASPEED_2700_INTCIOEXP1,=0A=
         .parent =3D TYPE_ASPEED_INTC,=0A=
-- =0A=
2.43.0=0A=

