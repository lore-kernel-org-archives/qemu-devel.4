Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570CF606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=WjECz+Kf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcK-0008Ln-Pu; Wed, 30 Dec 2026 00:52:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZl-00053t-UC; Wed, 30 Dec 2026 00:50:24 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZh-0008IT-F3; Wed, 30 Dec 2026 00:50:14 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gtOvRJGMEyXuzzrUsSo1Gh3iNIRvsqo0vWnhVfOOWI83ekfaHTJpal9Pdv313q3uvx7i1b96e/arIH9cQMtoVlmSiq3/m9Vvw4Q0xKLr9DTn8R/oDAtBNgye9V/GeNib+td9CT+bKj0Cc8ENjTLqIpSM+RB5uvUOGRE9ctdJ7v6NFaQXv6K7ofTflMybQyJMKJ6fnZ2XeaJE0AAcZ6ktcvAbv/rxe6oMU55HHKNT3jq6TwYFT+iyF4OwzIuyeoIcuc6KcSdknvCAQy1xXWFx8+PvA0pDRqrYMrCcQACtpzWzhx9PjZhQN47Rgpqmif7KGamNhnICtB3slSpW3zbf2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2ADMCz5XRLOajYBCFwACLTmLFWVZAidmsH61DqwNHl4=;
 b=HZNMyUNfmqyIqjRiPrTXUFl5HoN2IgmOjqrquMQttkDDNHtfswCsYIglJbNsBJOUIYq+sDMm8kBusb/4YxPTKDOyXDcAmB4XiuBgnNSawzG9qiK1EFQ65QM/awsA1kzQ8usXxzSKaGV+8kN97lu0u5fx1fxvGpLJY64xlA/cfJ00f9G+HvT2ndLiZV/kqXgkretVHLhNnksTKhPWnOqt045A/+0otHC8EvxCKBAsuNLMBpIMjmTgWhAUP7q1JM0EukwT5ANOg/vzPwILWRQmKMBSIRONIPClRNWVFtbl35lT7kXO2IZWKkNNpf+Imw7y/3Qk9gWAMAa4AgPqwqouvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2ADMCz5XRLOajYBCFwACLTmLFWVZAidmsH61DqwNHl4=;
 b=WjECz+KfyYU/AXFsTInEYaSq8OJvHM2hlID3zcBRkCwCKjGJ+uHoFZXWpdeOtdoV/71pTKpDe9bi5waTgW9Db48cHb8orxnE4vQbdoDWG3kLnbpsRE0o56V+EnaWyYZxxRC5iDuonng8Hpzv5FZnxxe9JGvnJVGX/+H7hhFaEDisp5quoObm5eupaeNXivUmMlVQp4a3IRqOYtjfVeWxTmXlf51jjV2wr/xvvgQUr1+38C7eVNupSrjoZNl8THB2W2mL/noCVKB6Rqq7OOwVDH9YFeNmV2DoIq3s9F4w2oLYMNyxlt/WJDP+x49zP3ZpQUkvbYTpQpfYsdokft+G4w==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SE3PR06MB8619.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:09 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:09 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 23/27] hw/arm/aspeed_ast27x0: Map the AST1700 to the PSP
 memory
Thread-Topic: [PATCH v1 23/27] hw/arm/aspeed_ast27x0: Map the AST1700 to the
 PSP memory
