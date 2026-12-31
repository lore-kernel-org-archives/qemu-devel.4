Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39C9606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=RJX4oFcT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5St-0003Os-Qb; Wed, 30 Dec 2026 21:00:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SU-000302-KP; Wed, 30 Dec 2026 21:00:04 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SS-0002Rn-2i; Wed, 30 Dec 2026 21:00:01 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NTAB6lCg5VJotEtyN65K/qoA1+NqZS0OgTAxmW2B2z//yTunH05UYqOpcReEEpNpjvw7dhjup2Snu/FHXYSx1p5d1O4GOhvD8VL2PnKUGd+F00crAkd/CSkbZqCVe7IU3F2owvZdIEKbAOYR/W9CQ8Rscx7Osco7ApC/o2dlaCuilgosQMvawhficsXwVod1qS+J8Q+QiX6bW1nnDHe32N9szbjgg31RfS040Ce4dRsGzkX2UksZ0zEWR9VV+MujQDYv6ydEGsIsp5jlES01JDAfV/TcZj4/02VCzGLsQKnbCPWIL/dH+MfakIYKk7YW2KiUFHH8/7skUEKXs9ghYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iCQj0Z4zgt5yQcaYbalQMRxXdK2MhpaN9312ahftqSE=;
 b=PYUeKHY1p+kvvBIVqQibTUOySkBsGDDAjl3BUGwTQAeo3hVl/N/NuC3zJH1vDgMXKGp34IF7UoR+Wpb3L5m2CoLooYNR7QgsN2PTvlOjOQeNiQnQ8D6L0PDTdz88iGy8o6pRjnNyTamcrIhlqm1+x/6YNn5eRpRrByc3BqFC94gqn+62NgOG+/vx2w+kC/2azHi8AZyRepoX6FTWj7+apBkept2TTTK1zb0kisrNPJgIkn7MJSGIULS57VTFKFHVgys+4GPE146NbUSXy5Ag1ni3CrrcHtMQcTj7tb8yzLXOi+nJSy7TORqi8ZHaKtC6Vs2RmCA+DnD0oBl4il4yhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iCQj0Z4zgt5yQcaYbalQMRxXdK2MhpaN9312ahftqSE=;
 b=RJX4oFcTsMWYXyhLPzg+7Booy2aT9yBdeZ753FyvDW7mg8WcAeUWKq86LVYzJ0nQPJ2PKL0IGzNW715VQCPqLzCokIGRorl5XnpHzPaa9NmHbo1aaDaLBlLxeZl94C9mgIu0CULiLvKe8PvtKzZJvcwEZEWv4+ulwy/ycnkiOaf/najF41qtePNLqfo0NZmsMJfMhNSbMhlodaVfYMfV5PB3ew1PW/X0IXk8H0LOesA+vCPZnqdXdXTYEjHVsFlnRFIX98+fEJXWUu3sO7DQwtDcLFboEtkGCdZ48tSP+HHk1DRk2R63b1QN76hXtm4XKM8Y0HfhSkZykviFEXpY3A==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB7003.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:20 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:20 +0000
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
Subject: [PATCH v10 05/19] hw/usb/hcd-ohci: Add an auto-hub property and leave
 it off
Thread-Topic: [PATCH v10 05/19] hw/usb/hcd-ohci: Add an auto-hub property and
 leave it off
