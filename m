Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802FB606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=CXtTdYHB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SD-0002qd-0f; Wed, 30 Dec 2026 20:59:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S2-0002my-Vc; Wed, 30 Dec 2026 20:59:35 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Rz-0006dL-5t; Wed, 30 Dec 2026 20:59:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQHkUOQmE4XC9Z/op6gm+KBjfPcyrVnNzXR8dOEVS/4EmJiezNLS673Aoei/bMu7SInqmoq3SKlXlF9UCUlFQnRx8T+A+3+bqVmh/eYXcy1vDnvRbmdnodHF7U1kF5dWcf4NAedIzJvXMVgndRtSUWqwS1bEl0H3+oPS8y7g/fT2QR7G/Rj84tUeOoarvXgouwuFwzkvCXdZ8oaMH/qK5V4xxX/IWAV8BDRfCBP5M94WpD9HHp3e69Bbm1Qa6TqYpzMeCAYDY+a73gZPaQ8J+MOsei+IZrYhfxe3G9995rjuJkhQOT9myXuKh+opRvMCkBU6ZkuPNO43QNailAszMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ONm8m8djGrujZkAbEcoDyh2ZRlyga08X+ekV2itlwL4=;
 b=l6eDzFS9CbTPa3rPRmlbTS57BSetxjEq/nTGr4QJhtzpHdmELc9xd16p0DHCyhvsap5e84XHEKb/qZZGaivXZSXpAwcV/L53SFXTgVPUfQOQ4J7Q2sZVat22lxAl/L/yeAN6dPikIkBnmh1B++SUmjosId1uu2nhE8nBaw5ejsyVsTTaCzk2LDHUGK6uQ6uEWPilRDyRqJKm5Tu/9OLVuDthwALoVriakOpUk9RDWSs9BEaovO3IdplwIAxW2HX3lAJ8uLJHVumoE29fK0eEo7cHhMXprYPvYty7LYVDNnlN3Ivi08lDwdtufKq4CDqZNH8+nS3H68m+F+Tti1O2ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ONm8m8djGrujZkAbEcoDyh2ZRlyga08X+ekV2itlwL4=;
 b=CXtTdYHBpYCVn0OQI2syTfRrAMXBvct1DmIVB0MciPjP/aNXXHDiagexR6nWltUMgP1RXLGfZonoQsLx7Kq/5P12TbqqM12gymIQYrq+IX9Kod7Ahn1yGTodNeuETt993i5I9y0MBbfk0F47hRkn+lbrDsJBUAXIaq07doODu+9X2CufZixkPhMdlbzCwhyh3n8ra0FuijgSCNkKlWbjS1x6rvBxb0nWYq9my6kbE+7WLCggsH5Va5wUkXJxTTdBbgCtIeuarNi/OyGB8iC8RsKC61pE8RL4DXGPYdL0wfVPr5WUP0R4NtMZ0Dbzb7vPoeZVy/YUDsDlc9eQdhEm8A==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TY2PPFD3DE53D05.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:22 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:22 +0000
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
Subject: [PATCH v10 06/19] hw/usb/hcd-dwc2: Add an auto-hub property and leave
 it off
Thread-Topic: [PATCH v10 06/19] hw/usb/hcd-dwc2: Add an auto-hub property and
 leave it off
