Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F06D606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=KTpUZVqE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SB-0002pf-K1; Wed, 30 Dec 2026 20:59:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S7-0002no-Nt; Wed, 30 Dec 2026 20:59:39 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S4-0007Q2-4S; Wed, 30 Dec 2026 20:59:39 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jFc0WOUQIpFEijIoXlmd0bOejMk23EWJvfbByy3hkiq7iAJd2wCcHKpclpPgFxNmKQJeHznDu/ha2rl/5lkZPWPtl+1vlkgkVENUPSNR+GjOpRGm0kriOlhI5mcIyqkACPkeD0f2EKo38idVGEGmIaaC7SehUb0d7BNUB3RVsrisxPPQq5sbPaM921i41C0aAXNz1piJIEnhMtZ810Diy1UhXX2wjSjAOM/ld6ZK4rCDm0AUNikUIVJqnXQdaINnRnKr+cESySODU8JdRfclISVdGAhy42TSIRXlUrVkOi8RO1ewAkkkm8+B+pTgDKMU1lsiw35mlN7AlXvFfv/E+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=orI+Ez8LvzaCaIifhD7cNY6UISMvmxNkwhVVp0IFdxw=;
 b=SOtNk+afTF9kJSDNwD2Z0d2RSZR6soeEx0ezX0NRkPhISf+lMaGwfBtpLmx14hTZ09c0KrUS5yEkSKdqtM3drRjSIG3i2xPg+TUBAIEIQufwwqP/ZMiWe2XHpGlNI8lG8xLs5C5pKg7KfVP7SOUP4/Fvlfm12MWBk6njGOpQ8yCO9oWN09CjIb/dKF2bzAZso+9zORX0jrvixUvazZ1BOoVFGLcHhLi/plOVtIyZHznzGCn4gObYcSvLozt8mnjqS9ILn9uHM0RCIDdtvO1gkcjiDiNVn4lsxo9Enm51eI38LwFOAzZreYgGDeEXNk/CT79Uk2KADQCvayL1MnK1mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=orI+Ez8LvzaCaIifhD7cNY6UISMvmxNkwhVVp0IFdxw=;
 b=KTpUZVqE6EwiG6kvVy/+Ia/zEoshFvp6PRSUCQ0NB6aE3GgHXbBOs+nrZYVnZhVapX5eBUq/E6CDjO3tQSRAJ7ljl5dqrQu9ZZHo1qD0vILI/xb4aQPoT2xZPeL4ZjqivXehaTj9iyz4G1WssB77A2fF9pNE3qQ2qBH8O4s833IpdM8f1pQLyNIZfp77x+fDi0nND7SQoNv9GKuGO98FhmL4Ilkt8ESDuiN3ri+Pdj+dTstuU7N9X2It6iahhFkcMkGcm5md5PDMoDcVI7X9Reyr2KqgUEjEtHLrHtfF/za+q75+vVrfhiJEpGAiLSucClxanzbijUZ07S33MtI6Tg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB5900.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:31 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:31 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: "junjie.cao@linux.dev" <junjie.cao@linux.dev>, "kraxel@redhat.com"
 <kraxel@redhat.com>, "marcandre.lureau@redhat.com"
 <marcandre.lureau@redhat.com>, "clg@kaod.org" <clg@kaod.org>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>,
 =?iso-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, Tyrone
 Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>, Zhao Liu
 <zhao1.liu@intel.com>, Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>, "Edgar E. Iglesias"
 <edgar.iglesias@gmail.com>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>, "open list:ASPEED BMCs" <qemu-arm@nongnu.org>, "open
 list:X86 Xen CPUs" <xen-devel@lists.xenproject.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v10 13/19] hw/usb/redirect-server: Announce the exported device
Thread-Topic: [PATCH v10 13/19] hw/usb/redirect-server: Announce the exported
 device
