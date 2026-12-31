Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0BA606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=l+AQrS9A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SI-0002sZ-Hz; Wed, 30 Dec 2026 20:59:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S2-0002mx-VV; Wed, 30 Dec 2026 20:59:35 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Rz-0006IE-8W; Wed, 30 Dec 2026 20:59:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IkQl0p2oFqYTl0YmAII4EebKqDOAnx1mHZSXI6f2tQ5sGabvTEGS/2A+n5OGUurwmhoRfRiwU25nm1fOmvz8v1SMRRJon4Uxup0LMVl1Sm0Pwaa74n4GvWmrkJayin9lF8Wvgm9EXoBB+Dv2eJcFyIsQaGoEozcbGW/tHM3LV/1XHRIKbMl7dpJQA0gIzxe23nKJOGgFxRKcLX58BvIJ8mr4xHVK7aVVhesOuEeTcIszq0nbmCJHJy9AaWPlzeQcjfu/b2tezV/pY/KbcvJTIzg5TeV5mwureRGe+us/MQuUNDw3yIS+NmyCzFsGiQ8kKraqA2WQ2UDzEgfJfnNIlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BK2fxsuZYB/UipE3nLNApoG4+noPNlaSVIWnceVqeoo=;
 b=P2uEbTCCpSYqnAVSw2/NPgmsYJZeshgXyrH9n8m/su7OxFnPaVP9o4RCfVy5LBXGbC3sr+8xcPRWmD5Yk9uwcTULYfNAEiGNEgo9moSwn4r9vZc5G9QM+P/oVLAA8l/yMHMJn8uNChlDf45FsyB98tYicyATda+4GrjQ5JU8YJFQeqQOjOdVbkKxvGmYoKQgVP3yBmenoUSyHO40bAvIXbnIEcczAhAEwlP4PozRCTgYhYF7EYGrxOlgsMdW3TvqN8oDV9XExLRPaHPjEGihC4SXPQzu5UiHrWi51FWzGABQRwilA6UywtCfPjCKKubGe0WeyroKQIuOAK+9zU36Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BK2fxsuZYB/UipE3nLNApoG4+noPNlaSVIWnceVqeoo=;
 b=l+AQrS9ARrKf8tkpu9p/ez3AYnSS0mDKEbvD7c7lj2O7SHVj+qA/HCAlXRqJ2tIx7elvURbs3Zi/WUlTIu1cfFx/CUoEUrRYuSNOGqOpUqMWJ4GwjLbFwVdDA9C+Xb4cDgqg6HlWuRuhvvJnCDgdCx9qaKf9rC2jpDVwf39RrfmX2Gm2tnddUWNuGbFkcaJ1yJV3fi6sd6cR4EgGTfp9WUu1K5yV9viW2LV7NIqQGKYnPO8Pd5kWbD5QDxAZIDFKPPRlvGua1QFIRQWNsFq3Vmtj7qCMK0ZqWLA7qH790eGasOkesUdiYeqSLmnG82BLjrBnaNyO0170Ucm0Z09/uQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KUXPR06MB8511.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:19 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:19 +0000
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
Subject: [PATCH v10 04/19] hw/usb/hcd-uhci: Add an auto-hub property and leave
 it off
Thread-Topic: [PATCH v10 04/19] hw/usb/hcd-uhci: Add an auto-hub property and
 leave it off
