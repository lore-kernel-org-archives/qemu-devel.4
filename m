Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CF8606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=S96A5W45
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcN-0000Dr-JW; Wed, 30 Dec 2026 00:52:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZi-000530-6T; Wed, 30 Dec 2026 00:50:14 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZg-00084w-Kr; Wed, 30 Dec 2026 00:50:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nFvSg2EnSfwogRORhQJF59bB+XvosKBd6nmlgHIlTfZOGaZKo65WtJ5UABlH/Sj+mj7rfs0NIiaPFyD01XMAybfGgmV5qBPvulicZ1qkAdsKOmfSAZ89RPh5hidbGyQk4NxK3CVpLVhgMaFQ1X2TK/EM8nnR2ybsSPg+7dezyc9EgYgBhqKooI54Ke7wlUSGqcCNSpXsEl2ucXTXJUINKacfYuAFNCVP5F8mGruDizw+Q9i5bWjFQdbMKnxp1t7IZ+Qq7WsptGnyvtDEKM+zPmCJWfesxuqzq+TWaTFpZ4HAUlyInjUtsCy2jLqSvix7CEqAB/WXOKmfJZlnJ6LkhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1+5Kq+ZBPD2/JfhKr3R/SDdG5AZt5g3Lkqv0snrA+ug=;
 b=NvcNAtxY6lLyBLNtuMahJeeIS+DOcPFHpGSJ3xIJh8cAvPdEMRKwvVELi1/PoHC5iWV1Q92SdAXrX5BbpnnXKp561IwboKosUyLlLkv+HW/W4veGRBnbgjjobnATZZ4m839iNTDHDkD3Dg1+1k6Dhb+zFrfvjrFASzJy4iFdHyesV9nU9JhAGd1nyR3MB9gTGvgz5ymR9poAn+J71/+HaXT9xyvCjywdipJyo54hBvp4jpfjCOK6vpKHQXhlMydPkNxXXbs5rAFx5CZiJi1omuVUrDPfn4iffKdXGtXY5I1xVSuYUTi+BV/IC6stfTRr+kyGdI38IsMuZbHcJ5IJ4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1+5Kq+ZBPD2/JfhKr3R/SDdG5AZt5g3Lkqv0snrA+ug=;
 b=S96A5W45oVobeOWmSmZXzJ11BsjihAGSiKJorReDUBF70PDOhfDpEHMhT+iCFGuTGcu9w2FhP156emRtJxBwIpuWZO6c2zt7EjE4mMPYIa+RMzwa337AnWFTVlPclrsx9QFHWapvEPjTEsz6ZvCnbfLTGxgf8IpArVGGVISje06c2rgbymwSojHF/pLNwmTWZseIbfLpAmppEQquCFw6gdTmZNhEpemxSpxnMWf4T5ko+2T5N0s6jcXmyvNzjL5tSl71mASFClfBikZktYAgOJp16TiFxHICSVcfIWeaBNb15+BESatgBGe9+p2jAZ+aU+yUvA2GV+syL7d2a5HRBQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TY8PR06MB387413.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:06 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:06 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 21/27] hw/arm/aspeed_coprocessor: Remove the single UART
 properties
Thread-Topic: [PATCH v1 21/27] hw/arm/aspeed_coprocessor: Remove the single
 UART properties