Thread-Index: AQHdmMqTRzNX4y8uXU+JlT4H5Ldg9A==
Date: Thu, 31 Dec 2026 01:59:31 +0000
Message-ID: <20261231015913.1659458-14-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB5900:EE_
x-ms-publictraffictype: Email
client-request-id: d270905e-5bf1-43f1-8e0c-7d901de8e3d2
request-id: f1e57bb5-4955-4165-9ed7-08df66e1b5e9
x-ms-office365-filtering-correlation-id: f1e57bb5-4955-4165-9ed7-08df66e1b5e9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|366016|23010399003|1800799024|5023799004|56012099006|261009223027099003|6133799003|3023799007|38070700021|22082099003|18002099003|261026121527099003|261026140227099003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261028144727099003|261022105027099003|921020|10067099003;
x-microsoft-antispam-message-info: aGIXAw9+j5VDe6eEe6/XkpcRryI0cV7z1g5iy/lrZ62apfbd1cb9YTWRkYVzPk6ulY3Hi3mkZtvnKEcBVBOgfR2kGATd8LsVt/xHOqdLArTWdwdieY+pJNnzCawVB7gGtn2Rwi0fmdQ2N8p83UuaiI0y4c7WV8dG9tWXehSXVSQIkVEMj0YpCpVfyecjAukg5wMEpjkLmL7SKOI07XzUzeO1kzTkLpxE1O2UpDJTvI0MAFEM6e+UfvH+TMA5cjwoVQ0CsvLPIZlIBvzG3/1hQRagUKQkvVxusC3iR1uGUQwU6MqqvC9xmrZJFeAm0XUq6+k3NkvA5LE9QS+qz8ro1l58Fqh7486l96umeKrRXvbSGfou+H5PjYhBGbIc3DMeN4F2z3XG7dqZ/f7yWbqRlRWiCqEsmk5NyhWRsv7Mlbndi2TbRpGdPmLhQUNFDcghCAdWzexNFadMns1vrLOhbLOgPKwlkxHWt38uGzYkyhSiQm7fqtZt8UHyQ5u6QgO7/cdz4Hz2QsiMsJOfM42zGLmbBtOqMrK1QAXNh7V0wCLlpii3jAE9m6OyDzfqJ42GCP3yHYd67HNhGbMAT7gZ8h9tHS7gSIl0EaTLiQa/9QsaFp7JemiL38+lxl8JV4BbYa13KD5Mze/cIoy0gBgU5gOEYuXH824uHcHrnlIQ9k5m87HBN5PBAb1RnrvwMYgHwTXPU6lV5PP6d49fwEdGRUF2RwSJveYPX3E3oFJo1G8W3QabWn1ZnbmSHOdvG6xP
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(366016)(23010399003)(1800799024)(5023799004)(56012099006)(261009223027099003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261028144727099003)(261022105027099003)(921020)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?HFg7GNrRQgZxXw0vN6wawmkmnikkeZ4PaAnvg4IyB1nSrBXIse14p9ss49?=
 =?iso-8859-1?Q?dkigf9gZWWmqYJOpipEe06g6oZYg4iWmR9cS3Hk2fKTmB7/AKVOXbXHbVO?=
 =?iso-8859-1?Q?aNk/fa5VXzEGD0lw8FYrawX2xRoEx//0OUNXuvNkLr7AQrRq8MPVigzX4k?=
 =?iso-8859-1?Q?Q+klcId7hXLd9Qn1X2Z91Hm/9yw2PEPWIquk6T2owj/6vhGKRA/NhxDsA3?=
 =?iso-8859-1?Q?FfKtFFypKsFzRI/oV1jWEIVMbkmsfphbL7xlgYNKEJykd4RWk3FuXuOrNy?=
 =?iso-8859-1?Q?YDprt+H6X21b6BF9pgCqb3XBP3SUWTHaXRSL0AKOY1OdTz51yJiR/q+pfZ?=
 =?iso-8859-1?Q?k4+CSj+j7LbWsDBrCRc0kBcm0cMBEwTTNAbUtDpui01L7B5ie4+fXuRwcG?=
 =?iso-8859-1?Q?FWoy9AYXh9W9rbW/VhSDK56CEhl2Vx79t2AFcwwjMWTaBcInrN3Cx2/yRx?=
 =?iso-8859-1?Q?/P1HlCmEv8FIsWnDwaRlLVup9738+j+NRP2rJ9SAE22CYfNhdaW36pyh0o?=
 =?iso-8859-1?Q?Yw8ExYYf7VcRIMJAo1FjorCStCArDyvpluadILGcqmuqeO1dK/RhHW08OY?=
 =?iso-8859-1?Q?nZ7nayT1RaY13SAcWijQZ29W4W24Or5f5TPMSy2WzZUS4GQ4NM+/uxQCFa?=
 =?iso-8859-1?Q?pGmYX9i1S/U1ked9IpOMVzjweyOGvp0lAIX79XK25DN24EmaI70SeCfUkW?=
 =?iso-8859-1?Q?4NVFXcwS5YbJ75O7/yVvMit0GFm7McKdvy71IX37yeZA0itW5H9/E5l7VW?=
 =?iso-8859-1?Q?BtRP/YTNqAD7m3smEgmr/lEmYu7DEYBdNz1n4CQJpWJwm11aVniO50hC5Q?=
 =?iso-8859-1?Q?l1X/owgLeXFA9DXra91cDU1x2+MlCgkP8vbpOJPElcr/rkclTEYLAjLwuk?=
 =?iso-8859-1?Q?jr9rnLpcppiQzvvXrukavmX/4lEyOAJJR7u4G0PLggPf3OiQOkM1Io4gRD?=
 =?iso-8859-1?Q?uRfAwgahAt7RD8w627ROXVvXXL9GWhlKWKNOVjQ4fbKEp/YYcUEI93fqAH?=
 =?iso-8859-1?Q?Fw2G+r08LRRXlyGa40UWchOc4PA1/KFhbqR/73wmh+R9iRG99+PBCv5D3r?=
 =?iso-8859-1?Q?xHnr04Qn2txvWQDbLH7ANJaxW0mE39lwqjNznjmP741eyLstLfzBbWmrqr?=
 =?iso-8859-1?Q?zesfAgGS5IDYdTKywqY9ADlmBZXYPXepevQ29ZwADqis6kO1ZVgMO2pT3b?=
 =?iso-8859-1?Q?0SPdejpx7qb7g8X/Sp/H7UvT1cYVhrlZjFzNDAb5gXMuewTNYmIvZGcs/z?=
 =?iso-8859-1?Q?iuGnvDDRgb5BouemVvSSM+jJrtLhruRU+5UW9z+grq9rIS9dSiVWQ8FfSD?=
 =?iso-8859-1?Q?Y/qaYOOkb54ASftFSmwegmkIDZ+Ov1gpTdPa+ZKo/JZ4vwmuEI3A0pBmRG?=
 =?iso-8859-1?Q?OetYBfdkXrUliAT24huyg0alVe24puTG3uNk1w2GtnIbXZhKrcwgOHJKQt?=
 =?iso-8859-1?Q?cLH+d5e4QYNJnlgfLVr9E2DSwYoua039VoFh624iEUtK6DMkXoPj5CKw67?=
 =?iso-8859-1?Q?96cYVJ5pT1qgn50W4GheKmCJi3pSF+l7tn5dxxPHVjyzKyUFL4aRZ/ennX?=
 =?iso-8859-1?Q?lUfQXw2N8YA49xnh90wUzhJQZPWWX7SsiK+543sG6LFjKuwqR43B6y2i4W?=
 =?iso-8859-1?Q?9zBdC5jPeY95Piv84xulp3MydIHRv2NqU/0dBWJ7Xb29phQRXJVQA0eQ2o?=
 =?iso-8859-1?Q?nnYmN61EPsLVf3MyKZloIa0R+F1zhoJI/76aqJ2qQVPIUxQEMHep6Y98wl?=
 =?iso-8859-1?Q?SfJSywvb6u7M6KkBZ9HULg/FietbmeYWtK2pHv8jWQw63I/VPWiPKmyQf3?=
 =?iso-8859-1?Q?4iVYYBcKnA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MfeB2kBgxhtxXdxi9BxrqO8KwQ/tbBgT4egvJbJDCBqWXOwYY/4HLXpmIcvV5uPfOhvncCTN/NpVanvBaKR5a0MZfWVYreYofcHypMsPD2PouB8ucVpbgtXYFYpRU1O5Obqr1pnIjbLTOTVPQIw8SgLtJJxW6r7LQ7WC+JA/4oCUl5fPXV+AjAH9dDs9LAl/RwPdT7Gym2eUF9XdYC/AnBoPdnsGOMjvAYqZ3uAkye0LsqYHMuANZPZGh1EGebyh4PLSculc7k03cH6P9hhq6wePrZSYZlPiPDLIGZ8fSN9o8Msm3/e6Vk22MhGrWL48v/Xjf8DOO6boIOnaJ34HDg==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1e57bb5-4955-4165-9ed7-08df66e1b5e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:31.5042 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5BxUEhXyoaB+f56g5FnDCzwkFQVZdbSPWh1ZbL2Q86p4OLjgv33n+b7cixTwLWKSzsdwOdGsqolS0voZOEIPfeYY4SiuVUfUZrIAHOSuNWc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB5900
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Send device_connect when a device is attached and the host has greeted=0A=
us, device_disconnect when it goes away, and handle the bus reset the=0A=
host sends before enumerating.=0A=
=0A=
device_connect carries no identity. The peer asks the device itself with=0A=
GET_DESCRIPTOR as soon as it enumerates, so anything we put there would=0A=
be made up. The speed is real: it comes from the device on our port.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/usb/redirect-server.c | 136 ++++++++++++++++++++++++++++++++++++++-=0A=
 hw/usb/trace-events      |   6 ++=0A=
 2 files changed, 141 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/hw/usb/redirect-server.c b/hw/usb/redirect-server.c=0A=
