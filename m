Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93061606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=PEZJuEJZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SJ-0002su-KN; Wed, 30 Dec 2026 20:59:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S3-0002mz-8T; Wed, 30 Dec 2026 20:59:37 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Rz-0006Jd-UK; Wed, 30 Dec 2026 20:59:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Us5XBAzVkIm/v2IKcQissafvxjEWM562rumnxoLvQHEZm3VReQbPBTlqoWZTouvAPgynH2BttCL09TenUeez7Tk8K4auUs5fKeU7fVRbh5S72dMas1UptsUoYxGxsGvFkq3BtiQ3fc1Y6dIL46m8ONDlYUbnVmfQefO87ei0q5TL+A21uL0ztszfZZbENq37b5rlRRCS+6z1Tsn9bsX04qbDBHDDyhpjb8SBqGEn5ZY8vJu81+wJSqMyzJoqEvGHp5zSnj8ZjVqijq1zMCq4g74kF7gfe+chD1B9gE6JeMVUGfwJyIzwxH5O1aItmHeuWTfyNaCj85Nlf7ziXxNL4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xVb5mUPutwGNHe7wStuuRt40oaGKF2kLCIjiKFmDF7Y=;
 b=m8twJDYed2py8YZt0ayYebShju2zT22AgYp5LcP0Tl/kP4QV10AYfRsb3GDUFCtfnngBaKOIUMeq7uyyRwMX45aOfYXYvhQkzfid+7ykZrmantt0MpX2ZVtN7nmF4BLNlaoPSu1fkFuTKbwInaHlGUYvKRRFabcIHSCE1xRFPJDw+5PsluZNkcKKOmaTujRDHHC8e2PtJQ8K3EWNU51RdpajXdvIAD+dFnW2ofd+ss2HPCxVXeA2uyal3clXsZzwR+OOLV482oiCAYHSvgsQ86XjQSfRBee7La+/Y7pMXoyoi7zKSVGZPwMNKNncpKZiYmGVH1LKyIMQz0IomNpoGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xVb5mUPutwGNHe7wStuuRt40oaGKF2kLCIjiKFmDF7Y=;
 b=PEZJuEJZSH+H9vXVuEbdvuPYMQ2C2tBMfp4Zk/QACROuXNk/1T5I892ujoEa2SCp4AjGAfBVLqXT2Cjt6V1QQTzy8j7twApB7a+142f7JifRA0U6TFJ5fD8BY7DfLiKGR9OXlLxyYgV6hOHU61z1rgSpd9lUUa2QxN7HFk6ONMdCljugx3GkbbM4PXKqgovYa8/H+emNESJ9MLli8RFacOUq5di73PglLHlgJhU0/qRFp50olcxHFBGLv8yLLDZDViWvd1N+uuYF3k35cK0iD6rCTEo/MIZH+kPSqMPGch+TCpYGctvzJGFycxbLSYi5PS4c3zPcZRoqBjp5rWhhUg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TY8PR06MB9175.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:18 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:18 +0000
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
Subject: [PATCH v10 03/19] hw/usb/hcd-ehci: Add an auto-hub property and leave
 it off
Thread-Topic: [PATCH v10 03/19] hw/usb/hcd-ehci: Add an auto-hub property and
 leave it off