Thread-Index: AQHdmMqM16jUrca8RUOW22SwMg2TQQ==
Date: Thu, 31 Dec 2026 01:59:19 +0000
Message-ID: <20261231015913.1659458-5-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KUXPR06MB8511:EE_
x-ms-publictraffictype: Email
client-request-id: 08aae8a8-3548-4fb5-86cb-8777087a1cb9
request-id: 9b67b030-ef41-4e1e-a97a-08df66e1aead
x-ms-office365-filtering-correlation-id: 9b67b030-ef41-4e1e-a97a-08df66e1aead
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|7416014|261223233116899003|366016|1800799024|56012099006|38070700021|921020|18002099003|22082099003|261021121427099003|261022113327099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: 3bBKr1zGk8m1qA5ZPUkzsOGzZHn/wfJq5A3NURoCwYGArnJHHSqU+dtm8lPJKAm72BIlrcx6I3efz9vMNda+in0fnZkA5EhA4VOKt7X5A8Qtp2TzZc0dLRpiWixbI0ADvjkZO+GKUE14ZVW/khJUnwk0NvYg4yLXAbrvWTZ1nUyTdMJu2zoW7P8sjy1sI8pWVZi4sGr4byQTdsGPuJ1aggeWlvVJTvQNagg9sOl/OW3lB+EOEU/rGM2nJWupOicwU/P6n4/9FyL4Tq6d2FuifCyZMvGWPYmi+f41+ap5e5HKenld1EwLzN7NDGoVn+msyA+Sbaf7V511HGDB70hri82eRaEcBrB3ybkghzzSGFVX6N3Z/w85n//CDgPPm92v1PFyml4NMnEiqbjtIQqCnEgKXHd5Y3xZt0jF22JzPKMw3+g4d5c2ApN5sJRygx3xMoEUzhZi5AZz6EGdds4/pL4s7bcOBZ/oVn++elU5eYyWs/S81+jTTRZgPz0akW+aVaTAIJibJL7iPtrvWULKh19xUdpAO/hO3TYcl7f6a2fN5Yp/G0i6jJWTTaXInAmMh5Q5wCNq9d6DKmPOzIg4hC+lWS+8I4bS1D40LPbVO829htbb9xiCkyL3vSpC9/In4qZXAn/EFwIX2IWvCK8qdq04VWqVm6S/LhKrpz2E3nawhf0A72XRKiLJFtinZY/mEuGEbWDzH0e2XhTjja9LpbAyvRBPyOZ3F15WdQ1FNKCGaBheiSrbV+PU/LYjgXrg
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(7416014)(261223233116899003)(366016)(1800799024)(56012099006)(38070700021)(921020)(18002099003)(22082099003)(261021121427099003)(261022113327099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?lKgrcY6dRlA9g8UjmwNwJyzEMs3yNNyPWZOYyyk4t2e+5Xscv7FQEGiJNg?=
 =?iso-8859-1?Q?T9X/rRAKQ1czHTmSsvb+MCqIherfoM3ggrxxNb1HdsbMF7Y6cDBbwZbrSl?=
 =?iso-8859-1?Q?8auOYUPxBoDaMXL2aJCxfwsTLBe9u1/GRsGScQFlexEAUJwN+xLckcR2Uz?=
 =?iso-8859-1?Q?qQHOWSJ1mbIc812oBP18bDl+9Gw8NHxT06G66Z0oPOtc8P/72WCmkxjmLj?=
 =?iso-8859-1?Q?Y6ZRapJc4J7Ip6w8h6M6u0GwLjwGaD7aCOeEi1WiNqd+VY4xulKBSduh9Q?=
 =?iso-8859-1?Q?NSTX9Eyw3n98Kzuh93rlmgpJZvYH9OVZUxCaPuqdESPUwOzdAHCGUOcPy2?=
 =?iso-8859-1?Q?UmQAty27aC+JsELJ+OriRPRahUv6G5Vic2waXNqEaAc6d+Z519KHOwg8RY?=
 =?iso-8859-1?Q?mvSdhWitBLG6W7tTFdP+Lpu/hh3/xfLzq282fn+9CAons2hr+m5z9TcoVD?=
 =?iso-8859-1?Q?H+gJwDfDbmKLLwe8FzMvMYIms0y0v7A+u3PKR7xtzcerBBavGFQFvtQPXm?=
 =?iso-8859-1?Q?eXcqGRnxZr0C065BZX3dn/L660zdCVZBoPLyirhALG+JrUzqWzrtYs2w7k?=
 =?iso-8859-1?Q?H7l/q32afkbrodRf+B0N3t0BjNjGuP5PP+xJj6seRcdBUDe8UIw242OL3V?=
 =?iso-8859-1?Q?VGimn0YV6LCd13UcpbxA7sWUfOxdwjDNRU2Duu9fDkdfp3mc2rwQF5etoz?=
 =?iso-8859-1?Q?HBrfFvHFD6XbmN5hXELwyJFaAg5yj0EyiUXBuCHLpDjb1nyT8fm8zT/0M8?=
 =?iso-8859-1?Q?UDfhJEW7t621RDINTC4RrDpfK+H1Pv0vadaLVnKP1aRByn+O+AcjuW3ABK?=
 =?iso-8859-1?Q?0MS9aJYB0i4e49YcQbq+Ew104/v5alETqc96BpXStUw0oj8cNg/O5IOYVm?=
 =?iso-8859-1?Q?3yYlf4e5AuPwwCz+92O0eo6bt4DEQdm1PkM9Dw1fyWUJtG2QhQi2Llmf5b?=
 =?iso-8859-1?Q?f6zXVMPtInnAX4Mt84KvxV8p91U0osbq8H8Kg4y9AsjMJR39yRgpI1SGIL?=
 =?iso-8859-1?Q?uKH8SiVq17AFI2SVany7N+CORR/dRzqhOZcZhQrK3EWxrKDT4fSO1MDiNY?=
 =?iso-8859-1?Q?0l0uKPH0Au0TGZqL9BE17OqiZJtXX/fiWekhJHntQAk7INsEwav247Wmkh?=
 =?iso-8859-1?Q?e4KCHzk9jiITjA52RZkOukSuacI5s9l2Y+7lO4L5vZ3/e/pBrxrMcKmWnA?=
 =?iso-8859-1?Q?xFtYqbpN0IWDND+dd/BVltUAhCCpAu+hiIBBdWpeC57HdjscvWSAF37dDb?=
 =?iso-8859-1?Q?EUA/JnpqpsGDi0EBNPjTLwyg2zmk8Nps9cBdAjHhtqsMAx0ojSHyicbeGL?=
 =?iso-8859-1?Q?2XnTXKjO3wwwYklhcQfWN8nPYPav39GTn6MmQxkG1lV95W1aDXMKLP5J7a?=
 =?iso-8859-1?Q?e6Mpwy/JTX7wOVLBDAOloNNVC2GyR3mF32wQYYKP5eM8k7CZlbq+ZAOj7H?=
 =?iso-8859-1?Q?Nn0gmE/Z3+lvLn50lNleYCu57wINUU2ifH31ckYnGegXsiGSF/NVO9AxpT?=
 =?iso-8859-1?Q?Ak9f/R1amxtx+y4XZVK7b2DA49ci+5+P9hHOxYAj1hBFgv4p2m9geF16jW?=
 =?iso-8859-1?Q?nlYjosktnUrxd5e5ktvfQ6WQ1L/gsfi12PEi0ZG/veIt97KSPVvIQicOQ8?=
 =?iso-8859-1?Q?GNB0lFdPm66KJPe7rlg33XY1yi44QtBdJSxnlq+ootQ07pGhMozmvRRtOP?=
 =?iso-8859-1?Q?OydfmFvx2dV0AT38bkctIxhATgJqeJqD+z99MIMJprDqkbafXaGO0Gc27E?=
 =?iso-8859-1?Q?lhmX/Om3naaBA7R1KO1/mLdJEPN7+XGopo2KJCkv2+YCA4ZEfLj1cWNM8l?=
 =?iso-8859-1?Q?oajbV+14ew=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: LF3T26mgdz8cZZsMzRWmxnByk/0bU6ZHUq7DVv9XUNdaWJiSrbtmdNxUQux2Cs40QhG1jOAeOJExFzOn9EeEoDN7G2TEfwNH6SzmTzSrSTtcdF7dT+e7aDXuKVH7eglxgSXo4gYbMHXQBT24p7N+mEpnC2Uxg9Jm6O3I2nCGSWCJ8VqsVZxYjp8HEAP7GYeY7YgGxJAiObDPbRg40tZkIl4mqfKu0m6SBb2zDR0JOwfZJAPlfzByiXN1vT76C5eLD/rNrQI+cO3aYtJE4vEFbnjSuVkhJo5MCSj1z1WoNLAd4tMtDeFnpMs/MSR8HQ4g36bPzdjwl1O8C6Jizt0slA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b67b030-ef41-4e1e-a97a-08df66e1aead
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:19.3458 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gs/f69Cw8v6lsniyvMR5M8UIGXjSs0hl9abA1g14kNA2lgap6Qr91Rfx4OVDc6XivkRKZLPqciwM6hTDQfhKQB+uj7dLxFz+wk+VkwTlX2c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB8511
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

Add auto-hub and leave it off. hw_compat_11_2 turns it on, so an older=0A=
machine type keeps the hub it has today and a guest saved by an older=0A=
QEMU still loads.=0A=
=0A=
A companion UHCI adds its ports to the EHCI bus instead of making one,=0A=
so there the EHCI property decides. Both property lists still define=0A=
auto-hub, because hw_compat_11_2 names pci-uhci-usb, and QEMU stops=0A=
when a global names a property the device does not have.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
---=0A=
 hw/usb/hcd-uhci.h | 1 +=0A=
 hw/core/machine.c | 1 +=0A=
 hw/usb/hcd-uhci.c | 3 +++=0A=
 3 files changed, 5 insertions(+)=0A=
=0A=
diff --git a/hw/usb/hcd-uhci.h b/hw/usb/hcd-uhci.h=0A=
index 3154837f1d..06433ce3de 100644=0A=
--- a/hw/usb/hcd-uhci.h=0A=
+++ b/hw/usb/hcd-uhci.h=0A=
@@ -72,6 +72,7 @@ typedef struct UHCIState {=0A=
     char *masterbus;=0A=
     uint32_t firstport;=0A=
     uint32_t maxframes;=0A=
+    bool auto_hub;=0A=
 } UHCIState;=0A=
 =0A=
 #define TYPE_UHCI "pci-uhci-usb"=0A=
diff --git a/hw/core/machine.c b/hw/core/machine.c=0A=
index f9cf5a2b49..cc716b7003 100644=0A=
--- a/hw/core/machine.c=0A=
+++ b/hw/core/machine.c=0A=
@@ -45,6 +45,7 @@ GlobalProperty hw_compat_11_2[] =3D {=0A=
     { "base-xhci", "auto-hub", "on" },=0A=
     { "sysbus-ehci-usb", "auto-hub", "on" },=0A=
     { "pci-ehci-usb", "auto-hub", "on" },=0A=
+    { "pci-uhci-usb", "auto-hub", "on" },=0A=
 };=0A=
 const size_t hw_compat_11_2_len =3D G_N_ELEMENTS(hw_compat_11_2);=0A=
 =0A=
diff --git a/hw/usb/hcd-uhci.c b/hw/usb/hcd-uhci.c=0A=
index cfeeee821e..f7be5dd10a 100644=0A=
--- a/hw/usb/hcd-uhci.c=0A=
+++ b/hw/usb/hcd-uhci.c=0A=
@@ -1211,6 +1211,7 @@ void usb_uhci_common_realize(PCIDevice *dev, Error **=
errp)=0A=
         }=0A=
     } else {=0A=
         usb_bus_new(&s->bus, sizeof(s->bus), &uhci_bus_ops, DEVICE(dev));=
=0A=
+        s->bus.auto_hub =3D s->auto_hub;=0A=
         for (i =3D 0; i < UHCI_PORTS; i++) {=0A=
             usb_register_port(&s->bus, &s->ports[i].port, s, i, &uhci_port=
_ops,=0A=
                               USB_SPEED_MASK_LOW | USB_SPEED_MASK_FULL);=
=0A=
@@ -1258,10 +1259,12 @@ static const Property uhci_properties_companion[] =
=3D {=0A=
     DEFINE_PROP_UINT32("firstport", UHCIState, firstport, 0),=0A=
     DEFINE_PROP_UINT32("bandwidth", UHCIState, frame_bandwidth, 1280),=0A=
     DEFINE_PROP_UINT32("maxframes", UHCIState, maxframes, 128),=0A=
+    DEFINE_PROP_BOOL("auto-hub", UHCIState, auto_hub, false),=0A=
 };=0A=
 static const Property uhci_properties_standalone[] =3D {=0A=
     DEFINE_PROP_UINT32("bandwidth", UHCIState, frame_bandwidth, 1280),=0A=
     DEFINE_PROP_UINT32("maxframes", UHCIState, maxframes, 128),=0A=
+    DEFINE_PROP_BOOL("auto-hub", UHCIState, auto_hub, false),=0A=
 };=0A=
 =0A=
 static void uhci_reset_hold(Object *obj, ResetType type)=0A=
-- =0A=
2.43.0=0A=