Thread-Index: AQHdmCGgEAMQ+by/tECdgJUHEcfPzQ==
Date: Wed, 30 Dec 2026 05:50:09 +0000
Message-ID: <20261230054939.2760302-24-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SE3PR06MB8619:EE_
x-ms-publictraffictype: Email
client-request-id: 30b93d04-285b-4b47-ace6-a2e766a405c8
request-id: ba5d43f0-85a0-4d18-f7e6-08df6638c360
x-ms-office365-filtering-correlation-id: ba5d43f0-85a0-4d18-f7e6-08df6638c360
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|56012099006|38070700021|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: nPI7chV4NFy1r5hV9J77Q0Qxpc0Jf3xlHnJRmXrAYXQnpgkPCC0fTOlO6VyusoI5N0l7FlS0vZ+3x3zv6mBsgX8/EvdyQbYXDVjmHDko25h3hbyuIx8jgZJmCRqVm7PT+g46Q6CARIrcLXrzc9mnLuGXiD4QubI6QYu96oVIajr24s0rqmuueD43TXNCh7BqpBzGC9CCkddPeZ9m4/bOeo4RVLlWqEJPgiGUZKJ7PPnHJzxm/FVBagdnz03OjzSHbC1RWWHJlpNt47eHBUTOtJgKM2BZouINjtFwiEWtTqnwozrb7qO+1BbVGGEVwC9MHayyDL1GTi7CdxK7bjcnRCNOogglNe/Bu/WJinz0/wninEyq1rfxrNGhWxLsZG68BLvgeEEWSNTImorKtjPOfFWzXr+xfrNQ8QYTIVEcGIYl6PqMGm5oFhLeLqs7JW0+BUX1sJNxI5Lq6nh7Cm7owh6HeDeVk3qFU3VboFiJgSUVi7ebsJ23MZ9xW1fbZXU6lddqU+InCJkD90rCchCN4D/1FCFTdyzCPHbQ9g4PuJ8ZY6XZ0bGzGKKIikgL6rxLDshPn8z1+bI6Q0/9AEmVczUezWBM4NZbIU4CPWEJlnN1FyJNhM1gvSyzObVvjv+JtnSUBx3sO2Ipov0dRsWIh0F+BpE8voF60wzIAodGKp6/7XF4Y9xaC74wIK9JGH6JOTeCLh4+33eFclncwdEg3OsNq3rwpyybrS9zidqqxZ8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(56012099006)(38070700021)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?0iwmN9rspqwt0Kq/ehIVaRHw79T5SKz4t4P6bX6CsZhJ/kvx7msdRDO/Lx?=
 =?iso-8859-1?Q?WZBt68mqPeLvV04A6BlT2nVPnfh7aupTQ/szAyZTILHGXOkkpUY9jRqJ83?=
 =?iso-8859-1?Q?PlWG1wd6f6vUi2yqS+rfrjIchm/JZpSx5LQlhY2de+jI9mto+2e6VD+WiW?=
 =?iso-8859-1?Q?qVi6q21PiK9jn9v4G12hHLMTKrd/Wl/F9P58Gmyctl3MjI7EKawLY1YatP?=
 =?iso-8859-1?Q?XbFlURH/yGpy6lkQA1hojs65DP42mNA4uCBdN45EOlzK5Y4QLvG6D8K5wm?=
 =?iso-8859-1?Q?MJzEDt8roXrtC0zi3AvMRHkhMIg0/bBvLSNuvYPY8vAIc/udAgC2ia9YBd?=
 =?iso-8859-1?Q?aDjSosF1ZtIbP33WTIFJTi5BAMEcF6b6jYfqAD3qfjM5pA5YOzNCttw6NX?=
 =?iso-8859-1?Q?sUc1NcSd3TYXF7+vNknbTlN0tkxfbhFiSRdUMzfBW3+eQ5oiurWC260hxa?=
 =?iso-8859-1?Q?9vM0eVhfjT9EcXvLe1W38g65awlkuMTcz2H7KvWJiq5os9AS6ZnWMh09zV?=
 =?iso-8859-1?Q?Q9ur+OeIbCimZKtGxmrrLuqlWuI/iiOmUvTkgokkiVzzqKwktn6dNObR7m?=
 =?iso-8859-1?Q?CQGDtYRILZV+A1tn+DXk/D6tGD34ciHtS8o0WNucHsrof1olX8L/VyPvKG?=
 =?iso-8859-1?Q?7GN5Q2Syvxwj2zWRtU0qhXWRUtT4aB9fT9RU6Sj3RJdqeCePRbZW4fzF/I?=
 =?iso-8859-1?Q?rPGEa0pJr0GkXJA3v8I1fJbao54S4EIh8P5T7abZZhK9olGSKraaQkOitp?=
 =?iso-8859-1?Q?oAsPzy9i7pmU0anNi6qo/cQNMxL3Iq6HLFuUDMbOh1ve/HeyIx83SI2jgQ?=
 =?iso-8859-1?Q?u5o74+fWy7KtprirRLWpCUmKXAIYMCTOn4MArZ3nF3EERSWYNOYsKTjNSp?=
 =?iso-8859-1?Q?iO97p9eeaeePcARWvI3NS3EGnBa2C8M4e6PITYxGkxajXh+KhH+MbCTcXg?=
 =?iso-8859-1?Q?wBmSz5Gz03T7MliSTwwJIy2Eevkjp33aVs6giYo3aYqxm1Sv0+UIMB0KQR?=
 =?iso-8859-1?Q?69ZH9O99sWQLTT6KjKO+oazYy4QK68GmN4UYwYtSUTGqGZMkfJPHrGXy2i?=
 =?iso-8859-1?Q?szzkRZlErBm8wlTE6KVorlK4/57M6D3lYoIoRX+VZGaqELONRaVHs2/ng9?=
 =?iso-8859-1?Q?T1KvPY3BZxxh82bc2wAXQJKZpZ1fHPIMkNpmIRXWHvN1Vc0GYsMo0bwkTP?=
 =?iso-8859-1?Q?RdrOtl4FX4hutlX6wiKj9Gc9f9xKA+PJ0KqESy46FqLQcFR6H7j3gqmVFX?=
 =?iso-8859-1?Q?BkxAhSC6wVAPzvJKqJ7d8Vp4+u4VyJaY36qPfx2aUnPU+e4B1TktsjP9Gz?=
 =?iso-8859-1?Q?FaXhvMFXass44G6z26cQ5wSrb12VQVEd0ilzjrH6MNQES59ejFmPJ7x+Rj?=
 =?iso-8859-1?Q?kshZPRYBUk1DfXFiuyklAI4Q+/94gMAKWRpBQgvjwN8kzrfK3WKlFzGVOt?=
 =?iso-8859-1?Q?bCdbJwMNeV7KE3/EcqyoY2PrwWXlszGeEJGepkbN9ZFeVxV4HueJsacYYs?=
 =?iso-8859-1?Q?ab6Kbk05ynaoDmUkbyEJLlX235/4QSB0lh/qLGmWhBFqJPDwHWWavzId7p?=
 =?iso-8859-1?Q?YYIuPi2s7LcapnRKh0EX2Pi/TdYYpyyxEOFW/WrBiCcsJ9cv4NG6qZmS45?=
 =?iso-8859-1?Q?ePUemlL+GjuZE1YNfbNTqAVr+/nNthbhk6Iz/8yk49TNoVtQkevkcH1RFn?=
 =?iso-8859-1?Q?B3qd4PVpw5rQ6WHEzleBG2xq/LrPd3G7dvm7Ax3Jjs43Y25uk5QbvulGPZ?=
 =?iso-8859-1?Q?egcwSYk/ioweT1/H/MWqKFkKzLC5o1ayQh7pMq6XJVrhNaJZeGqYGjUKjD?=
 =?iso-8859-1?Q?Ve4f7vMi3Q=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba5d43f0-85a0-4d18-f7e6-08df6638c360
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:09.1729 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2rsDF9807N4bpJIwBUVwox1aPVqkGhYRxjE4XGkKQFiWjB3XNOzDv14xMArjYqhbvsnbVxOyRwTkSphoQyc9WQkoOuA8tt86ZJvvOSJ4MVw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB8619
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PSP cannot read or write the IO expanders (AST1700) on the ast2700fc=0A=
machine. For example, it always reads 0 from their SRAM.=0A=
=0A=
On this machine, the PSP has its own memory (s->memory), and it can only=0A=
access the devices in this memory. But the IO expanders are not there,=0A=
because sysbus_mmio_map() puts them in the system memory.=0A=
=0A=
Use aspeed_mmio_map() to put them in s->memory, the same as all the other=
=0A=
devices.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast27x0.c | 2 +-=0A=
 1 file changed, 1 insertion(+), 1 deletion(-)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index 82abe72e86..2043ad0e73 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -1094,7 +1094,7 @@ static void aspeed_soc_ast2700_realize(DeviceState *d=
ev, Error **errp)=0A=
         if (!sysbus_realize(SYS_BUS_DEVICE(&s->ioexp[i]), errp)) {=0A=
             return;=0A=
         }=0A=
-        sysbus_mmio_map(SYS_BUS_DEVICE(&s->ioexp[i]), 0,=0A=
+        aspeed_mmio_map(s->memory, SYS_BUS_DEVICE(&s->ioexp[i]), 0,=0A=
                         sc->memmap[ASPEED_DEV_LTPI_IO0 + i]);=0A=
 =0A=
         icio =3D ASPEED_INTC_GET_CLASS(&a->intcioexp[i]);=0A=
-- =0A=
2.43.0=0A=

