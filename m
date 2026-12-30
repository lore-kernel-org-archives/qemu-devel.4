Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9FB606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=QeG5OuaE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximZT-0004w3-GN; Wed, 30 Dec 2026 00:49:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZO-0004ub-Iq; Wed, 30 Dec 2026 00:49:54 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZK-0002oH-Dn; Wed, 30 Dec 2026 00:49:54 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XEhLGeNpxAE1FZwBrd3yfmcTCoJSdnQa3vkqZfIv3PjGjLY0POza+PMflai2wXZ4JWdUI/vzlfURGiUljEFv3Hujk6ruHTfcjpLeA2A3ixzrwT2drP/qj+iK8ZP9x0BYXswzV+QUPp5RzCN1BNdCB5Gh3M4VzwOL0oE34l2cQF4xoO/s/AYaspwzYTE3RMTh3ufMlS6OulJ9zV2X4kq5+kTVZjDRj61dktoX8zZuP98lf5x46Hi5WqbMUNpbM58BXdw9x46V35uMCzy5VUSsKN12vGrTuR8CpiOy1KQAbtBwKQoUA7odajtNoqI726sJtgvoCXSZkPm3Y9w0fOHNnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kTIpD5W7ew5Lgc8SeGPNu9sczKuDsRvZIa5edWVKiZ4=;
 b=I723UL5joeLsUKJBVKUeKXYFLOMvnEUqDeU+0bGOuRfuVdeqPLmfVDGQkkZX5UM44OB2HPDX4XdKpo8xESpLljXmiUXVZjRLiGInkk1EjlwAYYWPeMu1GxoePsXqVxLPBVbnoSm6MaFBQ9cUPnJqKkZRE++K8kB2Xj8MqXAUIsLsK3Fm4CK7hj1b5XOpDarHsxuzsD/Pu6LaHjUhhR9J3JO7UN2NTF6Y4fFAvPPRo8osJFOiGmTRX0ZKkK5zKBO4ASAy+l/84jk3hxN94XnX+JJn7eZ0bP/88umTxDNLXJAO+mXNPaxjUR8Coxg+hrbpdvRILySlMzrb6qTVQ/SYUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kTIpD5W7ew5Lgc8SeGPNu9sczKuDsRvZIa5edWVKiZ4=;
 b=QeG5OuaEyKbdBlL4O0tw+TxbyS/UoMmqnybxsMjdbF/ptzLDC04EtgBX7It+u14j6VNSjvTH04GVOOKAV79EpVRn5JxqUd6aZ94cTqmyHruiNhCozGWLlKpB4U1nKdA9wmUabCNPE5Xv5bG9TCXQIIkzItc+X/1wnwzTuh2MTSB0oCOPFcd5NcVCLEPGoHVPUTMVG6C/tqApFdL1xrFOBa+0iYMeKX6QCYdfCVe6+ZtPya7UM4cypE06dLj2hhVwwB+ZDmHCEG4ypa+R+lHlQ/Vz41uwxU8lUhqIpWr5D4ri6NTZ2DC8n2iIS8BXEac6yrTqsy0KX3UPdbbZSlJEHg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB360093.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:40 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:40 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 00/27] Share one INTC, INTCIO and add interrupt routing
