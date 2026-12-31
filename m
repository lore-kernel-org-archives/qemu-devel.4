Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28087606A689
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=S2o4c2/s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5be-0003mo-Ib; Wed, 30 Dec 2026 21:09:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Wm-0007dr-Au; Wed, 30 Dec 2026 21:04:39 -0500
Received: from mail-koreacentralazon11023075.outbound.protection.outlook.com
 ([40.107.44.75] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Wi-0000q9-V9; Wed, 30 Dec 2026 21:04:27 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ndanyLojOYhwTBzIaN1mjtsdqiWI88C6yG4kSLXGf+2/O+Zw95eRkRrNCaPeV2QKG2RNNcSo5Yu/yLXx+ruwJS3E/CIfOCIdDSMqOtzl9ftzUefcH/IQpshOMlfKbZtAsNd+7k8Wozt2xkoUa21uhvtLxvZRaRGmcKs+WVTcCHugVTidj5bbSXBAXq2DBVkRTKqR/KfIdtFuueonqgK1Eh0Hw9NXK5fZ2XRwAWmwQVsYkVy2+oN+4dfvBsxyspceNP6u3mL9vQc6JmM7SzQe+bbjC9rDrYsG9EsQJSf1/uIYMtXt+ZS6k8b57qTYbKZ3Cl17nDDK5pCgGhDgjd/rnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eoPvoNy4jFPG9NbXeA4xzWlZfV+5WXDOZYnL1Huw0c0=;
 b=EahQviQHpc8AcnrQ0nc1nu8mPKf+zrKxgYNoy3Cvi4BrNaTlVOWcbOVJxXg4EENwRonHRzE6i3rlf6FA24J0bLz/5PwqARG2J6T/RLJaWK5Gs9RlZLVSMVeLVUJHbC1F2Ut6YjvLl7Z8JGg2cm5twSTTVGdGAefbe1TjMA7Jk3xt3C+O8/gOJnVlvGnHWDVI+POYLnz0xJwHWdQ6j4xOOVevWYmT9O41s5OvUUYUkxrvxYcB2LxgNwxm/VQtbnuPZX/0qXczmw5OhLpZ7Zf9gIxCNZx06Lq58/sNs1gOi0pHRQQgWCc0lNY59Y5A1AxZvD/BRVnDR0piIdS6B1+1ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eoPvoNy4jFPG9NbXeA4xzWlZfV+5WXDOZYnL1Huw0c0=;
 b=S2o4c2/s7BtGTgYkN0ii8sqbDgPHJnPRVNIMzzfBZZUwh5IhjeJ1+nJHjw32Jf2igGJPhpDONtK7GmgiKc2AzlAB3HFHn0awwH2SldJF+/r5kFYZUzQsRIJx/Xh2LVKmf/VS/oW1/XuLzKbLqIw5Wsbux+W9HWno2dbQAvwQwpBrNmD6aLYPBODG+zx6R531NhToprwJdTUNUdIhQTK4EvZWVo6c9wVlJ+IP3smkfc1HM9ZE6MHz3c5BDUaFEVfqFwhDEyh38y0DSySjfKLmVZGSwhTI/tfr3yGSLqNH6rPrKwn2wEVrq07hMhhQlMShIidz9ad0u6AQNXxyaT2CCQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB7003.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:14 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:14 +0000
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
Subject: [PATCH v10 00/19] hw/usb: Add a usbredir server transport
Thread-Topic: [PATCH v10 00/19] hw/usb: Add a usbredir server transport
Thread-Index: AQHdmMqI4rbUVC8t3U6G+fX+3k6tmA==
Date: Thu, 31 Dec 2026 01:59:13 +0000
Message-ID: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEZPR06MB7003:EE_
x-ms-publictraffictype: Email
client-request-id: 615a6013-487c-4596-a6f0-64a8de271462
request-id: 42eed757-6f56-411f-ea32-08df66e1ab72
x-ms-office365-filtering-correlation-id: 42eed757-6f56-411f-ea32-08df66e1ab72
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|1800799024|23010399003|366016|56012099006|6133799003|3023799007|38070700021|921020|18002099003|261009223027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|261022115727099003|261102130727099003|261102123227099003|261021121427099003|261022105027099003|261022113327099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: 7iT9cnu8JBQi5OLCSH7dW9yj8y73xXMO6/7tahM0U/5sIU039mQmkd27xWJxmW38nJcx/vgz1Jm4Fg9/jGatVcnOEZWimBSWOGmm11HAmvlNRrspKPFkXjhkjMJdn41R3K43dGYroPVlB/nlMJ7ys6GphrUp08SvZkUMld0/zSHCQWoQ8E+qN1djoUwA7Qj6BNY1tq5YFJbxCqcnLz8C2ni/zhyoi5qmx/XUKRZTlnjTxshTC6bXM9VCJVLMi5JOKxiBDXxHJy6YJ2Yxs4V9u+AvCXuN5HAOYP4F+FaukNqbAb1oINgEV3CWYMyolPc0WNP0/8rcwTd8cRDcDXsL5mjXyRmOLTiIc2LlCWCe6jjRct4pmAjZrXRTxf4rEKwtQEpK8Y8f5g91UcG/sh+UjrzzpMNyS+diPrYOlvObpNUlx/SyXs+pDusgQqz8Euf6ARXlocL1KnvJ76HgMhM0lUA5zWefzYdjm2jMVAvCgnBSTAVskaXXkjZnUdzmZjiqXUr4AspIj/JvkF3IWrBoxozxFOWhjpzzpYCAYwXH+lCFpNaH/ZLRv1RE/mseGPLLLVQLE0W2ShFOn0pVi4M4Ix8M3Ex3Y6MqY9QwDxH0IY6PAHNlcNPGELefPxy1W2ybaW7VB3RKnuOtj6+N8CsF464AG9sfN0piBSJwpa+YRUnuAFhiFP2EvifIkWS/arUj
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(1800799024)(23010399003)(366016)(56012099006)(6133799003)(3023799007)(38070700021)(921020)(18002099003)(261009223027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022115727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?8wggDpXBY2U7oRA2J9HPMFfGQS2uh84w7tzwhvZYEg57SYl4GOBRM1ODSP?=
 =?iso-8859-1?Q?raL2ewymm5HBEhjlmWfTAy4Ti7bSMIdVr2fm4cSjCOAqs7n0RgZYcKaIaa?=
 =?iso-8859-1?Q?Iq/wRnuJ1nTm69ECiAORtCnm+KBhQEsraB7DA/HwyARHGOGQToKvU/CY4X?=
 =?iso-8859-1?Q?B4y6OIHjtPxrURIjXyu5zf3+axhR1XdZuWgDfpCwDgoPir0a/gtikoLsPQ?=
 =?iso-8859-1?Q?PjinmZAqd2q5kbRjDsN5BQWyoRTd8oLYzXUlpnJTKLcrGZghLcqdl78SUf?=
 =?iso-8859-1?Q?5MJy9tI+f0Mk1E6S/nRW2MFg1I9L4qh8rmGO2BfJ6sBk4CnEV8sy+8eG6g?=
 =?iso-8859-1?Q?twETSNYETyZS71QcOw/4p5a9SYuFFnBaZ9wO1m4EuJtQXFufBxauDW05XC?=
 =?iso-8859-1?Q?FgCmTViYtcTSAWY/mguZJa8//tSNRPOIr/v9y15f1SzDZby3C/t2XOSKKe?=
 =?iso-8859-1?Q?r3YLPyiNk3ZfLFy922CRS3ofC31iMBJ38we3DUWJQxmn8LQtc7xYbW+A/v?=
 =?iso-8859-1?Q?riF6/UMFhKF40vnZBemS51GDw1Hb3TRUnUeKmbUl4XU0ttHukCBKG9oPU2?=
 =?iso-8859-1?Q?n3z9tafaj7QHterFIC0cFAzYtIheY/EPCeppzq3crgZzFhX6cjUl9n6nWN?=
 =?iso-8859-1?Q?bMhUcnfeqgzkZxo5dC3nzAGWSyHpQ+WEsuJiATJuozZrDfGCjKt9msGoIr?=
 =?iso-8859-1?Q?KNtnh9FQjsd1mKbbQnSLxZJYmGWHhyRSnmwFKT+zRdpmYOjLfHtZBn68+b?=
 =?iso-8859-1?Q?V/TY78/zcNP8UXU9B6WWQUIzm9MCAWgq2lSHTlygoKHPzJrhvOC0hokR5m?=
 =?iso-8859-1?Q?koNT8zRcnjMOZ8neWg+GfD+UB9878LAKg49hrvZvLALJURtcPp4TrZPAwm?=
 =?iso-8859-1?Q?idHprvS9PcoC6jc86PvKRLJAzj4qc7zX2uLaFmkfHMI68OoXGoLIgNY8rZ?=
 =?iso-8859-1?Q?QdJjnc/4/AAwt/waQ6kgA0j2P/HnHpqIjUmB3g6/EXS9Si78wHuLPai3zf?=
 =?iso-8859-1?Q?7pcx3mVdiveXnnDszQQTNonEVaX+3lyk99Mb0GgM4eLcC/Cl2Kk9JUNutA?=
 =?iso-8859-1?Q?5azIE00KOpCAtNdRQGBgjsvvFGjXgD8DD4k+HFcd8TqJl/psmIol/8Bzce?=
 =?iso-8859-1?Q?g+HDiLxXBfTmAhBauso2GHrHyiXNYNTHrGs4HpXHpnWBkTwoCVxBshHs+O?=
 =?iso-8859-1?Q?Bl3LkzWnkyNDM2lzyyJi8XZmhC3PJ8sBbdVDiPnNMobiZdWSIHp0NF0d/c?=
 =?iso-8859-1?Q?zuG7a2gbfrvKVJc8RmGHjwtJenJMJDZup4R+cDMEzc0xdrVV1ZThF4sH68?=
 =?iso-8859-1?Q?qXG57R98ari4siyklRk92Oj2dyz7/hczewJyu9G3a7+EW8mYKleVS/3Gp5?=
 =?iso-8859-1?Q?orRyN8VbEDY7YatZIj+s5D5zRuCUOdqf+vir3vCuyZ/Dpg/RVmo0zv2V1A?=
 =?iso-8859-1?Q?8OmgBdULqODOldCplCGhT38LlZ9s+8EmMlcrE00wrk1wXWkBlSbQazPqns?=
 =?iso-8859-1?Q?VU2PmfZ1ZmmpaoYCGwR1T1eTUsI+5ft6KK37JLrgXQpzC5TIzs3b1nbfGU?=
 =?iso-8859-1?Q?cLTxHf62uc87zpsDAftzInthy3lbLHFk0qGpR+DazQj2s65p8buEu1FDVr?=
 =?iso-8859-1?Q?dailg/thpJw4+En84oR1c161I1jEFpakaIGJ7A/5hn/fExdFVEgxH9h25N?=
 =?iso-8859-1?Q?f9MVxKB7eTn75a55cSYyNbfmWxN8Ggcim+fNumUdZkUdkZ9cPe/+lLHFsI?=
 =?iso-8859-1?Q?LkzWYGeNHbbf9GRzk/ZWclr4SVVJK3NPgzwvv0ns2YfFRfNEK1kgbPrwjP?=
 =?iso-8859-1?Q?9E9pEROTvg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WJT5xZ8CLJOlrAGp9aJ4f49VfgMnCmgnjhOufLOFPg2q3SlE7gCb0fOeAsAuBwdci8eRz6Rx5RXoYFZ8RW+VNG+0GFZA2RrNv+N0ygynu/Ls8PfvNAe3JsL++yry3l6Psm5gWF693LQNRZRw2tNGiErpzgv75GesG6BRj7RZJ95vIpo2arN3c93yafX7QAfKFQnM2/fEHX3TMKUICOMTI2LPaaRanUcCevFBJubtTBVYnIbB3Yz/PaZWmoNUbSiIdtdSvs3DZ1cxxIyvEHeZP8hV4lEMn9KtR6o/BXFtkvW4croWzqTIgnZXy+WaSWcIpq6967zHLIw7UWEtjQ3fkA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42eed757-6f56-411f-ea32-08df66e1ab72
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:13.9829 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: swzZGST9kW2u3WBQ04RpU57prJ3Jh6ovbiJDn1b34xMNFrExXzOEpZmZQf0nbXcCBrZQrquWvpkxktP5zln+24i/UUOTjMRjCDj8mBfXi00=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB7003
Received-SPF: pass client-ip=40.107.44.75;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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

This series adds a usbredir server transport to redirect a USB device=0A=
emulated in one QEMU instance to a USB host controller emulated in=0A=
another one over the usbredir protocol.=0A=
=0A=
The v1 series included both the usbredir server transport and the ASPEED=0A=
AST1030 USB Device Controller (UDC) support. Following review feedback,=0A=
this series contains only the usbredir server transport. The ASPEED=0A=
AST1030 UDC support will be sent separately.=0A=
=0A=
This work is part of a larger plan to model USB device-side support on=0A=
ASPEED BMC/BIC SoCs, which has three goals:=0A=
=0A=
1. Model the ASPEED UDC (AST2600 / AST1030). The AST2600 also has USB host=
=0A=
   (EHCI) controllers, so that work targets the AST2600 UDC: its gadget can=
=0A=
   be attached to the SoC's own EHCI bus, letting the guest enumerate its=
=0A=
   own gadget and exercise the UDC end-to-end.  [Done]=0A=
   https://lore.kernel.org/qemu-devel/20260902021542.3194812-1-jamin_lin@as=
peedtech.com/=0A=
=0A=
2. AST1030 UDC. The AST1030 has no USB host controller, so testing its UDC=
=0A=
   needs a second QEMU instance. The UDC gadget is redirected out of the=0A=
   guest with libusbredir and attached to another QEMU that runs a USB host=
=0A=
   (a VMM, or an AST2600 / AST2700 guest).  [this series]=0A=
=0A=
3. ASPEED vHub, as a longer-term goal towards BMC KVM / Virtual Media=0A=
   support in QEMU.  [future]=0A=
=0A=
This series implements goal 2.=0A=
=0A=
The transport=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0A=
=0A=
x-usb-redir-server exports a locally emulated USB device to a remote USB=0A=
host over the usbredir protocol, so a device emulated in one QEMU instance=
=0A=
can be enumerated by a host controller emulated in another one.=0A=
=0A=
The left column is a request going to the device. The right column is the=
=0A=
answer coming back. The middle hop carries usbredir messages over a=0A=
socket. The top and bottom hops carry USBPackets inside QEMU.=0A=
=0A=
    remote QEMU: guest driver -> EHCI/XHCI=0A=
             |                     ^=0A=
   USBPacket |                     | USBPacket=0A=
             v                     |=0A=
    "usb-redir" (the client)=0A=
             |                     ^=0A=
    usbredir |   chardev socket    | usbredir=0A=
             v                     |=0A=
    x-usb-redir-server (the server, this series)=0A=
             |                     ^=0A=
   USBPacket |                     | USBPacket=0A=
             v                     |=0A=
    any USBDevice, "-device <dev>,bus=3D<id>.0"=0A=
=0A=
"usb-redir" (hw/usb/redirect.c) is the client:=0A=
  - it takes a USBPacket from the remote guest and writes it to the socket=
=0A=
    as a usbredir message=0A=
  - it reads the answer from the socket and completes the USBPacket=0A=
=0A=
x-usb-redir-server is the server. It does the same thing, but backwards:=0A=
  - it reads a usbredir message from the socket and runs it as a USBPacket=
=0A=
    on the bus below=0A=
  - it takes the result of that USBPacket and writes it back to the same=0A=
    socket as a usbredir message, for the client to read=0A=
=0A=
A USB device has to sit on a USB bus, and in QEMU a USB bus is always made=
=0A=
by a host controller. So x-usb-redir-server makes one and acts as the host=
=0A=
controller on this side. It models no real chip: its cable is the chardev=
=0A=
socket. The real host is in the other QEMU.=0A=
=0A=
The type name has an "x-" prefix because the device is experimental. It=0A=
has to sit on the sysbus so that "-device <dev>,bus=3D<id>.0" can find the=
=0A=
USB bus it provides, and that may change later.=0A=
=0A=
usbredir carries one device, not a bus. A hub cannot be exported: the=0A=
protocol has no device address field. To export several devices, run one=0A=
x-usb-redir-server per device, each with its own chardev.=0A=
=0A=
Testing=0A=
=3D=3D=3D=3D=3D=3D=3D=0A=
=0A=
A plain usb-storage device was used to test the transport. The storage=0A=
device is attached to x-usb-redir-server and exported over a Unix socket:=
=0A=
=0A=
$ qemu-system-aarch64 ...=0A=
-chardev socket,id=3Dusbredir0,path=3D/tmp/usbredir0.sock,server=3Don,wait=
=3Doff=0A=
-device x-usb-redir-server,id=3Dusbredir0,chardev=3Dusbredir0=0A=
-drive id=3Dusbdisk,if=3Dnone,file=3Dimage0.ext4,format=3Draw=0A=
-device usb-storage,bus=3Dusbredir0.0,id=3Dmystorage,drive=3Dusbdisk=0A=
=0A=
The exported device can then be attached to EHCI bus 3 of an AST2700=0A=
guest using the existing usb-redir client:=0A=
=0A=
    -chardev socket,id=3Dstorage,path=3D/tmp/usbredir0.sock,reconnect-ms=3D=
1000 \=0A=
    -device usb-redir,chardev=3Dstorage,bus=3Dusb-bus.3=0A=
=0A=
The AST2700 Linux guest enumerates the redirected USB storage device:=0A=
=0A=
root@ast2700-default:~# lsusb=0A=
unable to initialize usb spec=0A=
Bus 001 Device 001: ID 1d6b:0001 Linux 6.18.36-v00.08.03-gaf2f426c5786 uhci=
_hcd Generic UHCI Host Controller=0A=
Bus 002 Device 001: ID 1d6b:0002 Linux 6.18.36-v00.08.03-gaf2f426c5786 ehci=
_hcd EHCI Host Controller=0A=
Bus 002 Device 002: ID 46f4:0001 QEMU QEMU USB HARDDRIVE=0A=
=0A=
This also demonstrates that x-usb-redir-server is not specific to the=0A=
ASPEED UDC. Any USBDevice can be attached to its USB bus and exported=0A=
to a host controller in another QEMU instance.=0A=
=0A=
v1:=0A=
  1. Add a usbredir server device=0A=
  2. Announce the exported device=0A=
  3. Implement control transfers=0A=
  4. Implement bulk and interrupt transfers=0A=
  5. Stream interrupt IN endpoints=0A=
=0A=
v2:=0A=
  1. Split the original series into USB and ASPEED parts as suggested=0A=
     during review.=0A=
  2. Keep this series focused on the usbredir server transport.=0A=
  3. Move the ASPEED UDC changes, AST1030 UDC support and its functional=0A=
     test to a separate series.=0A=
=0A=
v3:=0A=
   1. Move include/hw/usb/redirect-server.h into redirect-server.c.=0A=
   2. Drop the announce timer. The firmware does not toggle the pull-up,=0A=
      and the delay would be machine specific anyway.=0A=
   3. Rename the type to "x-usb-redir-server" to mark it experimental.=0A=
=0A=
v4:=0A=
  1. ep_info now says what the host chose, both the configuration and the=
=0A=
     alternate setting. Keep every configuration descriptor, not just the l=
ast one.=0A=
  2. look at the request type too, not only the number=0A=
  3. wait for the endpoint's bInterval before asking the device=0A=
     again.=0A=
=0A=
Patch 7 lost its Reviewed-by because it changed. It used to ask the=0A=
device again from a bottom half, which runs as soon as the main loop=0A=
comes back. So there was no wait at all.=0A=
=0A=
A keyboard answers NAK while no key is down, and the retry timer paces=0A=
that, so it looked fine. usb-net's status endpoint answers every time.=0A=
The loop never stopped: ask, answer, ask again, about 17000 times a=0A=
second. The same main loop runs the guest's timers, and it had no room=0A=
left. The guest stopped feeding its watchdog, and the watchdog reset the=0A=
machine.=0A=
=0A=
bInterval is the rate the endpoint asks to be polled at, and the rate a=0A=
real host controller uses. The stream now waits for it.=0A=
=0A=
v5:=0A=
  1. Use a separate timer and bottom half for each endpoint.=0A=
=0A=
v6:=0A=
 1. Fix a build failure from a missing header.=0A=
 2. Free the packet data in the control, bulk and interrupt callbacks.=0A=
 3. Cancel the packet before cleanup on USB_RET_REMOVE_FROM_QUEUE.=0A=
 4. Send no reply when the cancelled transfer is not found.=0A=
 5. End the interrupt stream only on USB_RET_STALL.=0A=
 6. Keep a USBRedirServer pointer instead of pointer arithmetic.=0A=
 7. Cancel the BH and delete the timer in stop_interrupt_receiving().=0A=
 8. Start the interrupt stream loops at 1, endpoint 0 never streams.=0A=
=0A=
v7:=0A=
 1. Add a flag for the automatic hub and leave it off by default.=0A=
    UHCI, OHCI and dwc2 turn it on.=0A=
 2. Drive a control transfer with one packet and the setup fields in=0A=
    pkt.parameter, instead of walking the token stages.=0A=
 3. Keep a request the device answered NAK and send it again when the=0A=
    endpoint wakes, with a timer for the devices that never do.=0A=
 4. Give each endpoint one struct, holding its waiting list, its retry=0A=
    timer and its descriptor fields.=0A=
 5. Ask more slowly after a streamed request answered NAK or failed,=0A=
    and keep the endpoint's own rate for the good case.=0A=
=0A=
v8:=0A=
 1. Report how many bytes the device moved on a bulk or interrupt OUT trans=
fer.=0A=
 2. Implement isochronous transfers for an OUT endpoint.=0A=
 3. Announce the device from a bottom half, and reset it first. The old=0A=
   path hit an assertion, and the device has to be in DEFAULT state=0A=
   before it can answer anything.=0A=
 4. Avoid cancel a streamed interrupt or isochronous packet.=0A=
 5. Turn the automatic hub off by default.=0A=
 6. Give every USB host controller an auto-hub property, off by default.=0A=
=0A=
v9:=0A=
 1. Read the device and configuration descriptors before announcing=0A=
   the device. Send interface_info and ep_info with real values before=0A=
   device_connect. Close the connection if the read fails.=0A=
 2. Add a TODO to the auto-hub patches. The compat entries move to=0A=
   hw_compat_11_2 after the 11.2 release.=0A=
 3. Do not hit an assertion when a control packet arrives in the same=0A=
   read as hello.=0A=
 4. Send cancelled for every packet that stop_transfers() drops, so the=0A=
   host does not wait forever.=0A=
 5. docs: say 12.0 instead of 11.2, and explain how to get the hub=0A=
   back with "-device usb-hub" or "-global <controller>.auto-hub=3Don". =0A=
=0A=
v10:=0A=
 1. Remove the TODO notes from the commit messages.=0A=
 2. Move the auto-hub compat entries to hw_compat_11_2, because QEMU 11.2 h=
as been released.=0A=
=0A=
Jamin Lin (19):=0A=
  hw/usb/bus: Add an auto-hub flag to the USB bus=0A=
  hw/usb/hcd-xhci: Add an auto-hub property and leave it off=0A=
  hw/usb/hcd-ehci: Add an auto-hub property and leave it off=0A=
  hw/usb/hcd-uhci: Add an auto-hub property and leave it off=0A=
  hw/usb/hcd-ohci: Add an auto-hub property and leave it off=0A=
  hw/usb/hcd-dwc2: Add an auto-hub property and leave it off=0A=
  hw/usb/xen-usb: Do not insert an automatic hub=0A=
  hw/arm/npcm7xx: Keep the automatic hub=0A=
  hw/usb/bus: Turn off the automatic hub by default=0A=
  docs/system/devices/usb: Note the automatic hub change=0A=
  hw/usb/redirect-server: Add a usbredir server device=0A=
  hw/usb/redirect-server: Connect usbredirparser to a chardev=0A=
  hw/usb/redirect-server: Announce the exported device=0A=
  hw/usb/redirect-server: Implement control transfers=0A=
  hw/usb/redirect-server: Send device and interface information=0A=
  hw/usb/redirect-server: Implement bulk and interrupt transfers=0A=
  hw/usb/redirect-server: Stream interrupt IN endpoints=0A=
  hw/usb/redirect-server: Implement isochronous OUT transfers=0A=
  hw/arm/aspeed: Enable the usbredir server transport=0A=
=0A=
 docs/system/devices/usb.rst  |   17 +-=0A=
 hw/usb/hcd-dwc2.h            |    1 +=0A=
 hw/usb/hcd-ehci.h            |    4 +-=0A=
 hw/usb/hcd-ohci.h            |    1 +=0A=
 hw/usb/hcd-uhci.h            |    1 +=0A=
 hw/usb/hcd-xhci.h            |    1 +=0A=
 include/hw/usb/usb.h         |    1 +=0A=
 hw/arm/aspeed.c              |    7 +=0A=
 hw/arm/bcm2835_peripherals.c |    1 +=0A=
 hw/arm/npcm7xx.c             |    2 +=0A=
 hw/core/machine.c            |    9 +-=0A=
 hw/usb/bus.c                 |    3 +-=0A=
 hw/usb/hcd-dwc2.c            |    2 +=0A=
 hw/usb/hcd-ehci.c            |    1 +=0A=
 hw/usb/hcd-ohci-pci.c        |    1 +=0A=
 hw/usb/hcd-ohci-sysbus.c     |    1 +=0A=
 hw/usb/hcd-ohci.c            |    1 +=0A=
 hw/usb/hcd-uhci.c            |    3 +=0A=
 hw/usb/hcd-xhci.c            |    2 +=0A=
 hw/usb/pc87560-ohci.c        |    1 +=0A=
 hw/usb/redirect-server.c     | 2671 ++++++++++++++++++++++++++++++++++=0A=
 hw/usb/xen-usb.c             |    1 +=0A=
 hw/usb/meson.build           |    3 +-=0A=
 hw/usb/trace-events          |   46 +=0A=
 24 files changed, 2775 insertions(+), 6 deletions(-)=0A=
 create mode 100644 hw/usb/redirect-server.c=0A=
=0A=
-- =0A=
2.43.0=0A=

