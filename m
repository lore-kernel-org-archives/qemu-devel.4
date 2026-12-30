Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B70B606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Y0T2Z1Pc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcO-0000JM-Bk; Wed, 30 Dec 2026 00:53:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZx-00054q-8g; Wed, 30 Dec 2026 00:50:35 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZm-0000Pd-4z; Wed, 30 Dec 2026 00:50:19 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TD/TpuS62xz4zNW6mQNmNfPv6z58iPAs7EB08Zi291LQIvlaB/Mi6FdPjQElPUi6Tf9BdylMMSmq3BJzB/QtsY+bzMfcORpGeNbBe/Amk15JOi8/zIx1c1XfzrF+bp9FDkbVHi689Nblg8b/i5UikWnTKtagah44g0tYH+4X2SHz6NrRhVdLffPg0ZLm08A68xFxUpILOYX/phAqu7gVsmuy567QvkPWotedhhK7MC5+zs1ESG9+iOayHTAQ6EA7+qeZ+U2YEtEaVfbLQ9iYzc/xZpJfTtsx02sOuhzDQVvtX4E8D7J0NffUS88WqpfE/GjT8cpJiI+rpHrDZVfVcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D70jOp2f6o3eVyeeIyTE95yx4i04uZwRLYCBnBYFfBY=;
 b=GTeDzMxz6nC5ryn5D1hviWjxuTYNoJaOrdukxT98wENxJ7CgVfAeC7VHi2V8imc1M60ikbQANGHGiAvkNW+hhv9yKYTZxHH2O2Baye9o2lUqHHoTsyph9R/DNsGZBCIIC2dvn0jsmCm2e3/5d48F406ar4+28dBVdrD469LMQQn8PZ9/GRb0eL43r4FOKHGNiGXwykSSYNbIcbJz3oraaW58lqcyzdrl14mrzKuzkSqH9mQyRwFDoWNsoTE3SZEbpPPqrJUKnpIIhaoNUHss0/B4E63jz9OrdTG/m7Lf6GkUBGzJTI2b+hiYs605lFw36K1d6nrktv9JhmPy/Ay9pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D70jOp2f6o3eVyeeIyTE95yx4i04uZwRLYCBnBYFfBY=;
 b=Y0T2Z1PclmxzFc/Nd/TqO0cv1NSPVMXPIfYtEEb2eV7G5zU8OQ6D0hiCBZ6Ez8p7ZL7zWf6lzRH7ZqcmQ99XtMb5FV+1j0spcK6wYFjldIfE7GoUW1EULi0uaVBsvZmeSro9ZPVqNgXZjJFln5HJN3zZnlan4YYhKRJOStlipTLYOAwVDYynLUqlB7EddQWr5jYJG22RQ7/VyBc0zwSmk6ucaLN7YdZfnhRTmFU7C5vbo8INTE5it0GOSJ2Q0J+dbI+D4Cq+5Inze4RRICc2ary/vhOlXeEIggn2Gcqw8hruueEOSosBCKIpAg7rwKUwa0+8V1cu/KV4ZjnL1N3fFQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEYPR06MB6684.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:14 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:14 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 27/27] hw/arm/aspeed_ast1700: Sort the device IDs
 alphabetically
Thread-Topic: [PATCH v1 27/27] hw/arm/aspeed_ast1700: Sort the device IDs
 alphabetically