index 5abaf7e01e..5a3b01c337 100644=0A=
--- a/hw/usb/redirect-server.c=0A=
+++ b/hw/usb/redirect-server.c=0A=
@@ -56,6 +56,7 @@=0A=
 #include "qemu/main-loop.h"=0A=
 #include "qemu/module.h"=0A=
 #include "migration/vmstate.h"=0A=
+#include "qemu/cutils.h"=0A=
 #include "hw/core/sysbus.h"=0A=
 #include "hw/usb/usb.h"=0A=
 #include "chardev/char-fe.h"=0A=
@@ -85,17 +86,91 @@ struct USBRedirServer {=0A=
     /* usbredir over the chardev */=0A=
     struct usbredirparser *parser;=0A=
     QEMUBH *chardev_close_bh;=0A=
+    QEMUBH *announce_bh;=0A=
     const uint8_t *read_buf;=0A=
     int read_buf_size;=0A=
     bool in_write;=0A=
     guint watch;=0A=
     bool host_connected;=0A=
+    bool device_announced;=0A=
 };=0A=
 =0A=
+/*=0A=
+ * The device is whatever USBDevice the user plugged into our port with=0A=
+ * "-device <device>,bus=3D<id>.0". NULL until then.=0A=
+ */=0A=
+static USBDevice *usbredir_server_device(USBRedirServer *s)=0A=
+{=0A=
+    return s->port.dev;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Device announcement=0A=
+ */=0A=
+=0A=
+static uint8_t usbredir_server_speed(USBDevice *device)=0A=
+{=0A=
+    switch (device->speed) {=0A=
+    case USB_SPEED_LOW:=0A=
+        return usb_redir_speed_low;=0A=
+    case USB_SPEED_FULL:=0A=
+        return usb_redir_speed_full;=0A=
+    default:=0A=
+        return usb_redir_speed_high;=0A=
+    }=0A=
+}=0A=
+=0A=
+static void usbredir_server_announce_bh(void *opaque)=0A=
+{=0A=
+    USBRedirServer *s =3D opaque;=0A=
+    USBDevice *device =3D usbredir_server_device(s);=0A=
+    struct usb_redir_device_connect_header conn =3D {};=0A=
+=0A=
+    if (!s->host_connected || s->device_announced ||=0A=
+        !device || !device->attached) {=0A=
+        return;=0A=
+    }=0A=
+    s->device_announced =3D true;=0A=
+    conn.speed =3D usbredir_server_speed(device);=0A=
+=0A=
+    usbredirparser_send_device_connect(s->parser, &conn);=0A=
+    usbredirparser_do_write(s->parser);=0A=
+}=0A=
+=0A=
 /*=0A=
  * USB port ops=0A=
  */=0A=
 =0A=
+static void usbredir_server_port_attach(USBPort *port)=0A=
+{=0A=
+    USBRedirServer *s =3D port->opaque;=0A=
+=0A=
+    trace_usbredir_server_attach();=0A=
+=0A=
+    /*=0A=
+     * usb_attach() sets the state to ATTACHED after this returns.=0A=
+     * A device needs DEFAULT state before it can serve a request.=0A=
+     * The BH runs after usb_attach(), so the device stays in DEFAULT.=0A=
+     */=0A=
+    qemu_bh_schedule(s->announce_bh);=0A=
+}=0A=
+=0A=
+static void usbredir_server_port_detach(USBPort *port)=0A=
+{=0A=
+    USBRedirServer *s =3D port->opaque;=0A=
+=0A=
+    trace_usbredir_server_detach(s->device_announced);=0A=
+=0A=
+    qemu_bh_cancel(s->announce_bh);=0A=
+=0A=
+    if (s->host_connected && s->parser && s->device_announced) {=0A=
+        trace_usbredir_server_disconnect();=0A=
+        usbredirparser_send_device_disconnect(s->parser);=0A=
+        usbredirparser_do_write(s->parser);=0A=
+    }=0A=
+    s->device_announced =3D false;=0A=
+}=0A=
+=0A=
 static void usbredir_server_port_child_detach(USBPort *port, USBDevice *ch=
ild)=0A=
 {=0A=
     /* We only export the device on our own port. Nothing to do. */=0A=
@@ -107,6 +182,8 @@ static void usbredir_server_port_wakeup(USBPort *port)=
=0A=
 }=0A=
 =0A=
 static USBPortOps usbredir_server_port_ops =3D {=0A=
+    .attach =3D usbredir_server_port_attach,=0A=
+    .detach =3D usbredir_server_port_detach,=0A=
     .child_detach =3D usbredir_server_port_child_detach,=0A=
     .wakeup =3D usbredir_server_port_wakeup,=0A=
 };=0A=
@@ -211,13 +288,53 @@ static int usbredir_server_write(void *priv, uint8_t =
*data, int count)=0A=
     return ret;=0A=
 }=0A=
 =0A=
