Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19225606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=msi+JSe9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SJ-0002ss-IG; Wed, 30 Dec 2026 20:59:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S5-0002nD-PP; Wed, 30 Dec 2026 20:59:39 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S2-0007Nm-EI; Wed, 30 Dec 2026 20:59:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c4Pa+T4wF9mSvd4qAbp/pRyo/rBgJyzKDgNkXHcm0WPO1LbMcbDZQA5dF2G/Hfnad/VgKFOfZUkXybnjs4J8lTyYRANfBUhYIiqs1TNm2ELIxDZh2jUAinAW7WfzDhHPaKgiuMFQCmESnepqPBEUM4X61ldIQv/YaVeOs0/WLTPlFOhBwkC3PKt62/qtLYnxkdUxNmUG6FbfifJcHh9KhwFcCXBZIU5dlRA6AaTk98OVZ5m57n8370gsinZ+41UAVOSodJV45yjRwLD0uRY5gRFhPkja3V7mcqfFMW5bpknhfkEKWLmLI75lhZX28FDLFPjZLpqiLVnYsacR24AR+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rRbCTK1HhJmlx3hjvm5PxnIoEpQui5upACdNSOlAEck=;
 b=f2CprPti6+BJOMLk+UiZh82ywiBZw0OEZGM/hZQuFW4EfkFMXJpQJZ16iwLeOdZ+s1vAbOTIEqL2ms3AJnvKQsRPpuLGWvRmAe02enW6nku+sHc2zXx0ydvFCkfRWGG2ZKQOZlDJR57o4wF68n/RrLzlWjozHLmPQT/uafkpuqjvvMPC9eyEXitdTQrtoNPg46ysMy1jJ5PON+vGuzxjUQbWlBeCTMwJQljUvfI5lPedHZsHiXgeybeaQljrPe8uD1HRzlercEXBaf31cCXr6rYdSBDnF6K32ctIjltugS7NhEwnGkVrqQCXzjkpu1K74LS7OClq4xj/WEXJd3zFAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rRbCTK1HhJmlx3hjvm5PxnIoEpQui5upACdNSOlAEck=;
 b=msi+JSe9TrWj8PphgHaleHFZIKdyynhms0z8i8bfejynXYcSi9m2w7nDCIIctIJ/8KMUiCfgFxuvM1ghSgjThc7f4qzQUziQ12ao51rov41RTNvMFuadOng+Qu0o8wJ8BUxkX2Y0M6GC+P4Pm+b+cYAevvAMtWFx/PCg/eWjxQgqkADqLv12fAmOC+Zhh8u9ernGcjTsIXt/wz09wjE5GhgmsD1Bp9GByS97Z5VWSQjCJwa0uUBnu6Hp9jCVhpILUIPQDeLWNbSY+bRY+CTpKVnsIfuH2BRos5IOpmXEwWAf2Sk2K1RPkJ1Qn3ktRNLec6MwBfO6sEv3Y12rmmKKBQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by PUZPR06MB6267.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:28 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:28 +0000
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
Subject: [PATCH v10 11/19] hw/usb/redirect-server: Add a usbredir server device
Thread-Topic: [PATCH v10 11/19] hw/usb/redirect-server: Add a usbredir server
 device
