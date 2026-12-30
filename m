Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFB2606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=RzENlhU4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximco-0000gy-DO; Wed, 30 Dec 2026 00:53:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZl-00053u-UR; Wed, 30 Dec 2026 00:50:24 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZh-0008Kx-Od; Wed, 30 Dec 2026 00:50:15 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GfdwZI7UB7yt6H3QeyhRQ3Q3K6RzJqs0LMQ3igE9ljLlfKtyFrBm9qCcAm2aGj4wXATHkJ+omsevppjiM0vS/3rAHIWduIbb6qY/r8w5+kUV1XSXMVHD1VugK8iCtjH3R7iy6wHQymYYN8jnE7BI6/mNWleJLfGmhMtRsbcutLFPqNSSvSSH8/oFrXIdx+Tv05Vz0RYAfXWz+RrR0lUKCEK3jwwkpgytA3atGcdxEstv6hCTHqDMEb0Ig8kURMkOvfHG9Tn75AuXq/gfSd6H6vFM8uUsWGEb9ASozWLDhFG1eSPHYF/DU3yijVSQfwHRSXQqpb+suDX0Es63hHQMTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ufy/W72XSz+p2EkTylagPfVK3UgMWH3w5PrvJkU8aGM=;
 b=SLoz5pdQVaC6e9HJY6hdYEd8DqZunkoNiis76id4vT4zje1UkH72YR9JUvfe4VlFOt16THC5oZYaZ5Ik6SIhQgBw1boDaLlhjZLmLOB6ZuMKkBRdryUrmJWHVnrQaXhuqCmTeNSG+iVSKBy8BRkods3MODbaBGZQOHEkFeJY7CDdpKglUWpq/mLUD5SYMRKcwidiUboUrnh5uzWrla+tCLE8V4aBQ6uiNCzEKW6E69sUKUOAaaxetzQ/b0e7szWPywCt+X4fNtW5zYHfi/1tOVtPAhAncN6UgFspl20wA6JJlSct/iCL4opjNees9ULAwNDxNUSW5ppr6AatGsF0bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ufy/W72XSz+p2EkTylagPfVK3UgMWH3w5PrvJkU8aGM=;
 b=RzENlhU4A2QzXzEM/VUe4mkPxrFebJ3UStJzi0nTa+Eu3nCtsxzWQDmLlaBX4c+I7dgnW3qy95s0qjBli9wEieGIm1dgqXlIugHhzmINGExAIHWlD/Qpfo5UrbhIc05md7wJPMy/sWeJEIsXmmJaJI6XjkobKVk6it1qrDPYwJwBw8AgXoMZ0T6DOnGqWe5F0TefbcCqJWiu0LOY6CtqyqKWfuMbEEPNU/N3MSHd24VHyGAMMviIyng9JKJBNe7mGn5SKjPG2Mx1d7wOqhp5Ei0ZQgbU6PAqBskdUGhJdOJoF1hE+nAGmEh/Go8agNqBmt8X9XuI5z57+1eIi4aJUg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUZPR06MB8943.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:08 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:08 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 22/27] hw/arm/aspeed_ast27x0: Add the interrupt numbers of
 SPI0 to SPI2
Thread-Topic: [PATCH v1 22/27] hw/arm/aspeed_ast27x0: Add the interrupt
 numbers of SPI0 to SPI2