Thread-Index: AQHdmMqLd4KRLx5md0WGSXQMv0ytiA==
Date: Thu, 31 Dec 2026 01:59:17 +0000
Message-ID: <20261231015913.1659458-4-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TY8PR06MB9175:EE_
x-ms-publictraffictype: Email
client-request-id: 0fe14ea6-2691-46d4-93e8-3a3662fc3824
request-id: 12d57e8a-2e2b-4fe2-ff3b-08df66e1add7
x-ms-office365-filtering-correlation-id: 12d57e8a-2e2b-4fe2-ff3b-08df66e1add7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|7416014|376014|261223233116899003|18002099003|22082099003|921020|38070700021|10067099003|261022113327099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|56012099006;
x-microsoft-antispam-message-info: lngPjNpyO28ooEZTX0KNsuXjWoi1/zbi4+x4RaElgXz+DJwoGt1ca3tMKIccQupue1CaOsBrNIxmME+b4f5NVJlGfK7Q4uCgo0jKk4u7ummrvD2m7uzc487T4og4awrZkEf5dHceJW3u7lxVTe/cLOQNFGivqPui8l+bJLyGYOCgzmYTFxm7wq7QVQEX6K1yqv6Zfwx0RScjEbe0M2wjkmTi9hjTgfpTFh3hvTNLgUsY6lUeao+1OXgoJhnmdtgYdXQqwdtnkPKpPwCXrjsaybJPpbizmmbyRWK37544ZJcNRdKyGMKWlOCA6YyP8/xJvh6WXIgqq0cpD2J+pwqFOcN9gdptFQlf9zS8L395NlMHjcHCZucoCeZw582u6PkREnvBWUHt8WIDy0dMJTCKUfXsRUflDQVyjmeGhfN/m7y4uxoBj3iy6Zwd6iQYtMWFYUmT4HUcr9p81RnsmxDRjGurHnYVz+YAfn0aGfmDSnyU2s6nEfD81a7z8bwF/ZzWZqxsiQPAsWqZ4PeIN7QnNTN7M2C7GdLzU4c57PcTkIR7jJHz76hu2zS0fcmcYSQIDN878Y2YqRlspVmhkIb2wxtedNCFzM/t84PAwbo86mY7at5vCCBWTZLs9i2Jdh4wAQAfIfz1bQNoMmoAQHLVyBPQVZoSHj58vhUti3su6inu1KU0pmRqkohMZHHSUDiEjlQhS+XQvfe0L13mB3l8SZ116arot1WOv3g6U7ABf7c=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(261223233116899003)(18002099003)(22082099003)(921020)(38070700021)(10067099003)(261022113327099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?q0fhobRU5vqYoPXPPpsTenqOc71jz4W/anvPtGXGO41UMbVxt6ufYOo3pN?=
 =?iso-8859-1?Q?LrFN/OOGlg+8G2w8jsZ/5IRyK8usZiTyDjwRSkn6x/tGYh6FkA0g38mERb?=
 =?iso-8859-1?Q?L3jBKgWv8EokSSoECFZ6NxGO/5cWTFH0TWSwEoNd+7tOqRyCM3DQQ1Ibce?=
 =?iso-8859-1?Q?QEKNMPJAovBjahTmudJU0bOXib+C1RsB5Eo+cc9CchPLiavBWs4fy4MEOl?=
 =?iso-8859-1?Q?s1JvSgm6pUHNGZCxvtyejGPWiTly/nhMlFkdKtOH+dctx5BXj56TywrSIu?=
 =?iso-8859-1?Q?9e71mrP4SebUNUeewo/y8/E4hKwdqx6aPUPuSN4XlNOi0c4/Fg1wPLq8Mp?=
 =?iso-8859-1?Q?jAfoQ79QVNdV/V7/YIS+EBKbQpAj3danA5C+5zi3B4b/KrPU5w1rPrhCbe?=
 =?iso-8859-1?Q?9HADNYEUG2fsMcFMEmvbAfQ7xV+yQEUCM3NjfJw2F7GoKt040lqDOm8IhN?=
 =?iso-8859-1?Q?qz4rzvtRNV54RTsxyiVII18HaLCbG3MMXxBNChWhQxYNM+FFIkyCyMIlPY?=
 =?iso-8859-1?Q?2f5Hk1XDIFtAXHak8/PRo5tnV4RsJcfKScyPyYJ+HkcmKrbsZaB+n/8zVD?=
 =?iso-8859-1?Q?Fe24CFwZSfoQ3TZ6YKMKsWCLVQoSsZTD1kRuBjx+n5qyV0qTpGpmu1vzVb?=
 =?iso-8859-1?Q?9imzh/SFQjHyFb65KFRL9iReqQUUMBJw+twh6B88k9YyNRL29xk0nWZ8+j?=
 =?iso-8859-1?Q?F2iboa3NmcvfgbN9aYWQRMF/YzOyXldhR6evmhNyeM73FODgxjS8qHU1hT?=
 =?iso-8859-1?Q?NUpQxUYEkSdAsvwbyKjzZmTrAQqOz03pI0/MiS8KyI1WSrYtrzUfrXN9Xx?=
 =?iso-8859-1?Q?FLoQI2e2RZSgEdPaxGYSOOwtNIebuvOubvfotQBmZ2fT0i45sXW65U1ask?=
 =?iso-8859-1?Q?4OkK0sws+mwzogfgYSB2dzyreVQhKcTma/uODuLTpIJPCFqU7e22Y/mQ1r?=
 =?iso-8859-1?Q?R3SS8vvOvGjKDlfCpd29wCkoeyHHtZ3Y3iPRgSz1Gl0e8fdDZpuO3GlmD4?=
 =?iso-8859-1?Q?yYNMm0pvVzJ84J79G+uN8AvgeY4zI3mA3KKsBuvB9Pg55VpW6sICxqlnyA?=
 =?iso-8859-1?Q?SG0CWvgfn1pEtlbf1lPYauKdWJzWTqwqHYD3whJ9bsRvqeZfBXKaSCWId/?=
 =?iso-8859-1?Q?w4zR5mqPQURHRZWGk4WT8MrtMMU0ivw0oDUPvzmIkdMQfIO8lb+OArrapk?=
 =?iso-8859-1?Q?Iq7EzaleF31+nTjGz5sepJNTl+Upl6TNvhdmnG6Np+DrEBgfwxTaHoGftF?=
 =?iso-8859-1?Q?eiAM+0YGSov3yhlpnc3NdUGmxDkXhvSH7CWMLfvVZaRWjCYVzaP98Uy/6Z?=
 =?iso-8859-1?Q?N3f3TqhqvHrfBvdv72NNtlWwltify1QHJVRl0i9ZfriknLellRTiR+fYh5?=
 =?iso-8859-1?Q?P8hYfh4GsM2qDRQaSJSAqo48m9rfQCXTb5lD8ns3o62WOJAS2B7lf33mk/?=
 =?iso-8859-1?Q?CqLfTq7Nb+jSRtyic4tGPOqfQ+3hYbh2bThB4/ZzZtZewGRS4HQ2uzdLom?=
 =?iso-8859-1?Q?0UoCMrb6ckP2QVVO/qTzDwDfuNDvdum79dDQ6H2VHrBt6V2nHvIasQqn/9?=
 =?iso-8859-1?Q?106txjxh+7Xd5DegBg4DXmvPJUzlRweer5QH4uq7LlAiD1HsuC9sLceam8?=
 =?iso-8859-1?Q?0Ndo5dMQtV5CLUCSmb2860mnChG0OXwealR/GVAoEgClQniW0e/gIllvoj?=
 =?iso-8859-1?Q?Ggx12jgMm0gJzt76QzVxSHI9Myzl/iq7OMiE0eguIWX6qPyW8O/QtPTFAV?=
 =?iso-8859-1?Q?+pjb7xZWsshFTcafCmBr3fgZ92UMYXXoZpVgfsY5HO67bscEDcCSK7Gv6D?=
 =?iso-8859-1?Q?RshgpyfH/w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BXFk9oeTfhlfCDjhIdiR6rCp3AXefUgRBOn9F1RA8wsZmvQCc0gSGHwmfST9ytoS6f03UtxEbWEMZ8tWJYNojlkqlap4OwNgoJQPHsB46npHZsMYN/OUVB28Kc80OeIrMixV1RKIYdl5l9fyzOYEId+g/C9lBlk/28mhWEjpSJhwrdBVQW8y5YjRkxNgs0nte5buGejsheDGiIWdN7KQyFd58bOh87rP9RpewPPIUaKTx2bMukiKiKcbrUQTh5AcCsdQUleMe0KJycGyUJWLPOMJDWlRP7QXT+hk3aNBpYbYJV6kfM2m9mZKA+TCqTNwuaT5WxA35v0Xxs+xScFHwA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12d57e8a-2e2b-4fe2-ff3b-08df66e1add7
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:17.9951 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ggabTRBjdriPv1wtueH2VPh9arcd+P42Vp/MYlL+cKIGAjUiXAXstTkMHlaEHuOVSEEM32Qd2+JL/V9TnxV9NhmmXpGKu7aR94YF+qN5lQg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY8PR06MB9175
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

Add auto-hub and leave it off. hw_compat_11_2 turns it on, so an older=0A=
machine type keeps the hub it has today and a guest saved by an older=0A=
QEMU still loads.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
---=0A=
 hw/usb/hcd-ehci.h | 4 +++-=0A=
 hw/core/machine.c | 2 ++=0A=
 hw/usb/hcd-ehci.c | 1 +=0A=
 3 files changed, 6 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/hw/usb/hcd-ehci.h b/hw/usb/hcd-ehci.h=0A=
index b5ac9c8670..db9db537ff 100644=0A=
--- a/hw/usb/hcd-ehci.h=0A=
+++ b/hw/usb/hcd-ehci.h=0A=
@@ -269,6 +269,7 @@ struct EHCIState {=0A=
     bool migrate_fetch_addr_64bit;=0A=
     bool caps_64bit_addr;=0A=
     uint32_t ctrldssegment_default;=0A=
+    bool auto_hub;=0A=
 =0A=
     /*=0A=
      *  EHCI spec version 1.0 Section 2.3=0A=
@@ -336,7 +337,8 @@ struct EHCIState {=0A=
     DEFINE_PROP_BOOL("caps-64bit-addr", _state, \=0A=
                      ehci.caps_64bit_addr, false), \=0A=
     DEFINE_PROP_UINT32("ctrldssegment-default", _state, \=0A=
-                       ehci.ctrldssegment_default, 0)=0A=
+                       ehci.ctrldssegment_default, 0), \=0A=
+    DEFINE_PROP_BOOL("auto-hub", _state, ehci.auto_hub, false)=0A=
 =0A=
 extern const VMStateDescription vmstate_ehci;=0A=
 =0A=
diff --git a/hw/core/machine.c b/hw/core/machine.c=0A=
index 20387eac63..f9cf5a2b49 100644=0A=
--- a/hw/core/machine.c=0A=
+++ b/hw/core/machine.c=0A=
@@ -43,6 +43,8 @@=0A=
 =0A=
 GlobalProperty hw_compat_11_2[] =3D {=0A=
     { "base-xhci", "auto-hub", "on" },=0A=
+    { "sysbus-ehci-usb", "auto-hub", "on" },=0A=
+    { "pci-ehci-usb", "auto-hub", "on" },=0A=
 };=0A=
 const size_t hw_compat_11_2_len =3D G_N_ELEMENTS(hw_compat_11_2);=0A=
 =0A=
diff --git a/hw/usb/hcd-ehci.c b/hw/usb/hcd-ehci.c=0A=
index f371e567f3..29b85869c3 100644=0A=
--- a/hw/usb/hcd-ehci.c=0A=
+++ b/hw/usb/hcd-ehci.c=0A=
@@ -2636,6 +2636,7 @@ void usb_ehci_realize(EHCIState *s, DeviceState *dev,=
 Error **errp)=0A=
 =0A=
     usb_bus_new(&s->bus, sizeof(s->bus), s->companion_enable ?=0A=
                 &ehci_bus_ops_companion : &ehci_bus_ops_standalone, dev);=
=0A=
+    s->bus.auto_hub =3D s->auto_hub;=0A=
     for (i =3D 0; i < s->portnr; i++) {=0A=
         usb_register_port(&s->bus, &s->ports[i], s, i, &ehci_port_ops,=0A=
                           USB_SPEED_MASK_HIGH);=0A=
-- =0A=
2.43.0=0A=