Thread-Index: AQHdmCGftSdQ0AWwpEOGYC2PsVgsgg==
Date: Wed, 30 Dec 2026 05:50:06 +0000
Message-ID: <20261230054939.2760302-22-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TY8PR06MB387413:EE_
x-ms-publictraffictype: Email
client-request-id: 29ad29de-7484-4eb8-80a8-57b0bcad1dcf
request-id: 834c8c31-e030-4547-3368-08df6638c1e4
x-ms-office365-filtering-correlation-id: 834c8c31-e030-4547-3368-08df6638c1e4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|5023799004|56012099006|38070700021|22082099003|18002099003|261102123227099003|261009223027099003|261021121427099003|261009221227099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: 6TXBgnR9cZ2jHF0hjMbxC6uiH3PUY9Ah+nRI6/sh0MKIp07DM+aRqlkGduxu/GWfP8SwKj3+skY89uLbciEugarMIG0I1COtRbzPYqoRSPpNq5sU4ZMg2vmDqtMW4Ebx6upfWS2sV9SRuQMYqmUwVySGuqjoIJhf4C3nWJcKfurmPNJwE8lsAOvUd6nmhfKBLWu7jagYW+3f8F6uwqcLLbSazm9VBGoM3PODlJshPJSsHPnJo71dgC0XYoryL5C0X7JTC5+OgDCn2WvojBENkA1q9/sk8NA1lgmsemzR0aucfwACAg6qXpn36vdIfnytju9ta5XLaU7151FiIJ02lHhf+XA3NpPIOQiITZ+ieHIUUPjEXEmfgg0hcjqad5JgzBlMyMXfK60c9O5ai76zzoYw2mtJRgHyvuX6nFE/yeC0dGFTJBdZaeLC5p5JawWlAP5Yuj+HYnHtsAsZS11P+6yniU4rA81obh9f4myOo+y8v10nez8EiU5txWPvqDbHqQ9PugVvVy11EFUSFNfXibJrSFC2cRauuSqzB1ZHhH4riUeTjmhTLTusc+SwHPStKTyUOYP2D3gVveBKt2lqFUuokwqbQgjcCBAGliJF2yVi6sRWvpDhR7dRx7MTcb4YF2L8yTp7loFyzq96zjfl4q+pLkcmdJ/VQpjp5agldn1D5nCzreMBzHhjYDPbuirzic89L/y0ZH0n1XAyS4o/YSDxLB89wijekKCPME8AZWU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(5023799004)(56012099006)(38070700021)(22082099003)(18002099003)(261102123227099003)(261009223027099003)(261021121427099003)(261009221227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?9lbGyU3anEC2lzVYaLrnASdZ6pIZMlHZPhF3SDYU47YRQkJti1VHUjxPnp?=
 =?iso-8859-1?Q?wWtyxkv/6G3zyBaeRMiiEoe/y5ynlbvvHlpon3FTAGfVbwumf9GMUxPrEN?=
 =?iso-8859-1?Q?cbrXApaJQaBumm0axL8Z3idhl1XR+OJ/d4ms2DapjIbGHh+b4c88L5niy0?=
 =?iso-8859-1?Q?KIzBZryNp41B5D4deI68befIGc29nV6RKQHFWa+DadUs4GvXthdk5ALfQc?=
 =?iso-8859-1?Q?HSdjMYL0SGzD6qE+0MnAxJi904BWWB37KqF0SV5lDFmQSVTnKTfJVwcya4?=
 =?iso-8859-1?Q?zP00ty0sxoBMhcrS8AB9hhbHy9W9OmYvy+KQiO0A5VMg/9wKMN2RMymD2U?=
 =?iso-8859-1?Q?y3dFdZ8gBKJ7lTAI77m35Pv+nsfVd6QzCSyqLCFmxHql2TwJNhmRbKuImq?=
 =?iso-8859-1?Q?t1d14erSszB67Q+POxxr9mpfhj3XQqArZvYZEZAqvQ+lHG/mQDFGS0qwrr?=
 =?iso-8859-1?Q?K5NZt9moCEoqNLwixp1fi7ZMxxBffTjHb5YqG7DaKdIvY/b1NiQnMvtGlq?=
 =?iso-8859-1?Q?MDkNPgG2bsKeyOil2zJMnyDuB54eexcyLK8l11fsaMRBhEG1SFCEDY1ncN?=
 =?iso-8859-1?Q?kfFtOpCwLz920UfV3qZV7+KTuIW+gUbEz4+KKhDtqlEKIBQFC00BCZlJJI?=
 =?iso-8859-1?Q?Ghm/kcPTjd/LSYQsmCG/UjUAMbREsFQo6uZ9nrNnYt+bKi4/RWUqu3xN4L?=
 =?iso-8859-1?Q?6ca+P0RDmsj7JTR+HOeloJq+FnsvxYBcw9iHS5vpimGx/UQYbULx8l21z4?=
 =?iso-8859-1?Q?eF3gNbYgotbTfQmGafewOIzWESVH4RW0GwQK0QFuNvRCmrLSbf7vbMG5b9?=
 =?iso-8859-1?Q?Z5K83T5qKNWIbiUxtqQUV7EDgoOgkGN1FVMw2Z8wfz575N9kE+m5HGr7W0?=
 =?iso-8859-1?Q?mCHM6wgm5kin01Uf1dnsaD8wOIRApgxEPG5HmLku9xGV3+qqUufVCj3Y6I?=
 =?iso-8859-1?Q?dz2k7XVTfVXJDgP2TOaEQ6yd9daum7i9qMzmK/84PfFyR7tvX9chQPr7Zr?=
 =?iso-8859-1?Q?qktDaQXRh7b4uK4jmzupHUoQjuBU3GOeUnYPI6M7taB7khtidLX30hIVOc?=
 =?iso-8859-1?Q?7GZeLi3TwWxwYYMkrDxLh0zktHIZtqbz5NdGZiiGnbCh73ZfHPWH+b51iX?=
 =?iso-8859-1?Q?kN2Sj6r1T0eFsz5E1yVDfzSjQBmzJN+LMeqUWzgdeun7eqTijUBkKVGj2U?=
 =?iso-8859-1?Q?CeDGYJxbgShJ+kFvo+AIC7YDMNwddJSWVHh1/Wu4qHlqqEIt09VfnwwL9L?=
 =?iso-8859-1?Q?Q4OFpfnPsZ+cBh+IO2MT2s9rcem+TMoUgezRJLuznMyStON/mjK1pAMD7w?=
 =?iso-8859-1?Q?by4BBNo5JzfQeqUZ4Vz3mAta1H3vAc26QTn4IGREQVAhiJO94dQaUhRk2W?=
 =?iso-8859-1?Q?6JdcTY1fHgwqX7NdZBQtA37wK3Py3BCd1DWqH7ZAp8Bvvtac/6OFitDBjM?=
 =?iso-8859-1?Q?iMSfcV6yCM+Z/VTJMett0ZiGe2qC9r2ScJmCdsQEAmadA1KuT1DlyTfWk5?=
 =?iso-8859-1?Q?Mx9z+xBvUWT6TwyZHVNC+wHzgALBuo2Dxn8yxUFqRdKHcVvlZOOBySos5x?=
 =?iso-8859-1?Q?aOpsCV0zfmqY+BlXBZAsITCz0DUT404B26LJs/fGlx8KvHXnhhcBwKRuqA?=
 =?iso-8859-1?Q?mMCBoMCTJHXR/VE/rNQG8fO/r9Xe/ImF405Cq3qwZw2UvKlADTFHBW6SmW?=
 =?iso-8859-1?Q?ZieOY6lTXjGGg/WSrYV0quG2TcPH+GShN7RwFaCDcjLqFqyVb7y+eTFbjE?=
 =?iso-8859-1?Q?xQpY0J/igx3m6mhPCkPiOof2pu8xpEje1zhPVVkX+RDbqG5lpPXVn6GFzg?=
 =?iso-8859-1?Q?U8kABNQsFA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 834c8c31-e030-4547-3368-08df6638c1e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:06.6278 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7KyJax6IzJaVm8Bw5ZixgY6dqoSRgkUq0/lZIHdhxoM3uI56c/wYuN+7zw3gHLd8DvwtgMps/g5APO6wTrb0Z6tzOV1JmplfGiNDoBIdEaE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY8PR06MB387413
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The board uses "uart" and "uart-dev" to give one UART to the SSP or the TSP=
.=0A=
They have all the UARTs of the PSP, so nothing uses these properties. Remov=
e=0A=
them.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/arm/aspeed_coprocessor.h | 4 ----=0A=
 hw/arm/aspeed_coprocessor_common.c  | 3 ---=0A=
 2 files changed, 7 deletions(-)=0A=
=0A=
diff --git a/include/hw/arm/aspeed_coprocessor.h b/include/hw/arm/aspeed_co=
processor.h=0A=
index 26e42b0de2..a01e9b699d 100644=0A=
--- a/include/hw/arm/aspeed_coprocessor.h=0A=
+++ b/include/hw/arm/aspeed_coprocessor.h=0A=
@@ -19,11 +19,7 @@ struct AspeedCoprocessorState {=0A=
     MemoryRegion sdram;=0A=
     MemoryRegion *sram;=0A=
     MemoryRegion sram_alias;=0A=
-    MemoryRegion uart_alias;=0A=
     Clock *sysclk;=0A=
-=0A=
-    SerialMM *uart;=0A=
-    int uart_dev;=0A=
 };=0A=
 =0A=
 #define TYPE_ASPEED_COPROCESSOR "aspeed-coprocessor"=0A=
diff --git a/hw/arm/aspeed_coprocessor_common.c b/hw/arm/aspeed_coprocessor=
_common.c=0A=
index 43026d2a55..be77501b10 100644=0A=
--- a/hw/arm/aspeed_coprocessor_common.c=0A=
+++ b/hw/arm/aspeed_coprocessor_common.c=0A=
@@ -27,9 +27,6 @@ static const Property aspeed_coprocessor_properties[] =3D=
 {=0A=
                      TYPE_MEMORY_REGION, MemoryRegion *),=0A=
     DEFINE_PROP_LINK("sram", AspeedCoprocessorState, sram, TYPE_MEMORY_REG=
ION,=0A=
                      MemoryRegion *),=0A=
-    DEFINE_PROP_LINK("uart", AspeedCoprocessorState, uart, TYPE_SERIAL_MM,=
=0A=
-                     SerialMM *),=0A=
-    DEFINE_PROP_INT32("uart-dev", AspeedCoprocessorState, uart_dev, 0),=0A=
 };=0A=
 =0A=
 static void aspeed_coprocessor_class_init(ObjectClass *oc, const void *dat=
a)=0A=
-- =0A=
2.43.0=0A=