Thread-Index: AQHdmCGgvLBaTUInSkqrxuluoIs4lQ==
Date: Wed, 30 Dec 2026 05:50:07 +0000
Message-ID: <20261230054939.2760302-23-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUZPR06MB8943:EE_
x-ms-publictraffictype: Email
client-request-id: 46b8912b-5d81-4bf7-b5a8-697ae03cd9fe
request-id: 12e8a33c-5dbc-427c-047f-08df6638c2aa
x-ms-office365-filtering-correlation-id: 12e8a33c-5dbc-427c-047f-08df6638c2aa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|261223233116899003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|56012099006;
x-microsoft-antispam-message-info: RoXgoUdItCqVM0lHYsg8jChA6eXMk4XUK/MOLd381k7TXkGSPpI9R5PGTZCBMijJEu0wG2Lv1EWf2PZX82YHYwenLUm4pkWyhZ6NJCrVQfclICDKTwJ6CS7wON4DUmdjHH9Ln/Byzd5j+l2NpjmNEeI5CbUclYudM8zr+K3+Vj0RdDlLsNaaNXTik7I2tos2cozba4e1hv8OzBomVtkKBIRZo/Xb68ijTlYnVcoRcFnfk2sAJx7TFc+eIjGDkgrWtCQnCH0V/dE5Xq4db8+4JKvnq8kjaFl2FXIHWbOhS5nc/SDx7dIoXgztBsSmSUhAaic8KA5+F+YdCzipWwnCObDEG4/JOgxZyLqKxAqfQPEsWyIIghxnnKaEiDGea93dF6IWjRBnVPs/N3qlwyjvClmEQwojJnInE8UaV1Q/eqW+bQ+IwgsLvC78CrhNu4Fw246A9do2KGRWP8gRax+wTokvm0x7wsY1BEfsj1tfY+3SmYowt3tQCYRWbnd3KXM5dry1ykuL4bbT+jm1mQXEFkIhlug5uNIXv/wDHExaraNKo+Jvso3ZvoZIcmUs5J6Sen8SyDUpX2PAs+zy0/mPA4QZVWxbKUwKxwxzCsttjN0ppV/fNsiIgLl+y7vbFkn6/4W43jLdy/ExGEPtF3U6R4V/nhAmjRsThS/Q3INgibaxIwFEt4hRgFg777GCHU9cAmCpqJnuqd9muXjJPX2px82AZaN9qO7bPZNP0P1xufg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?MBXQiGjROWp6rkL42mJHhJCoRESleQiYEO3XqXk5Q3GDxqy66iWOCY/86K?=
 =?iso-8859-1?Q?gXn4oR3+bTvM56NDiO46tjETutx2fsojs8DgrYGuMnNZEeKMpgaRm5fcMc?=
 =?iso-8859-1?Q?pGxU047JSdFHyaYMudbbfqVESE6VI6NPk00V29Pys0EUE2FnFCO8rvDyMU?=
 =?iso-8859-1?Q?q6VFsPn3RY5Tql+4EP9s3il4JfRFn9Dbd5WfUxGa3tSssTnun2lF3R9Pox?=
 =?iso-8859-1?Q?Zni/pn5OtCCkKJk1kuDvt/q4+/sctJkane39eKfcSTM0NRRs0OEzeW40SW?=
 =?iso-8859-1?Q?JE0qGbon8xIXYCH9z2DtdWEPazTrEE/85gxuYxdI/TML00U5Hya6Vh1YM7?=
 =?iso-8859-1?Q?uMUd/GYKlQIRZQnV9Cey5kTvrNvY7oY+xgOsS7Nw8A3chj+8ePs9dA3hAr?=
 =?iso-8859-1?Q?uASxrxZZgajiar/6fyZtmRFxuZX2r4/2LW1XpLmKdnLlgwgaFgwunnaZfj?=
 =?iso-8859-1?Q?OjbXkPufBJhW75XdD6oop7rVrTvuwyi0ermCNRTpvNYChaJzh25lzQt/OY?=
 =?iso-8859-1?Q?HT35H+rxu5kyW3Sy0C5XIpfQ6UDQYB3DDG1vn6R2FY9ocoRSmlUpMc07Jk?=
 =?iso-8859-1?Q?0QezRhnAx6LqtsAHmUHnsFhM+bZHKCYc3RHERDBHgpHTEURjHwX89pRq90?=
 =?iso-8859-1?Q?9/KIm7A48rY4btWmptwA6axJWO0ic3BpHbf+Z/AlumruhTA7UWaKpujEyD?=
 =?iso-8859-1?Q?Dm2ny4YA0xo7/1XEdXymBjP70jLDR7AbFsVqPl3Y1PSw4rdas7wodgKKku?=
 =?iso-8859-1?Q?Ql+ClRXilB+vPr6OLTOLEnl0j6Aidfpkxj2RxpjmmC5YaP0hbdZJ1AE1Sh?=
 =?iso-8859-1?Q?0MVIcV8nn0jFXsdqjt7M/ziKOd/vn/UUyZXlFEJDwo8YMDmGk02f9GRPaK?=
 =?iso-8859-1?Q?Y2yrIinzavrJvt2EBCbLHnXgTo2bCWKCM6pdlgJTnw8Ii2EeEWB0lShFVk?=
 =?iso-8859-1?Q?Jt8PJ3oTdXNMkMLEf9xrtjO+m8YCKQGmgquHOZ7jbAbyVr9mOcquxF4ADn?=
 =?iso-8859-1?Q?sZfNVlkg14tgaKva76Tqf2KZJW57C6ihNZ4tA9wcYGdpK2o8S7Z5l9XSrc?=
 =?iso-8859-1?Q?0RZb0cHgBP/KJbXPRUfjH6c8TQKtfqwzeK0NabOdug1dmfMU3TT8Y6Jr8+?=
 =?iso-8859-1?Q?XlOzsNWFWyrpZfg44ZrrWkjIi3p9Nm04nGBoAkkQekWrZTpoWxymsSjLOH?=
 =?iso-8859-1?Q?lc6GF8jWlWUdOIGOl4dFKxEgmwcSH89qEYtUbiRAYEtVTGFpwboU63prPI?=
 =?iso-8859-1?Q?OsdNpwsrAcHSTD1IPO+opu1KCvNBdKcxNwtbenTiT889q2cQzhHWzdqwfD?=
 =?iso-8859-1?Q?bbAkUxAO1jFb5BK7kv1zeTqixeBpBpBUGUG92zUK75tCrT4XKa/x8z2Ymf?=
 =?iso-8859-1?Q?JOwSbkdkkJXXfauSET3HDebHxD+NuBs5JUTVrxvYrDA4QiXs4+766pDogB?=
 =?iso-8859-1?Q?R/OmZe5GKLs0s+wnUsceL06Nue7OTk/EnyvSxcurnyogzR3QD6jdOXluHm?=
 =?iso-8859-1?Q?i7JH/03WBP7M5Pdpb9CDtLEDck//8LEOWyTdMatRyzdROUMrJFrVnKCM/U?=
 =?iso-8859-1?Q?JSst8rAKjqqbA9YH8Gbv55DaY2KWRUK9HT9oE2Q7jY8rp5bhrvA/iQ5za7?=
 =?iso-8859-1?Q?Ppt1NB3zkZUktS1l8GUAVI+4+vub4sdEPXQsJBwuHUnkCn+9jFGR99fjx1?=
 =?iso-8859-1?Q?j+JX1uEv7rFiPFfXKw4ZTqzQbaIkSeoF6vu9I9MqVH17f8VsjGPxuHIAyB?=
 =?iso-8859-1?Q?F+xHXKHi+s/DqE2Vd3XAt/OEAEKvQn0AwCsGc9WymqfJrFXNvl1FcAml2T?=
 =?iso-8859-1?Q?c4xFhm1joQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12e8a33c-5dbc-427c-047f-08df6638c2aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:07.9375 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0LcE9trNxz5DHO6SrQ8tjllaw//xbMiRbVZNIfL/b9ET4aTnKqT810XIH/Pwic1Xb7ZAp2ARZ2iwf7v5d58o2H4t/vOeiu5y7nM/h0fwX7I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR06MB8943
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