Thread-Index: AQHdmCGjDyhh4QmV3Uuz0AiEj1ID7w==
Date: Wed, 30 Dec 2026 05:50:13 +0000
Message-ID: <20261230054939.2760302-28-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEYPR06MB6684:EE_
x-ms-publictraffictype: Email
client-request-id: 50f6353f-1df5-4144-8261-757b46e872df
request-id: 15d31299-9e22-4a3b-f17d-08df6638c640
x-ms-office365-filtering-correlation-id: 15d31299-9e22-4a3b-f17d-08df6638c640
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|56012099006|38070700021|22082099003|18002099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: QjqNWIZgJ2Zl2xjr6cGybBomETczumTCJA6L5uI0dlCIpBWdCAz9q4jdTOiTVigK0FTVmreSpRPkeVIsGS4om0iw46iT5EZ8dPwe0bQMVV/GligWJpKIDt6AxL3IAvi6Cq11kZufNX/bDMiNZrR50RH9EgPIiQbl5EnVbqIwo33D4w2utfkNT2nEOGveqvTPqOUCTRg+O+OGtH+haLm6ZI6zycjgbhdL2p0BpS6MU3Kb6gy+EbtZALQm6Nw2RIU0qsxUav4JUgGHncQcRp4pCyoimGgjCBCI8c1jPLwZLy+BsaXWVc+N03wHYYDhWQbzW9xcm9BiznPNdTkqOOJjPJChWyPNk2kOKK6qDoF58uw79REUKTvP3RyS78OFJgXpQaeq9ygQXXoBmvVCrb4kE1eFrbtNmqY36LUQXWPmBvYrdl3BKRrD3aQguH8WcPpBaoFgVzqLDTdawDX8xG+c96pK/unyCt86ul6i9XcK1jQHbVjOR/8QiQwMGhgPSVhXxvbo0z3FuDz8WtNc/xnOG7gNrssnutMR1mZaykEb5nnirLsHhs7m+ZUJg5dkHT5qIcy92AbvgO170RqsnPAA5iZxY2pgU4g0JunAq29hkXMvdKsvJ2ur4Eic+vGCfNiZD65R7HanEk7MiZZeGi6yUUwM4+iJyEKV2iUWmFh0Y8vSQm+gweU1ltT27RHwRm+Fq344horqCgD0/3+4xv+PZb4p0QQz3QlxJRz+9Zqdes8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(56012099006)(38070700021)(22082099003)(18002099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?s7EBum+c84FJ9oZLshx6wA3MlycaTGtbQ6zwLPMcQUDANSKYwExgxugcNi?=
 =?iso-8859-1?Q?ZZTj9mBTz+IIUBsFt939GxBjwWxRW7FRTTvrUnEeyQQEdrt24UYAp3/tZx?=
 =?iso-8859-1?Q?m5VEbpNt92iCEqbagL9cWWo1q2XmlgEtl3T6ziXHIu/dLiKbvsxJT9Egod?=
 =?iso-8859-1?Q?vPjfC3rhFgrygO0a9G24sg+M2QBu/Sml/xf5j61ku1Ou+65yRQyO0WN07k?=
 =?iso-8859-1?Q?/d2kXpPWHxhZZFgJPFHG6f9ME471zw/t0DGgHZ2y+qSSvm2UKE6/L4voHI?=
 =?iso-8859-1?Q?Io7eSNPOuOZ0MDt62bfj3umjWS9I3NpYeyNCexr542NjkfHLOwWuRrMEZ2?=
 =?iso-8859-1?Q?/JIsGTpOu/XNfLnIIOfo5thTAI5uSSkWIBwMrQb2b2Fg554PV5Yn1hUCH2?=
 =?iso-8859-1?Q?iEzXUnCrIaSh/obcrLH/dRkC6nX9rD7gaLX9WDf/O3qBVKhloz2TY5YpuJ?=
 =?iso-8859-1?Q?zIqPyx1JOCrPCHbVsU/QDbqsJZBjbRavDem8lQL9NFgM7/Cw8bBgupKJJl?=
 =?iso-8859-1?Q?LyeTbjXLuuSrj2jU865Ld3OJ7k07TAq2uWsQmvuOAPP0fUTNSmRnzwQv1E?=
 =?iso-8859-1?Q?aISm42+5et6rY5Pr4qQlT6lfHfHuZrP8OvWdTN+OYpybeYvRVYt/XaeqO9?=
 =?iso-8859-1?Q?PCLqq1vtbiGv4MFlbAjaePLmYLd/OjDU5gzmHrFu3lHRYdc2MSQ9NcB8+o?=
 =?iso-8859-1?Q?VM75YJT8rBBO3O5kVfPXlmKi0niqS8TUzPGnCpkLbz2XCTvZsoqnTOsJms?=
 =?iso-8859-1?Q?Sr2HQDPtoKnxpCYINgv/fBMcoLuCjArOdlh2f/FkV2JGdULUD3v2jPNyFT?=
 =?iso-8859-1?Q?QHJ1HY1c6yDCYIqOn7CycDnbv+oxmjLtxYFwWf2uqWLm1QSE56/w68//HL?=
 =?iso-8859-1?Q?ccO3uZXFxhZcbsiq3+gAwgf5lAAzP0bV8lSE3vB8jUaJ+O+J8rdN6VUPdS?=
 =?iso-8859-1?Q?My1Om5b0EFTrmJhCGODI2kPLCU//nqzBKOhe9hjRkWtKz3BKfAxvEkEiYS?=
 =?iso-8859-1?Q?iqS2X55mQjfHMM3ztfSM2kfeum3dcnwcCPdKiKmn77YyH+mfnU1CCgIoYA?=
 =?iso-8859-1?Q?EhWv5O/j+rveUBt+0+XboNHzPnCWTqEvjI9THzLVbXx0GUdjGU4WtYmTYv?=
 =?iso-8859-1?Q?aLzKINdWyuRhargaKoG1d8+9kDna58nzOEYuIJ89CdqvqheX1AHOMBeDsw?=
 =?iso-8859-1?Q?IAJgIC80sOqYx9NU4F+HuPVOzFWqNsJZRQoz6vxyHZex01vMN67ds63rJR?=
 =?iso-8859-1?Q?MXxaPQ0xeYJ9davUNJEfjC+yL2vDgUd/FdzYI5H+yLqJx5mTkOnznsEpTh?=
 =?iso-8859-1?Q?Y90q1kW7rk9hrOSAmbBZEQIgD9W/Z1GbeTmcPi5muKhxTDIGHP5J6A3odS?=
 =?iso-8859-1?Q?6pqNgTPCxr1jRz/xhNwlGSFrx8XbMHPMpEKUqW55hUs6AcPkDdHP1fU7sN?=
 =?iso-8859-1?Q?HZjD9Ad4sdB9vIG1IRlXVNbA9Uy4Dvdx82FeuYPxlRsGtr+JAEhF44zbHu?=
 =?iso-8859-1?Q?XcI3HaenVd2b6KBvQYC+o+QQXgpO0QdDYa8nshkhN6F4iCXUAfb0mibr4C?=
 =?iso-8859-1?Q?jnzWzyk99lrhZP1LU7XEJvDcD7ADyMWIoTvumnGLiDy/mJ9ajZWLycOOT4?=
 =?iso-8859-1?Q?yhp/o8QFKfKwGZAKnxoSJylCF1mu+imwB9XcZ8pChnaHLIyjESLA02qjBE?=
 =?iso-8859-1?Q?csRq64Jkak8WVKIwN5diXVtY9SLnrrq5Cu9j0+1WiBgzH5qVf/h7HvXXT4?=
 =?iso-8859-1?Q?YYLFs/0urLPlnjchcnCz4FiYRy8E8vKHohMNcs16gnsOFhxUJBLCDMT9D8?=
 =?iso-8859-1?Q?G5DknQZvtA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15d31299-9e22-4a3b-f17d-08df6638c640
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:13.9623 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yBg0vQF0ejZo3TeLFokGV0krN94ys1M8YNZBgFijO8MYLitV3bN9ziLrYW8nM+sUfACnEuILK/1RgTTmex8mY8v/+GTIKHJePnrqsPVkXiw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB6684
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

The device IDs of the AST1700 are not sorted, so it is not clear where to=
=0A=
add a new one.=0A=
=0A=
No functional change.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast1700.c | 18 +++++++++---------=0A=
 1 file changed, 9 insertions(+), 9 deletions(-)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast1700.c b/hw/arm/aspeed_ast1700.c=0A=
index fe744aa51e..d538495093 100644=0A=
--- a/hw/arm/aspeed_ast1700.c=0A=
+++ b/hw/arm/aspeed_ast1700.c=0A=
@@ -17,21 +17,21 @@=0A=
 #define AST1700_SOC_SRAM_SIZE        0x00040000=0A=
 =0A=
 enum {=0A=
-    ASPEED_AST1700_DEV_SPI0,=0A=
-    ASPEED_AST1700_DEV_PWM,=0A=
-    ASPEED_AST1700_DEV_SRAM,=0A=
     ASPEED_AST1700_DEV_ADC,=0A=
-    ASPEED_AST1700_DEV_SCUIO,=0A=
     ASPEED_AST1700_DEV_GPIO,=0A=
-    ASPEED_AST1700_DEV_SGPIOM0,=0A=
-    ASPEED_AST1700_DEV_SGPIOM1,=0A=
     ASPEED_AST1700_DEV_I2C,=0A=
-    ASPEED_AST1700_DEV_INTCIO,=0A=
     ASPEED_AST1700_DEV_I3C,=0A=
-    ASPEED_AST1700_DEV_UART12,=0A=
+    ASPEED_AST1700_DEV_INTCIO,=0A=
     ASPEED_AST1700_DEV_LTPI_CTRL,=0A=
-    ASPEED_AST1700_DEV_WDT,=0A=
+    ASPEED_AST1700_DEV_PWM,=0A=
+    ASPEED_AST1700_DEV_SCUIO,=0A=
+    ASPEED_AST1700_DEV_SGPIOM0,=0A=
+    ASPEED_AST1700_DEV_SGPIOM1,=0A=
+    ASPEED_AST1700_DEV_SPI0,=0A=
     ASPEED_AST1700_DEV_SPI0_MEM,=0A=
+    ASPEED_AST1700_DEV_SRAM,=0A=
+    ASPEED_AST1700_DEV_UART12,=0A=
+    ASPEED_AST1700_DEV_WDT,=0A=
 };=0A=
 =0A=
 static const hwaddr aspeed_ast1700_io_memmap[] =3D {=0A=
-- =0A=
2.43.0=0A=