Thread-Index: AQHdmMqM3Vh3FnpdJ0eTcpDyuTquBw==
Date: Thu, 31 Dec 2026 01:59:20 +0000
Message-ID: <20261231015913.1659458-6-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB7003:EE_
x-ms-publictraffictype: Email
client-request-id: f7ecea2c-e062-422e-a81b-0744aca9f7d8
request-id: db314346-78dc-4e22-6b92-08df66e1af88
x-ms-office365-filtering-correlation-id: db314346-78dc-4e22-6b92-08df66e1af88
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|1800799024|23010399003|366016|56012099006|38070700021|921020|22082099003|18002099003|261009223027099003|261102123227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: +OqrxIoRxKKaafGBfae/NmcMSlDl1Ae4OeNjw04yvrEHduqyK0yEfOTTHim6InM6/c1F8zX/yanhfsyngsmP58excumTOHKvFDxHsRZ1jOJAuhkJRVGaPspYpxWXm2k/zVr6hIIuT87MIPOaeAEi02fOuU6Y2MqP5nsP687iC1VTmbtw4w7Sfz/xgsd8Rjc0ymk6hnPWxbK3QjtMs/b06Nt7TShJS1tjbLLssHzT8usx/EXAQ0fTbgq+SJnmTpoiOUICR39Qtr5fhS7HhHx/GxBtYKDOP3FuWyz92dcF3vdBCKkRop6WW+3fT6i04YFGtD8PATgZuV2ZtvhNlWR49vfSrhPYeOGN/E5TIKiFeSNEO4HT9Nuauwfp+S/gSGd5xlt5pAQA4NJQypurFK84cIO6+YtXFmoHJ4LMGVh0UTSXbuYIboks82HlnupqTb8OWmXup2rEWYDFyljVdPu7ruxlpayn2rB1g0B5MBGNYV82ogy0wXyDmC5hDvl4jgMHU8yqRQgMRgeLjC9oIZPo7NQTMyHy9Khzf4bsvQTF6TeJOLie6MRh0ep3J4/GlXeiiCunns9F7kuQkJXENZGxvYgkrAZtYxoImw5ygA228tpwzaNHFKTC5wa4NvvntRfX3K4oERs/Z8qK/X34C3WexXQ5/AIJLwAh0SXab14DVX1Zu7lpTTp1PV4VbaoWNiabVifTJbShegzxvJ+7gvhLpa27ViDHPisFqC0y1z62aHgCGxLgYGawca6TSLmaPu7t
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(1800799024)(23010399003)(366016)(56012099006)(38070700021)(921020)(22082099003)(18002099003)(261009223027099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?LA+Acl+YIp8mH2qq/M++uGZr+unZ4pwiEVtvz1WZSRh7wZiTqaZLFtFP0b?=
 =?iso-8859-1?Q?DMRzGJPRFGGNLpXll8NDZctf/sp5/vEDb+i4W1mpLwTRzQv4LMQxkpX7Kc?=
 =?iso-8859-1?Q?z6a3qfwRTyzYfpwicesQAJYxQ3Rv6Y3WRZopGs+1AguheogRaaMi0pABG5?=
 =?iso-8859-1?Q?Rl/AhGxzIfDFm3PPqLoTxu9PB06PFbQDKeV4mFncElOfcUzWplvdKBnm6E?=
 =?iso-8859-1?Q?OjakFt9zzilUtMRZWtGd0Cd1kiIU/hnnXbkTcUdJL2zRIcDCzcVwfU/FYv?=
 =?iso-8859-1?Q?awMRZDk321Hz6FzIBiuHo91rr8GL6P4AXxldq5e9ZiO/zm6OmDOUJxQtoX?=
 =?iso-8859-1?Q?FeA63AbYb02pd/ObjhMqKOB50RNR1DXFMrN6Wz7lpugo/zo/7/imXi07gF?=
 =?iso-8859-1?Q?c+xAYDZw0S4iA9yNtEtOYbZuZmbyIw0tZ9vOy8/Pt0f+ZsviIleZbN+a2M?=
 =?iso-8859-1?Q?IPHkD2kgHCEkHFSh+wOKevhLAZdIb/+LfhLrazMI/oLVpWEF9ZIBc+0et/?=
 =?iso-8859-1?Q?oMqeZCuud/VZ7SHrtFw+gVKKu6PUZNgUYMqXaZpZwTlIQLrULpsmmjdvKN?=
 =?iso-8859-1?Q?TrzzAfu3H4gCaV8kedKQeiGDPCAVXPmI2D9k4RAyqMOnOwjyiCcO0BjJVN?=
 =?iso-8859-1?Q?LJ4n1MoLTMsQ5VLGq+PfwZIU27qGvIczNPEGG7h8FFhABVmL1+KxNm88hE?=
 =?iso-8859-1?Q?cZDPEumhHqWQe0yhNrGE4s1jOs5agxDVmAIutdWF+ifXz3On3zUNXwyQ8y?=
 =?iso-8859-1?Q?kl4BB8E2vxGmDTX1ROUqP6UQLJTQaH5ZTkHa85eBDDeK7BCq7M5ULqeM4T?=
 =?iso-8859-1?Q?2mnBh/ENMzHa5GOOKj4Vqy2nuvO/XutvCuCUNN7Xs4Z9flsT/6hqnDlYtQ?=
 =?iso-8859-1?Q?dHlDUaP4uQXVW117QdQdX5q/X9FPTA3RqjQdekVjJNCWVhCxzWK2EfFQrJ?=
 =?iso-8859-1?Q?P6KaPxVcEGGpC/rEnV1gLBSTIX5SSyWrGgrkbNB/omtjcGB5VEh8hlz48p?=
 =?iso-8859-1?Q?NSRtQhg464UjYaT6t/D9XC7FECwFDKCJdvkUSZa18y+mWc3HM6v7wi56wJ?=
 =?iso-8859-1?Q?vvD2USaY8X/pm0FQzhCeussxEZn8YlTO5IFarIcnTeBX/6zcBH2ZjnvV34?=
 =?iso-8859-1?Q?NNv+Mets5ukj6KoGoIcpMIQls56Gg43tcw69li81keGaviTnllnjQ/HPYn?=
 =?iso-8859-1?Q?uJ3z2GX11ALh+KavRtR8tg38aLWFep6F1ub6ai6ctQfSd7kOcEVPOw0gtg?=
 =?iso-8859-1?Q?Vh4h9I6cBAiPQ+dcJWy0laKiFbUFuVSrKRtKzQsNuUVet0bvS0A5m/+T3X?=
 =?iso-8859-1?Q?RNcv02a1jdNe1okdzy4z6BtHfBzLBFquXOwR3I80JC0iUgwMHqXkUCTkVM?=
 =?iso-8859-1?Q?9CgHh4qsuN+sqvqaoNfwFvzZm7fPsumvhdD1zSwKq3tL1vT4F1lrbaXxYM?=
 =?iso-8859-1?Q?rGf5ZglYnX6ZR5CGXHB0P2uQEVqpcqZRLR7HbfEat1XwptPXPgv/uS75P+?=
 =?iso-8859-1?Q?cygdxps/23AqOXYJcyc57t2qyoMy/L9bjJWoiAPxjvU7F5rI0P608O98K4?=
 =?iso-8859-1?Q?qYMTM6eQ41vHErQOLBbSGc1Unn8mIzkzXmcV1pFaeG0BlYUaGdiuMM7Qd7?=
 =?iso-8859-1?Q?u7NUeUOaHuk+s87oqFRHwMmqeu6sn5Uyut+GtRlfWv3nn30kf+6UifCh9K?=
 =?iso-8859-1?Q?PrLAuVyTS3kgy/UFYmnvKg95Jpzt2SVFxgpXBQileGy7DBiikXbVp4h5rQ?=
 =?iso-8859-1?Q?BEaLPzs50aVhkac+YKZciJ3Bst+c8p2622Ir5SZ5KRccnhYmmWHdCJEGjU?=
 =?iso-8859-1?Q?e8dg2gTXYw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PG1oUxb6HnKKNd9IcMWYYrCeYP+6Bl3keek/gNYC9v4m9+WrkVJIsg7EHFzA42CyUU4G5O+tyzXCCR+fmlgpUVyxoBaBtk2v04E8Vsr8Q13rT9bUK98vQXA2Oll2mxloc2UY8YvDrH+xdJ/JnkHaamj+pgN77D2/IdHbx51bwvIIbbyKSw0qZOozkoBzxlhc87K+iCaWNcLKkwNhPLhC1+LYAecRvtsPPRDDz4iJNA/J8a/ABWMknrU8RUzsSH0vc0WqXFDU1MYRXCOUav1aqNrWTMYLrsU+CUz5TAsgp6SP7gqB3fK3c8mV3yIIp2KwB0ZPoH7L55Z7Cx+AuEhA6Q==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db314346-78dc-4e22-6b92-08df66e1af88
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:20.7899 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jq0GsnzXVhb7ebLd7/RwM/FE2zNkY6wcVZuT9UN87qjvUSNDORdJ7pZ+AYT6JWlbiUHncFO1af8exgtwxhrJesHhEV/G7F8qz6hYoupNprU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB7003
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

Add auto-hub and leave it off. hw_compat_11_2 turns it on for=0A=
pci-ohci and sysbus-ohci, so an older machine type keeps the hub it=0A=
has today and a guest saved by an older QEMU still loads.=0A=
=0A=
pc87560-ohci is its own PCI front end, not a pci-ohci, so it defines=0A=
the property itself.=0A=
=0A=
A companion OHCI adds its ports to the EHCI bus instead of making one,=0A=
so there the EHCI property decides.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/usb/hcd-ohci.h        | 1 +=0A=
 hw/core/machine.c        | 2 ++=0A=
 hw/usb/hcd-ohci-pci.c    | 1 +=0A=
 hw/usb/hcd-ohci-sysbus.c | 1 +=0A=
 hw/usb/hcd-ohci.c        | 1 +=0A=
 hw/usb/pc87560-ohci.c    | 1 +=0A=
 6 files changed, 7 insertions(+)=0A=
=0A=
diff --git a/hw/usb/hcd-ohci.h b/hw/usb/hcd-ohci.h=0A=
index d079f8d24e..43240622ef 100644=0A=
--- a/hw/usb/hcd-ohci.h=0A=
+++ b/hw/usb/hcd-ohci.h=0A=
@@ -98,6 +98,7 @@ struct OHCIState {=0A=
 =0A=
     bool big_endian;=0A=
     bool consistency_check;=0A=
+    bool auto_hub;=0A=
 };=0A=
 =0A=
 #define TYPE_SYSBUS_OHCI "sysbus-ohci"=0A=
diff --git a/hw/core/machine.c b/hw/core/machine.c=0A=
index cc716b7003..61eb18a2f6 100644=0A=
--- a/hw/core/machine.c=0A=
+++ b/hw/core/machine.c=0A=
@@ -46,6 +46,8 @@ GlobalProperty hw_compat_11_2[] =3D {=0A=
     { "sysbus-ehci-usb", "auto-hub", "on" },=0A=
     { "pci-ehci-usb", "auto-hub", "on" },=0A=
     { "pci-uhci-usb", "auto-hub", "on" },=0A=
+    { "sysbus-ohci", "auto-hub", "on" },=0A=
+    { "pci-ohci", "auto-hub", "on" },=0A=
 };=0A=
 const size_t hw_compat_11_2_len =3D G_N_ELEMENTS(hw_compat_11_2);=0A=
 =0A=
diff --git a/hw/usb/hcd-ohci-pci.c b/hw/usb/hcd-ohci-pci.c=0A=
index 78135aae31..9b3af88856 100644=0A=
--- a/hw/usb/hcd-ohci-pci.c=0A=
+++ b/hw/usb/hcd-ohci-pci.c=0A=
@@ -111,6 +111,7 @@ static const Property ohci_pci_properties[] =3D {=0A=
     DEFINE_PROP_STRING("masterbus", OHCIPCIState, masterbus),=0A=
     DEFINE_PROP_UINT32("num-ports", OHCIPCIState, num_ports, 3),=0A=
     DEFINE_PROP_UINT32("firstport", OHCIPCIState, firstport, 0),=0A=
+    DEFINE_PROP_BOOL("auto-hub", OHCIPCIState, state.auto_hub, false),=0A=
 };=0A=
 =0A=
 static const VMStateDescription vmstate_ohci =3D {=0A=
diff --git a/hw/usb/hcd-ohci-sysbus.c b/hw/usb/hcd-ohci-sysbus.c=0A=
index de3e6889fb..fdd67ac11b 100644=0A=
--- a/hw/usb/hcd-ohci-sysbus.c=0A=
+++ b/hw/usb/hcd-ohci-sysbus.c=0A=
@@ -61,6 +61,7 @@ static const Property ohci_sysbus_properties[] =3D {=0A=
     DEFINE_PROP_UINT32("num-ports", OHCISysBusState, num_ports, 3),=0A=
     DEFINE_PROP_UINT32("firstport", OHCISysBusState, firstport, 0),=0A=
     DEFINE_PROP_UINT64("dma-offset", OHCISysBusState, dma_offset, 0),=0A=
+    DEFINE_PROP_BOOL("auto-hub", OHCISysBusState, ohci.auto_hub, false),=
=0A=
 };=0A=
 =0A=
 static void ohci_sysbus_class_init(ObjectClass *klass, const void *data)=
=0A=
diff --git a/hw/usb/hcd-ohci.c b/hw/usb/hcd-ohci.c=0A=
index 4d38150a84..cb9b86f581 100644=0A=
--- a/hw/usb/hcd-ohci.c=0A=
+++ b/hw/usb/hcd-ohci.c=0A=
@@ -2000,6 +2000,7 @@ void usb_ohci_init(OHCIState *ohci, DeviceState *dev,=
 uint32_t num_ports,=0A=
         }=0A=
     } else {=0A=
         usb_bus_new(&ohci->bus, sizeof(ohci->bus), &ohci_bus_ops, dev);=0A=
+        ohci->bus.auto_hub =3D ohci->auto_hub;=0A=
         for (i =3D 0; i < num_ports; i++) {=0A=
             usb_register_port(&ohci->bus, &ohci->rhport[i].port,=0A=
                               ohci, i, &ohci_port_ops,=0A=
diff --git a/hw/usb/pc87560-ohci.c b/hw/usb/pc87560-ohci.c=0A=
index 5c182060c3..a426bb8303 100644=0A=
--- a/hw/usb/pc87560-ohci.c=0A=
+++ b/hw/usb/pc87560-ohci.c=0A=
@@ -295,6 +295,7 @@ static const Property ohci_pci_properties[] =3D {=0A=
     DEFINE_PROP_STRING("masterbus", OHCIPCIState, masterbus),=0A=
     DEFINE_PROP_UINT32("num-ports", OHCIPCIState, num_ports, 3),=0A=
     DEFINE_PROP_UINT32("firstport", OHCIPCIState, firstport, 0),=0A=
+    DEFINE_PROP_BOOL("auto-hub", OHCIPCIState, state.auto_hub, false),=0A=
 };=0A=
 =0A=
 static const VMStateDescription vmstate_ohci =3D {=0A=
-- =0A=
2.43.0=0A=