SPI0, SPI1 and SPI2 are not in the interrupt tables of the AST2700. A=0A=
missing entry is 0, so all three SPI controllers use INT0. The firmware=0A=
waits for the DMA interrupt of the SPI controller, but it does not come.=0A=
=0A=
In the datasheet, they are INT250, INT251 and INT252. These are bit 26,=0A=
bit 27 and bit 28 of GICINT195, next to the FMC. Add them to the tables.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast27x0.c | 6 ++++++=0A=
 1 file changed, 6 insertions(+)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index 6aa48a84d6..82abe72e86 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -131,6 +131,9 @@ static const int aspeed_soc_ast2700a1_irqmap[] =3D {=0A=
     [ASPEED_DEV_SGPIOM0]   =3D 194,=0A=
     [ASPEED_DEV_SGPIOM1]   =3D 194,=0A=
     [ASPEED_DEV_FMC]       =3D 195,=0A=
+    [ASPEED_DEV_SPI0]      =3D 195,=0A=
+    [ASPEED_DEV_SPI1]      =3D 195,=0A=
+    [ASPEED_DEV_SPI2]      =3D 195,=0A=
     [ASPEED_DEV_WDT]       =3D 195,=0A=
     [ASPEED_DEV_PWM]       =3D 195,=0A=
     [ASPEED_DEV_I3C]       =3D 195,=0A=
@@ -183,6 +186,9 @@ static const int ast2700_gic195_intcmap[] =3D {=0A=
     [ASPEED_DEV_I3C]       =3D 0,=0A=
     [ASPEED_DEV_WDT]       =3D 16,=0A=
     [ASPEED_DEV_FMC]       =3D 25,=0A=
+    [ASPEED_DEV_SPI0]      =3D 26,=0A=
+    [ASPEED_DEV_SPI1]      =3D 27,=0A=
+    [ASPEED_DEV_SPI2]      =3D 28,=0A=
     [ASPEED_DEV_PWM]       =3D 29,=0A=
 };=0A=
 =0A=
-- =0A=
2.43.0=0A=