Thread-Topic: [PATCH v1 00/27] Share one INTC, INTCIO and add interrupt routing
Thread-Index: AQHdmCGP65QVWePdeUuyfCZLAQUqqw==
Date: Wed, 30 Dec 2026 05:49:39 +0000
Message-ID: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB360093:EE_
x-ms-publictraffictype: Email
client-request-id: 2544a684-6244-4f62-8aff-157be8f06be9
request-id: cc9f31e1-c068-4d65-90a4-08df6638b1ee
x-ms-office365-filtering-correlation-id: cc9f31e1-c068-4d65-90a4-08df6638b1ee
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|56012099006|3023799007|38070700021|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: qiUlO1hgwTTMiQ7grOIreoJyykeF0j9Q/jSDFZT4C4XBZSZqF31HcqQB6y7eXiqZy6oUE2j8Eq3eYVBreTNdqejSMsSV+OPC41BIbyHIaPh8nBd1Hk1EAEmHnRDNuwkhf6Gv3/HF3M+WTDmswVVcp02kWQviuf70ffuReqi67VqzWkPTzElPsjAyrj6keqqvB6DV0nGnh5Fybslj+Te5vNEmncTEcrXaQS1aTxkFt9/dvOPWDhQDoOqfdpO7z8DZiBZew61TfUAQle6eQB3Fem+gRc1aD6+dae1ap9X1N0XcM7pV7l6iKe7aFlykViRquUJvnvJ7yDR7gLfIhZjjgrOYYbYqCDkAYk31z6KCYWu0CY11Jieh26sBEz1bAJ4piG7k8cG8ZjRnwd1GWvuhl4uxMqJFIimzZB+sdF3naACmtW/TrmjCOur+mrJuCS+1E5Bnx1ZAT/YWrEgamYK3yk8VUetdFiGiMuhWnC3GqFBitJXD2bvMcMYKX0pMWHXVbbw4pUs7NCbRempbCLY2CWZh6VDG1gjbP60REgcy8Bh+LV1UQLH40gco+zlsjnF9Ufw78TSGZfqzy7Maa712KI5QojRu50R9momJ3ULAnQVkZRAvJnIJi/1gJLTJIPrP6nkCgGOqXNxeZpVUwJMZ8Q6U+NQ4VxG0A2MlHJdYyUD0z5Rb9U+WSNpD9az/Br8GcMfJZnZ9dDPv9Ywncn0Deg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(56012099006)(3023799007)(38070700021)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?X6luNtQUQNOe0jkaqqIexKUlj2sw+DCSwD4dhkRpeF3QaX4E5BhTQ/fab1?=
 =?iso-8859-1?Q?abVmd1CVQrhU9khKOVDC7w2WsMXJu30l79qwXVCqNO3XZUasJ1vYMbT6r6?=
 =?iso-8859-1?Q?brdeUinBvjDLsdhTlGW8EVehUTUDGSkLt9NqOi+mE8PNgpFQbaYLHJj/pD?=
 =?iso-8859-1?Q?Rns1IFcAHAi1IJn6/gHTCVajFFZtV4ReXK8pBdwjeYVzHSbo7CjiPvHgjr?=
 =?iso-8859-1?Q?QV7EhUJl+V1AEM89fsOpbZzB2O+isYFwaeGwW+QovvJn0nrjnjlM97WeBJ?=
 =?iso-8859-1?Q?cWr/xW6gJfJ9bysB5UVrqN6QHyhuK5dykJuJUjGBfUqmBKSda+/YjyPl2d?=
 =?iso-8859-1?Q?VY1pmSX+X0VdF8GLlNOWnZK1pmPgYwc8CZtLZCgY5lGOGUk1UVfldgpE7u?=
 =?iso-8859-1?Q?SkQ5bpBGX+oBnHgGOawdRC/71Rj98YuoZsPeUfrzGSMQhv4zpoYWoY0ufF?=
 =?iso-8859-1?Q?Bgidf/bZVTiYv2WXDgxqNX97W9COIUyLPsnfiz+ztDCEVblflDpIJAbgvK?=
 =?iso-8859-1?Q?0680e3BLMkRYnLwyjHLI7b2NPegi/Ch8zQ9o9a0hwE+k0X7Xg6E5Yp5lnl?=
 =?iso-8859-1?Q?hjs9nDjtbBubJLG3COz2ki6oPCWN0uNPBA9KJ9O7U27u8NYw9XzZfZWeW4?=
 =?iso-8859-1?Q?I2FJ8DeHeZ+TgGLwdrB4l7iSRZCvsLhpCcbyQH/zyfn3ZclydQqnNo1L+x?=
 =?iso-8859-1?Q?KkQ0vokD9unkQ+BYpR+kM6gem6Wwxua6GaAs1QZmW4Pr9qN1NSRvU1A+r2?=
 =?iso-8859-1?Q?WMzqana5dBQVe44kq8nywFsDtDkrWA/PZBKUaySE7/onNWiqA4FRvtEPT+?=
 =?iso-8859-1?Q?UkKTlgHFYEyofajULBvC+3fffIrUM1F6UWQYFLlKSMlvwfcCXG6n5OMBCs?=
 =?iso-8859-1?Q?t5Biybp0UWYptWHMlnjRRArDmccqZv5e/fKnDBuvaMqDzpx9wONnFSP09f?=
 =?iso-8859-1?Q?+zulxRcgHj7Tr8uHIpXMB4yRUrEwRhZsWLyxwNdJadjm3v3fRdI5Gq1zvW?=
 =?iso-8859-1?Q?f/vO9afkT/t3flX9EfqmZFJFhHFWMTdaRBOYhJhr7IjXWwXZ3CUpGRbNAt?=
 =?iso-8859-1?Q?dCdAxVMU+lBugR+oHcm+x7usaesoyYhHxThgusiOTEwZmwCTFG4fHnilQd?=
 =?iso-8859-1?Q?ZPTpJxuPswjkn0jBwcEUS6LE40nMeZKPIPNVV4PiQAWCjg51oTQ/5air0z?=
 =?iso-8859-1?Q?+UdknK5rO1A11mbehLM5hlqTKn+PYZC1MfvA4S9omVkVv/Hxz8dgdFdfBa?=
 =?iso-8859-1?Q?AwXe/iXUorjmvYsn/4N7jCLBZYzo6cAMOp1Q8RXxpODqVqfe65dTtbHYqh?=
 =?iso-8859-1?Q?oqrsmk06KPrPTISEcxRm/DpztI8Kgz2SvVynlcJvTFsYz0Ni81pESN0/z9?=
 =?iso-8859-1?Q?Xo4pFWNEQOUDVDIWmZgXnvhUJl5Iq9qPVrXWjWBHFDH9jARC9N9uODgIwX?=
 =?iso-8859-1?Q?zeRRzv80gQtKPEUoQX1IIK9uZlcOzlmN6/fvAKt+s7xBXo+GiTP7m/Oyg+?=
 =?iso-8859-1?Q?FmeAb5j/DzPMY1JAopZYS0JGWIOWIU64hh6sCnfEO2cJqV9ccuEFg9Fjcf?=
 =?iso-8859-1?Q?mP2uKBLEzOyZC6fmx3F/4h3R2/o3LHBsmRQ13BcHVveQvi52vm6Oth6n6y?=
 =?iso-8859-1?Q?TyibCXyEojNS3/0TPXuiNGp5tspnuBwP3bx0tfBxNP2gGWeq+FujhjLVlq?=
 =?iso-8859-1?Q?mDEmhHPfB4SSGGFJDp9NqO5a9k2UD2atNSXR0QJ/LLVEogelUt8cqgv95C?=
 =?iso-8859-1?Q?XIkIxO3nqJUzqMtvxNw8MHXR77Y82kxCEzZSHqDN9JEWmyiJEGLiq5goBx?=
 =?iso-8859-1?Q?eI/sjLVvsA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc9f31e1-c068-4d65-90a4-08df6638b1ee
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:39.8965 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XckbgSuH6hneTfqy8bJ7v+ztkJWQp/sLvFXvLQGOMFhOdf8u1xJ+KzmnSyegBdDbMUeDYd8VlIr7AHYZ836sF2bUVHA1f5CvjX1+FETS2VA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB360093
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2700 has only one INTC and one INTCIO. The PSP, SSP and TSP share=0A=
them, and the route registers select which processor gets an interrupt.=0A=
=0A=
But QEMU has separate INTC models for the SSP and TSP, and does not=0A=
support the route registers.=0A=
=0A=
v1=0A=
 1. Uses one INTC and one INTCIO for the PSP, SSP and TSP=0A=
 2. Adds the route registers to send an interrupt to the PSP, SSP or TSP=0A=
 3. Moves the INTCIO of the IO expander (AST1700) into the AST1700 model=0A=
 4. Updates the document=0A=