Thread-Index: AQHdmMqRf6GYmkQf+EuBc9lU6MB+Zg==
Date: Thu, 31 Dec 2026 01:59:28 +0000
Message-ID: <20261231015913.1659458-12-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|PUZPR06MB6267:EE_
x-ms-publictraffictype: Email
client-request-id: 9e873f96-de95-4ab3-bc29-5086fa3fb671
request-id: ec8b0e1d-6df9-4915-ca14-08df66e1b43d
x-ms-office365-filtering-correlation-id: ec8b0e1d-6df9-4915-ca14-08df66e1b43d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|261223233116899003|5023799004|56012099006|3023799007|38070700021|921020|18002099003|22082099003|261021123027099003|261021121427099003|260925022911599003|260925021911599003|260925021311599003|261102130727099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: tyY5XQqkKfqUZwG/r+KTnJ6fc1A30X9pgpYZN3euiQdeb3J5Pf+MTsWDZoZlAeI0FPoGobaih9UsT72pym1Um9jcLSFt9s4cJPQMqp5qRnr2LEIjhHz4uNlSxjCDoJt0VRDLovHOqCXltJn0JkM/Hc+I8ggg6jf6GEYykVh//8XJc0GPc4Y3tX3lViBhlGYZOimy8cY69ADL4yD/71TO02mlAw9gVcKhyKjp3UeslfAy2sjdVafjgmtG2+XkwfL2f4uiFJp2HmXsz01AX3DpEtqghGlmpISqhbplW//WmlU05SpEE3lMQXzcJrUMnOehfcu+nenCdZ6k0Sw0gjWJzWv/SdVOmis2QipJzqv1N3UhwW2L1ZU1BiFqVJs7cj7MUD/IjGrgPNZ+pc4FJHjVbhSyf+gHbDPnof/6p2PyPgaugzYrdVV82il1Ia0nVjAAJQFHli0kFHmcWkdecT7LFmKGMJu5g/0h7GEOSFC5A9LonHnVL18jsJ6WBwId+M48vqaf16Kc2VSIisgE5Myemc37OIg4Uu+HN7A+D4lJ1ujbtq3PAHWtwmRYqSn60xWgzNabycfXR1Q+5w6tvbbmzedZCkthxN2vxa6J2ZRNYcp7280N7c6WgtvGx6vbG/A/6Hat+RnSVk877GTzw+LYBPKZlvgEWFw7PaLOSgkreGgBoGnw8Z5NPkOzftM9MFaehgZzTSCZw1htZNUaxmpgasKeZzXFSsBthL22U9VlLUYa5RIQxIe1KVtnF/ZQNUj/
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(261223233116899003)(5023799004)(56012099006)(3023799007)(38070700021)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102130727099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?iD9wV7B1FfJ/Q2MIoC87u9gx+7lBIBKDisnJ8NPkV77f1NQsyJPxJM2pAl?=
 =?iso-8859-1?Q?i0deBT98xAAHBTncMpa8ehpuL/R6NtI5fvbgb2dQMrICAkTUfLQ+TqcqA4?=
 =?iso-8859-1?Q?Sl2sQVe86AaCZYt0LeuUsAQnNe03kRqNDQmeR1H3VoyQNy5vlQuEWw86cW?=
 =?iso-8859-1?Q?bXKmsa/vv3E2pZ/YwgM2UNKmTkjrXQWvbuVkYuQwfEQVOrMLupU1AZUxe0?=
 =?iso-8859-1?Q?kebQzl0ayEmLMR9YGQWbifo4lN5Whle5YVi4X6TTB6erFOEMfffkJGCa8r?=
 =?iso-8859-1?Q?UIn5IID6+EL/9+KkBi+yb8ily6aEp5FvhrWR8KN6mzybU6d3SdmOiEmnGW?=
 =?iso-8859-1?Q?aMyisE9RsycF77Ao4tjME9OdfNTUTsE0aYMDsz9KSZP/977Vun7gqdMaJ0?=
 =?iso-8859-1?Q?iwHXgFR5X7kev9nxZzA0DPw9GttgVbd6v3mNjFROkiQYXNAaNjz/4GJJdb?=
 =?iso-8859-1?Q?6zEUuXk3os6jDcy9mnhzeeV8azlWFFIcglIWmCHLGpIkxdmowp4C8ozYLC?=
 =?iso-8859-1?Q?LARO4ga+bHBfV2JieI6QfJ6w6VPAv4JhDEDQpUQ/bYwkNEi1X0rBn0/J6Q?=
 =?iso-8859-1?Q?9oa7qAJ3wWc4xXZ1BMPsy9PMeh2KHHvWyGUOj2X6wYV5+w7eBlsbYfZt93?=
 =?iso-8859-1?Q?fUdNcGBzpvKmaC44DWi1HnMHtcDvlkdF0bAaXnYj3vFfDZKBZaX003P/Dr?=
 =?iso-8859-1?Q?NSXuogL332/Qs6fgOtPWIYJIxRi45nu0SwKevQYfDsf4XwSMFlyTcVLxoO?=
 =?iso-8859-1?Q?0xhqezWICS0EmkjdVi1Qw5DyxtS6OT2gUuu9uP53/ylteIpf1n2YFENVUI?=
 =?iso-8859-1?Q?55PPle2B71KZJiTgcBIxpo6WkenJt0P+f92QpycqvWPyGrpz/iBv/Ar13G?=
 =?iso-8859-1?Q?9xjE1bnpVmZtBO+JKoGDcEYHqJGk3piYzx4YTe88SqcnxLN+J15w6ALnvr?=
 =?iso-8859-1?Q?vjghZJTCH004e3z+/dthiSoJnfbvURCDGmASDoUka+nMc+UinbfGYwRVhG?=
 =?iso-8859-1?Q?V3UlvXAGjkAzs/50jrGLIiWyt61cGAP6LTiaOIlzBKZRnCFTIpnvwQB6/n?=
 =?iso-8859-1?Q?QUPjwo0Dr9fex6eOz4LORgDXerhVF0oVYy+t50rNfUFysOoEjdF2Ijy9zP?=
 =?iso-8859-1?Q?SwuC/OZOC3+UpT8KZi+YpUn9rgH0IfM8rLOnW7icrjugoRpWabtVxCmpPM?=
 =?iso-8859-1?Q?VAM3vUuIFiN+Ikw1c8NLqqNQJE8BREJjHuYUBzxzctOKWuiu86quFK7AJT?=
 =?iso-8859-1?Q?tf4fxN9CfPTK6t21xuTh5nWcJ30SBZ0C5frVeMzN/KvOHC3HGaJUni/Nej?=
 =?iso-8859-1?Q?Yh5GOdbzjtYvRosT805oaDnfUfsMgYHPTFHNtp1IAL/B/i2GjLDolczb3L?=
 =?iso-8859-1?Q?HYjI+zgnwqksjydykjSW1YNZNc+R0XyT3F3T57JYZDrEq1PDi4wdql71Qe?=
 =?iso-8859-1?Q?q4IP+OevAm0i2Pr/6KgtFCqBSj5453L6aAQPO1g1U1/ts66zj4k5TEIyVT?=
 =?iso-8859-1?Q?DGlKzajRdNXXtxFNhrCfG55Nl0V43ytD+fLxbnD8FtIuC5Ryf1QNPfWArH?=
 =?iso-8859-1?Q?DcJsQPG+XUD10JDwbgAiZovyFo8jQL+Csaln0mMb7bd3ZBGiZ8E8kQhWhr?=
 =?iso-8859-1?Q?aOPYLePnqhHCnrSOKZX0c+q8SdFAN3/ShJj3hWJ4gg/5xBagHNCMbO7oZg?=
 =?iso-8859-1?Q?dcX3uueQpBEw8GgmFZAcF+6O/v/un8pNrcJom78abw77NTJ1T3h9hbdUd3?=
 =?iso-8859-1?Q?KOEzynu+dfVcXVAgvBcpoAkOOol9JxJwdztPcg8Vi25Zi7QW5lIX2p3vE2?=
 =?iso-8859-1?Q?hpDl6PETHw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VYdQqLHOaE2JrZOx4FYKe1Yk/M/WMDYjlg5F7j+/bvpzAMQmubElH4nc05oOonobFiPGUp5u2zVhbsVj4EUls8kpGa2rZF0g0/jARKRkCVWK2nVmY0B/hOecjFgs9paiBEWV3zV8Q+drdqDsnuOSFF21Xl71H1e8gM0/ggXoMdGWHeiDYy3h4WsNibhtLjSUK/jrYregnzfcZVBhzS7pot/6HXXdISoekqRXnTMFvzi4PNAkJ2WaBEf791lsFLM21BUZH4PVZq6TRVKGU2e8nxVnULgpYlC4Dc0VRxdoIu1ICx25vde1EY23PCt3p/rTUcHpRGlb7n1RNDWJVSH6lg==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec8b0e1d-6df9-4915-ca14-08df66e1b43d
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:28.7391 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CGSFOQwF5+X9IQGNtr8apIJUNDTv6E/qqNoD54A6tVT0AHaoxShr4qjA805X3qt8xJQfQ702VpnyYChLBvrpByakI30W6aLSpVcC4PpN/T4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR06MB6267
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