-/* The remote host greets us once the socket is up. */=0A=
+/*=0A=
+ * usbredirparser message callbacks=0A=
+ */=0A=
+=0A=
 static void usbredir_server_hello(void *priv,=0A=
                                   struct usb_redir_hello_header *hello)=0A=
 {=0A=
     USBRedirServer *s =3D priv;=0A=
+    char version[sizeof(hello->version) + 1];=0A=
+=0A=
+    pstrcpy(version, sizeof(version), hello->version);=0A=
+    trace_usbredir_server_hello(version);=0A=
 =0A=
     s->host_connected =3D true;=0A=
+    qemu_bh_schedule(s->announce_bh);=0A=
+}=0A=
+=0A=
+static void usbredir_server_reset(void *priv)=0A=
+{=0A=
+    USBRedirServer *s =3D priv;=0A=
+    USBDevice *device =3D usbredir_server_device(s);=0A=
+=0A=
+    trace_usbredir_server_bus_reset(device && device->attached);=0A=
+    usb_device_reset(device);=0A=
+}=0A=
+=0A=
+static void usbredir_server_filter_reject(void *priv)=0A=
+{=0A=
+    trace_usbredir_server_filter_reject();=0A=
+}=0A=
+=0A=
+static void usbredir_server_filter_filter(void *priv,=0A=
+    struct usbredirfilter_rule *rules, int rules_count)=0A=
+{=0A=
+    /* We accept any host. The callback owns the rules, so free them. */=
=0A=
+    free(rules);=0A=
+}=0A=
+=0A=
+static void usbredir_server_device_disconnect_ack(void *priv)=0A=
+{=0A=
+    /* The host saw our device_disconnect. Nothing to do. */=0A=
+}=0A=
+=0A=
+static void usbredir_server_interface_info(void *priv,=0A=
+    struct usb_redir_interface_info_header *hdr)=0A=
+{=0A=
+    /* The host should not send this to a device. Nothing to do. */=0A=
 }=0A=
 =0A=
 /*=0A=
@@ -241,6 +358,14 @@ static void usbredir_server_create_parser(USBRedirServ=
er *s)=0A=
 =0A=
     /* Callbacks for messages the remote host sends to us */=0A=
     s->parser->hello_func =3D usbredir_server_hello;=0A=