Thread-Index: AQHdmMqNnWI5dyx5jUqhw4Y6k7NLsg==
Date: Thu, 31 Dec 2026 01:59:22 +0000
Message-ID: <20261231015913.1659458-7-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TY2PPFD3DE53D05:EE_
x-ms-publictraffictype: Email
client-request-id: 30b85241-a3d8-4c74-9a37-0f278a264646
request-id: 8d30f432-1e51-4b3f-e80a-08df66e1b04a
x-ms-office365-filtering-correlation-id: 8d30f432-1e51-4b3f-e80a-08df66e1b04a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|7416014|376014|23010399003|366016|1800799024|56012099006|38070700021|921020|18002099003|22082099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: Gv8aAaV5Y0UcDXtL+kc/DxKgKryggSODC2fs7rH640UDNbFZHPr+qVmJX+zBmGXbxkKbfAYdj+5F1JyT1NB4mx02w7RjtLPCUx+P4C0uHHQaKMExrOTnqwI83K5RaMQgY/FiCECNUFoyRFac/ECF3I+EjyFX9lBrkkt+A+2b4op8SLhn8N4DoW3+Y+NatwENwxitABGNQ8DxHo1Qgd6LxikoniLs6FCxvMiDvVSOnk/AgVpZUxqcEKeBTE5tR56444a1i5aI64gNE2VlsSjYPpmb4XeqIeT+8S1n9iMZQJdDbdrozl9i/Za7cIiPEx9btYz8uw6YynmuB80kxGNXwGBJMhS0Bu1Wmwf9j/UBbQimxBDaWdQwqyf8fdmxH+RdsLU+dgSNwiB6om63FFhhwtqanxmzjFNt1JNG66IGir5D+AcaoOG5z/LPhlYIN0IT7P9LLOI+mxC6xs9vOka7B/YccSj6Kmrcp39EORF/qz8YUu45cZ9qwtvOFdg2wx2fWdERHWdCO+SnRF5Y5Gb2Af6rJMIeVWvJQfbJ7RzIFbZAILfpEw/+blfVu3xclkOj9QYVcK9SBUJanfxZ5xs6oejkHcdN1m3GfoTS+izkH6X1IZF660/wTPdqjjyWxzLXrrAU8kesKmz8YPbWCiJpmPm8YPNQhlMTdh4gP8hDv0WhZO8HDuuMGgA0Yhh6GwcVraR8P3+Jhsu3lbar2m1IALpSKXnBK3vKdeoBD/hwgecY1wXPGxFfS1vLqH1FVjf1
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(38070700021)(921020)(18002099003)(22082099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?lIf97dDvNFZquC/WLMzWSa/HijMu7Ke2bEnzRGyHHn5r19yNVzXtXu+4//?=
 =?iso-8859-1?Q?Xt+WQ+sNygPaudGxvQoYuWza0Y6SFTxp1E2j/O7VJ9ZbcVBcs5zB0LrxZF?=
 =?iso-8859-1?Q?JqgzfGbKC1HJnDkZwq+v9HJTXSgaah032A84d/vdHj2Vx+iS1JPgp4RtPZ?=
 =?iso-8859-1?Q?Jt4Dxsyv50cgjufMX+nwBf46vimtEdX9WNGAE03xF5F0ZAse1VqbQo/evj?=
 =?iso-8859-1?Q?NV7CxtskJZAGvSDEapxCVWh98+HdhZGov4RNHd6KEmvXTMlZeLVEzMPXCg?=
 =?iso-8859-1?Q?c6Fb4yHglHz1hebZcuj6tCisvOZV0+eldFkhz4p3q3wu+3EwCNpWdfow5m?=
 =?iso-8859-1?Q?88kgwRxqTyWUXmVRCO1nUth/xCd6M2MDaxj50tjL4ZkQ5FhTYF46s3RR9C?=
 =?iso-8859-1?Q?uWVGfNNHtDPe9EyCsz5GX2kO7pXzp20mAYVq/TxTPdCS6BAbkCf3nXB1Ug?=
 =?iso-8859-1?Q?ut5xhW39RNN+XJrUt+LS7nusiVa+1AxvYoG87F3y07IbdRoFi/d31lqbX7?=
 =?iso-8859-1?Q?VKwa/hnqbQxj5eueoP9hfUqIfqZu1yzO07yMx+vclUQGIbwxIZ9XzjhFcn?=
 =?iso-8859-1?Q?YlyORBA+yVnMl4081qbOms6ODESx8iUPdVr4mf10D264opqqilys0XxSca?=
 =?iso-8859-1?Q?ocXN8keV7jEELU6U6KIRVUIuue0F1ZZ3iJOV5vFDaWYpB0aOtkNII/HG03?=
 =?iso-8859-1?Q?CihJST/I+5DqPuTVkmuWS/dDOdgvQ4xvyTIv3+0pdwewH0qLl57Oqe+ylA?=
 =?iso-8859-1?Q?C2KwY3UFV5fU7c18JfqMZTDRoWPNt6TW67d19X2aAJOTj4VhFOox6n3U1B?=
 =?iso-8859-1?Q?/Btz8ogi7pv4W5vifa0CTHSpJSHcWPSPW89rJZqPW8DpqU/QGGcuRBuP9K?=
 =?iso-8859-1?Q?5y09abFH6dMDoohRJ8sQb17YFhM9VIxw/S+UDJtyq5slMmAeEW5meTO3Fq?=
 =?iso-8859-1?Q?sGJZctmHpqHNNAMgGqXxwfNgIRQu33GS9JI0b18WBQrGo18WkXfRFIYYZo?=
 =?iso-8859-1?Q?Dh8O+0Hgdpom2Cd1+YlIQceVh0Kiv182zvLpGImTOP4zVCRZX5pqEbcNny?=
 =?iso-8859-1?Q?nRaj/ThcVs1NKfBYKWNbCx+YkgnuGrRJkEx8LAIuKfftCFVVrP8eM1+Kli?=
 =?iso-8859-1?Q?WbTEjdAkPdpFqOw85o6s/zOr71zg3pUQJJxIv0tC4/L6lMKoO0F6RyxCB0?=
 =?iso-8859-1?Q?ZOYRyS3S+VZ8yEgf1F0yS63+Zg0+O231Gchch3RlScGDQADh8lNRPLeiPL?=
 =?iso-8859-1?Q?E9+GDqvRPygyDe4iOT3aOIkhF9ydwQvGVWdhzSMQ/BM5u4yEc3zo+7xhox?=
 =?iso-8859-1?Q?4LqzUBF4NbNaNNd/Qj01hN3gAjn1x1oCXKh+POWXiO9W4TrVdriKTcsbES?=
 =?iso-8859-1?Q?W8rH2VV6nmF0QOdWTAZDEEhe6B4Oah46RCA3qG0VWmc7G2UrbTCOQm8awZ?=
 =?iso-8859-1?Q?pNd4F7b3Obdqg6cZLfNDEKRh+JyBitiUldu8NsPXiHyuflxekKs3HlgBJq?=
 =?iso-8859-1?Q?TgIWrM6FjTkETzryVreky4573AXUr/e+uAr3ev2ITnmp8796EXtxjXh+W4?=
 =?iso-8859-1?Q?W3azCq/2V1rJ2s8RchpUBZ87RUO9O2SLlbv8FikO+FAthWa6lOTtc8EGMw?=
 =?iso-8859-1?Q?XuhHdquoq8Tvdpf9cs0gprcJpR0pzV9TfSUDRTpQYPJwRbAFYA/qbsT+Gy?=
 =?iso-8859-1?Q?Kp5Gu2sF4Yx84/1PWnLFBZCLRnvsuOsFJAvHKfmnJExHFVFYfMgHZ6nEl0?=
 =?iso-8859-1?Q?2OaccTo4gdtmFHOy4qe8FlfPB4ICvhrv7SRE/BiH9VcAH30FiU3ihMGK51?=
 =?iso-8859-1?Q?nFK0XBF5bQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: drd8MjkJqPf+dbbJ+Jt9bQKEvt54R80wsWKFZxyfvX1/uVhVMTmBYlKJxthRE52sa9b83Kpwlbb3x4nfoLTMuPob7rp4T3j7RGTKkl58ak/6aHLYm1gkWBHlxHjHFPdQBezVXfp4sdwr0YV0Vb+yVhdrYlVmwZGLv4zJMKL9mSkl57enlg8b3TY/Ry3UzmSdHM26/4WFcrDNrV7V8Wv8ojU+7PBcwLUORIo7PCd1PxlYYGFya9VzXXxXbIbxpy5ZyfcqA3iGGo0xcrB6JPcDbMLGQXIf0FBG3w8TrWNjrRITb7JNnjlqj5Rly3McW/7vfFfIfB8TMjFWLBG1tCvDng==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d30f432-1e51-4b3f-e80a-08df66e1b04a
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:22.1215 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xdyu1Pi1T1dzzPsKuyNTTgxwzeEtbH9thMsc8uU+ib8dbFMnqzBiTAbF7O1fOOk7BGcXkRSjFbUok9rxiK+NxU9giGPK9RoHH6eitZUJRbI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPFD3DE53D05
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

dwc2 has one root port and runs at full speed, so a second device only=0A=
fits behind the hub.=0A=
=0A=
Add auto-hub and leave it off. raspi has no versioned machine type, so=0A=
compat cannot reach it. bcm2835_peripherals turns the property on, and=0A=
raspi keeps the hub it has today.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
Reviewed-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Tested-by: Junjie Cao <junjie.cao@linux.dev>=0A=
---=0A=
 hw/usb/hcd-dwc2.h            | 1 +=0A=
 hw/arm/bcm2835_peripherals.c | 1 +=0A=
 hw/usb/hcd-dwc2.c            | 2 ++=0A=
 3 files changed, 4 insertions(+)=0A=
=0A=
diff --git a/hw/usb/hcd-dwc2.h b/hw/usb/hcd-dwc2.h=0A=
index 68877661ca..be06f0b0e7 100644=0A=
--- a/hw/usb/hcd-dwc2.h=0A=
+++ b/hw/usb/hcd-dwc2.h=0A=
@@ -167,6 +167,7 @@ struct DWC2State {=0A=
     uint16_t fi;=0A=
     uint16_t next_chan;=0A=
     bool working;=0A=
+    bool auto_hub;=0A=
     USBPort uport;=0A=
     DWC2Packet packet[DWC2_NB_CHAN];                   /* one packet per c=
han */=0A=
     uint8_t usb_buf[DWC2_NB_CHAN][DWC2_MAX_XFER_SIZE]; /* one buffer per c=
han */=0A=
diff --git a/hw/arm/bcm2835_peripherals.c b/hw/arm/bcm2835_peripherals.c=0A=
index 5ab2bac4b1..3d3953af7b 100644=0A=
--- a/hw/arm/bcm2835_peripherals.c=0A=
+++ b/hw/arm/bcm2835_peripherals.c=0A=
@@ -160,6 +160,7 @@ static void raspi_peripherals_base_init(Object *obj)=0A=
 =0A=
     /* DWC2 */=0A=
     object_initialize_child(obj, "dwc2", &s->dwc2, TYPE_DWC2_USB);=0A=
+    qdev_prop_set_bit(DEVICE(&s->dwc2), "auto-hub", true);=0A=
 =0A=
     /* CPRMAN clock manager */=0A=
     object_initialize_child(obj, "cprman", &s->cprman, TYPE_BCM2835_CPRMAN=
);=0A=
diff --git a/hw/usb/hcd-dwc2.c b/hw/usb/hcd-dwc2.c=0A=
index cd3b61158d..14211e6413 100644=0A=
--- a/hw/usb/hcd-dwc2.c=0A=
+++ b/hw/usb/hcd-dwc2.c=0A=
@@ -1354,6 +1354,7 @@ static void dwc2_realize(DeviceState *dev, Error **er=
rp)=0A=
     address_space_init(&s->dma_as, s->dma_mr, "dwc2");=0A=
 =0A=
     usb_bus_new(&s->bus, sizeof(s->bus), &dwc2_bus_ops, dev);=0A=
+    s->bus.auto_hub =3D s->auto_hub;=0A=
     usb_register_port(&s->bus, &s->uport, s, 0, &dwc2_port_ops,=0A=
                       USB_SPEED_MASK_LOW | USB_SPEED_MASK_FULL |=0A=
                       (s->usb_version =3D=3D 2 ? USB_SPEED_MASK_HIGH : 0))=
;=0A=
@@ -1450,6 +1451,7 @@ const VMStateDescription vmstate_dwc2_state =3D {=0A=
 =0A=
 static const Property dwc2_usb_properties[] =3D {=0A=
     DEFINE_PROP_UINT32("usb_version", DWC2State, usb_version, 2),=0A=
+    DEFINE_PROP_BOOL("auto-hub", DWC2State, auto_hub, false),=0A=
 };=0A=
 =0A=
 static void dwc2_class_init(ObjectClass *klass, const void *data)=0A=
-- =0A=
2.43.0=0A=