Add "x-usb-redir-server". It exports a USB device from this QEMU to a=0A=
USB host in another QEMU, using the usbredir protocol. The other side is=0A=
the existing "usb-redir" device.=0A=
=0A=
The name has an "x-" prefix because the device is experimental. It has=0A=
to sit on the sysbus so that qdev can find the USB bus it provides, and=0A=
that may change later, so the name is not fixed yet.=0A=
=0A=
The exported device is plugged in with "-device <dev>,bus=3D<id>.0". So we=
=0A=
have to provide a USB bus. To find that bus, qdev starts at the main=0A=
system bus and walks down the tree. A device that is not on a bus is not=0A=
in the tree, so the bus it provides cannot be found. We have to sit on=0A=
the main system bus. That makes this a sysbus device, even though it has=0A=
no MMIO and no IRQ.=0A=
=0A=
usbredir carries one device, not a bus. A hub cannot be exported because=0A=
the protocol has no device address field, so only the device on the=0A=
first port is redirected. To export several devices, run one=0A=
x-usb-redir-server per device, each with its own chardev.=0A=
=0A=
The link to the remote host is a chardev, so this device cannot be=0A=
migrated. Its VMStateDescription says so with unmigratable.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
Reviewed-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Tested-by: Junjie Cao <junjie.cao@linux.dev>=0A=
---=0A=
 hw/usb/redirect-server.c | 143 +++++++++++++++++++++++++++++++++++++++=0A=
 hw/usb/meson.build       |   3 +-=0A=
 2 files changed, 145 insertions(+), 1 deletion(-)=0A=
 create mode 100644 hw/usb/redirect-server.c=0A=