+    s->parser->reset_func =3D usbredir_server_reset;=0A=
+=0A=
+    /* The parser calls these directly, so they must not be NULL. */=0A=
+    s->parser->filter_reject_func =3D usbredir_server_filter_reject;=0A=
+    s->parser->filter_filter_func =3D usbredir_server_filter_filter;=0A=
+    s->parser->device_disconnect_ack_func =3D=0A=
+        usbredir_server_device_disconnect_ack;=0A=
+    s->parser->interface_info_func =3D usbredir_server_interface_info;=0A=
 =0A=
     /* Capabilities: 64-bit IDs, connect_device_version, ep_info sizes */=
=0A=
     usbredirparser_caps_set_cap(caps, usb_redir_cap_connect_device_version=
);=0A=
@@ -268,7 +393,9 @@ static void usbredir_server_create_parser(USBRedirServe=
r *s)=0A=
 static void usbredir_server_destroy_parser(USBRedirServer *s)=0A=
 {=0A=
     s->host_connected =3D false;=0A=
+    s->device_announced =3D false;=0A=
 =0A=
+    qemu_bh_cancel(s->announce_bh);=0A=
     g_clear_handle_id(&s->watch, g_source_remove);=0A=
 =0A=
     if (s->parser) {=0A=
@@ -372,6 +499,8 @@ static void usbredir_server_realize(DeviceState *dev, E=
rror **errp)=0A=
 =0A=
     s->chardev_close_bh =3D qemu_bh_new_guarded(usbredir_server_chardev_cl=
ose_bh,=0A=
                                               s, &dev->mem_reentrancy_guar=
d);=0A=
+    s->announce_bh =3D qemu_bh_new_guarded(usbredir_server_announce_bh, s,=
=0A=
+                                         &dev->mem_reentrancy_guard);=0A=
 =0A=
     qemu_chr_fe_set_handlers(&s->cs,=0A=
                              usbredir_server_chardev_can_read,=0A=
@@ -391,6 +520,11 @@ static void usbredir_server_unrealize(DeviceState *dev=
)=0A=
         qemu_bh_delete(s->chardev_close_bh);=0A=
         s->chardev_close_bh =3D NULL;=0A=
     }=0A=
+=0A=
+    if (s->announce_bh) {=0A=
+        qemu_bh_delete(s->announce_bh);=0A=
+        s->announce_bh =3D NULL;=0A=
+    }=0A=
 }=0A=
 =0A=
 static const Property usbredir_server_props[] =3D {=0A=
diff --git a/hw/usb/trace-events b/hw/usb/trace-events=0A=
index 8ba079be7f..0832ebf1a4 100644=0A=
--- a/hw/usb/trace-events=0A=
+++ b/hw/usb/trace-events=0A=
@@ -401,3 +401,9 @@ usbredir_server_chardev_open(void) "chardev opened"=0A=
 usbredir_server_chardev_close(void) "chardev closed"=0A=
 usbredir_server_write_recursion(void) "recursive write, leaving it queued"=
=0A=
 usbredir_server_log(const char *msg) "%s"=0A=
+usbredir_server_hello(const char *version) "peer is %s"=0A=
+usbredir_server_attach(void) "device attached"=0A=
+usbredir_server_detach(bool announced) "device detached, was announced %d"=
=0A=
+usbredir_server_disconnect(void) "device_disconnect sent"=0A=
+usbredir_server_bus_reset(bool attached) "bus reset, attached %d"=0A=
+usbredir_server_filter_reject(void) "host rejected our device"=0A=
-- =0A=
2.43.0=0A=