=0A=
Jamin Lin (27):=0A=
  hw/intc/aspeed_intc: Start the AST2700 registers at offset 0=0A=
  hw/intc/aspeed_intc: Keep separate output pins for each processor=0A=
  hw/intc/aspeed_intc: Give names to the output pins=0A=
  hw/intc/aspeed_intc: Rename the pins to pin groups=0A=
  hw/intc/aspeed_intc: Give each interrupt its own input pin=0A=
  hw/intc/aspeed_intc: Keep enable, mask and pending for each processor=0A=
  hw/intc/aspeed_intc: Add SSP and TSP registers to the AST2700 INTC=0A=
  hw/intc/aspeed_intc: Add SSP and TSP registers to the AST2700 INTCIO=0A=
  hw/intc/aspeed_intc: Add routing to the AST2700 INTCIO=0A=
  hw/intc/aspeed_intc: Add routing to the AST2700 INTC=0A=
  hw/arm/aspeed_ast27x0: Share the INTC and INTCIO with the SSP and TSP=0A=
  hw/intc/aspeed_intc: Remove the old SSP models=0A=
  hw/intc/aspeed_intc: Remove the old TSP models=0A=
  hw/arm/aspeed_ast27x0-ssp: Connect INT0 to INT127 to the SSP=0A=
  hw/arm/aspeed_ast27x0-ssp: Remove the interrupt tables=0A=
  hw/arm/aspeed_ast27x0-tsp: Connect INT0 to INT127 to the TSP=0A=
  hw/arm/aspeed_ast27x0-tsp: Remove the interrupt tables=0A=
  docs/specs/aspeed-intc: Describe the AST2700 interrupt routing=0A=
  hw/arm/aspeed_ast27x0-ssp: Share all the UARTs with the SSP=0A=
  hw/arm/aspeed_ast27x0-tsp: Share all the UARTs with the TSP=0A=
  hw/arm/aspeed_coprocessor: Remove the single UART properties=0A=
  hw/arm/aspeed_ast27x0: Add the interrupt numbers of SPI0 to SPI2=0A=
  hw/arm/aspeed_ast27x0: Map the AST1700 to the PSP memory=0A=
  hw/intc/aspeed_intc: Use the AST2700 INTCIO model for the AST1700=0A=
  hw/arm/aspeed_ast1700: Move the AST1700 INTCIO into the AST1700 model=0A=
  hw/arm/aspeed_ast1700: Connect the AST1700 ADC to the AST1700 INTCIO=0A=
  hw/arm/aspeed_ast1700: Sort the device IDs alphabetically=0A=
=0A=
 docs/specs/aspeed-intc.rst          | 198 +++---=0A=
 include/hw/arm/aspeed_ast1700.h     |   2 +=0A=
 include/hw/arm/aspeed_coprocessor.h |  19 +-=0A=
 include/hw/arm/aspeed_soc.h         |   7 -=0A=
 include/hw/intc/aspeed_intc.h       |  62 +-=0A=
 hw/arm/aspeed_ast1700.c             |  56 +-=0A=
 hw/arm/aspeed_ast27x0-fc.c          |  36 +-=0A=
 hw/arm/aspeed_ast27x0-ssp.c         | 224 +++----=0A=
 hw/arm/aspeed_ast27x0-tsp.c         | 224 +++----=0A=
 hw/arm/aspeed_ast27x0.c             | 212 ++----=0A=
 hw/arm/aspeed_coprocessor_common.c  |   3 -=0A=
 hw/intc/aspeed_intc.c               | 987 ++++++++++++++--------------=0A=
 hw/intc/trace-events                |  16 +-=0A=
 13 files changed, 1015 insertions(+), 1031 deletions(-)=0A=
=0A=
-- =0A=
2.43.0=0A=