=0A=
diff --git a/hw/usb/redirect-server.c b/hw/usb/redirect-server.c=0A=
new file mode 100644=0A=
index 0000000000..1423564d22=0A=
--- /dev/null=0A=
+++ b/hw/usb/redirect-server.c=0A=
@@ -0,0 +1,143 @@=0A=
+/*=0A=
+ * USB redirector, server side=0A=
+ *=0A=
+ * Copyright (c) 2026 ASPEED Technology Inc.=0A=
+ *=0A=
+ * SPDX-License-Identifier: GPL-2.0-or-later=0A=
+ *=0A=
+ * Exports a locally emulated USB device to a remote USB host over the=0A=
+ * usbredir protocol, so a device emulated in one QEMU instance can be=0A=
+ * enumerated by a host controller emulated in another one.=0A=
+ *=0A=
+ * Architecture. The left column is a request going to the device. The=0A=
+ * right column is the answer coming back. The middle hop carries=0A=
+ * usbredir messages over a socket. The top and bottom hops carry=0A=
+ * USBPackets inside QEMU.=0A=
+ *=0A=
+ *     remote QEMU: guest driver -> EHCI/XHCI=0A=
+ *              |                     ^=0A=
+ *    USBPacket |                     | USBPacket=0A=
+ *              v                     |=0A=
+ *     "usb-redir" (the client)=0A=
+ *              |                     ^=0A=
+ *     usbredir |   chardev socket    | usbredir=0A=
+ *              v                     |=0A=
+ *     x-usb-redir-server (the server, this file)=0A=
+ *              |                     ^=0A=
+ *    USBPacket |                     | USBPacket=0A=
+ *              v                     |=0A=
+ *     any USBDevice, "-device <dev>,bus=3D<id>.0"=0A=
+ *=0A=
+ * "usb-redir" (hw/usb/redirect.c) is the client:=0A=
+ *   - it takes a USBPacket from the remote guest and writes it to the=0A=
+ *     socket as a usbredir message=0A=
+ *   - it reads the answer from the socket and completes the USBPacket=0A=
+ *=0A=
+ * This file is the server. It does the same thing, but backwards:=0A=
+ *   - it reads a usbredir message from the socket and runs it as a=0A=
+ *     USBPacket on the bus below=0A=
+ *   - it takes the result of that USBPacket and writes it back to the=0A=
+ *     same socket as a usbredir message, for the client to read=0A=
+ *=0A=
+ * A USB device has to sit on a USB bus, and in QEMU a USB bus is always=
=0A=
+ * made by a host controller. So this file makes one and acts as the=0A=
+ * host controller on this side. It models no real chip: its cable is=0A=
+ * the chardev socket. The real host is in the other QEMU.=0A=
+ *=0A=
+ * usbredir carries one device, not a bus. A hub cannot be exported:=0A=
+ * the protocol has no device address field. To export several devices,=0A=
+ * run one x-usb-redir-server per device, each with its own chardev.=0A=
+ */=0A=
+=0A=
+#include "qemu/osdep.h"=0A=
+#include "qapi/error.h"=0A=
+#include "qemu/module.h"=0A=
+#include "migration/vmstate.h"=0A=
+#include "hw/core/sysbus.h"=0A=
+#include "hw/usb/usb.h"=0A=
+#include "qom/object.h"=0A=
+=0A=
+#define TYPE_USB_REDIR_SERVER "x-usb-redir-server"=0A=
+OBJECT_DECLARE_SIMPLE_TYPE(USBRedirServer, USB_REDIR_SERVER)=0A=
+=0A=
+struct USBRedirServer {=0A=
+    SysBusDevice parent_obj;=0A=
+=0A=
+    /* USB bus */=0A=
+    USBBus bus;=0A=
+    USBPort port;=0A=
+};=0A=
+=0A=
+/*=0A=
+ * USB port ops=0A=
+ */=0A=
+=0A=
+static void usbredir_server_port_child_detach(USBPort *port, USBDevice *ch=
ild)=0A=
+{=0A=
+    /* We only export the device on our own port. Nothing to do. */=0A=
+}=0A=
+=0A=
+static void usbredir_server_port_wakeup(USBPort *port)=0A=
+{=0A=
+    /* We do not pass remote wakeup to the host. Nothing to do. */=0A=
+}=0A=
+=0A=
+static USBPortOps usbredir_server_port_ops =3D {=0A=
+    .child_detach =3D usbredir_server_port_child_detach,=0A=
+    .wakeup =3D usbredir_server_port_wakeup,=0A=
+};=0A=
+=0A=
+/*=0A=
+ * USB bus ops=0A=
+ */=0A=
+=0A=
+static USBBusOps usbredir_server_bus_ops =3D {=0A=
+};=0A=
+=0A=
+/*=0A=
+ * Device registration=0A=
+ */=0A=
+=0A=
+static void usbredir_server_realize(DeviceState *dev, Error **errp)=0A=
+{=0A=
+    USBRedirServer *s =3D USB_REDIR_SERVER(dev);=0A=
+=0A=
+    /* One port: usbredir carries a single device. */=0A=
+    usb_bus_new(&s->bus, sizeof(s->bus), &usbredir_server_bus_ops, dev);=
=0A=
+    s->bus.auto_hub =3D false;=0A=
+    usb_register_port(&s->bus, &s->port, s, 0, &usbredir_server_port_ops,=
=0A=
+                      USB_SPEED_MASK_LOW | USB_SPEED_MASK_FULL |=0A=
+                      USB_SPEED_MASK_HIGH);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * The link to the remote host is a chardev, and we cannot migrate=0A=
+ * that. So this device cannot be migrated either.=0A=
+ */=0A=
+static const VMStateDescription vmstate_usbredir_server =3D {=0A=
+    .name =3D TYPE_USB_REDIR_SERVER,=0A=
+    .unmigratable =3D 1,=0A=
+};=0A=
+=0A=
+static void usbredir_server_class_init(ObjectClass *klass, const void *dat=
a)=0A=
+{=0A=
+    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
+=0A=
+    dc->desc =3D "USB Redirection Server";=0A=
+    dc->realize =3D usbredir_server_realize;=0A=
+    dc->vmsd =3D &vmstate_usbredir_server;=0A=
+    set_bit(DEVICE_CATEGORY_USB, dc->categories);=0A=
+}=0A=
+=0A=
+static const TypeInfo usbredir_server_types[] =3D {=0A=
+    {=0A=
+        .name =3D TYPE_USB_REDIR_SERVER,=0A=
+        .parent =3D TYPE_DYNAMIC_SYS_BUS_DEVICE,=0A=
+        .instance_size =3D sizeof(USBRedirServer),=0A=
+        .class_init =3D usbredir_server_class_init,=0A=
+    },=0A=
+};=0A=
+module_obj(TYPE_USB_REDIR_SERVER);=0A=
+module_kconfig(USB);=0A=
+=0A=
+DEFINE_TYPES(usbredir_server_types)=0A=
diff --git a/hw/usb/meson.build b/hw/usb/meson.build=0A=
index ef63bcc607..08b1c11248 100644=0A=
--- a/hw/usb/meson.build=0A=
+++ b/hw/usb/meson.build=0A=
@@ -79,7 +79,8 @@ endif=0A=
 if usbredir.found()=0A=
   usbredir_ss =3D ss.source_set()=0A=
   usbredir_ss.add(when: 'CONFIG_USB',=0A=
-                  if_true: [usbredir, files('redirect.c', 'quirks.c')])=0A=
+                  if_true: [usbredir, files('redirect.c', 'quirks.c',=0A=
+                                            'redirect-server.c')])=0A=
   hw_usb_modules +=3D {'redirect': usbredir_ss}=0A=
 endif=0A=
 =0A=
-- =0A=
2.43.0=0A=

