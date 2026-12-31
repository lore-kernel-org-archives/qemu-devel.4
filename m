Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CBC606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Il4NT6gj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5Sz-0003SZ-Aq; Wed, 30 Dec 2026 21:00:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Sd-0003C6-Nb; Wed, 30 Dec 2026 21:00:11 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Sc-0002Rn-4V; Wed, 30 Dec 2026 21:00:11 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kSPAruXPxgc211Oi7PuHncmSExCu6PuaaB1qFmJg6nfJQN08usy0RAU6KmSFMoa6HnGjSsa/+xR57Vl//AJ4O8pDUv4ZijWd7v6jZvd8G7JChOvdNaD1Tv7y+/zbNY0ZbFPdtduRCIDo/PqYOWypxtc7+eeHTBNK/QyPg8VXA/EBd42sJdzAPCq0mG0kXOytyLU7dLCzZPkFPCDrWxkUanw73R8t1lp7B5EgrUjf+bYU6LHZAg6TUUQqY/vN5U+ICbG6q4zgnmb208dni+OkI1YIPAFGbuOI6koADDSZJSh5QvOHV5w73yaE4nwZF8LAivrvJvHfiTMG/w5wFVig/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uwkVPFG73LT4wFbZ6DdKLdcpk0/Q0XLSohUEnsP9r78=;
 b=Ul5tIEswtD7v8KEPDCduZbW10PNkDekoT+XY5kzC9CslXZxb9beni/JgMjyjDvkXwIP/nWS05fOuoZ7Yw36E5oq+BKndhhhx7oSByjUDKNUlK4SNIv8dokhb+XOBJDXolyj7DRTgCvMcbIb9CZQXXxM4pGCVEKYcVSp/kArbPSuGhvZ8ImrZ2SqRN4QnE1cYd5pB6oL+niHuLP7h50rYYTsnI08lvE+iRvYmUHkVv/oBFZgun+y2gZJ0VFUXV2p9sdtK35kv6RqDIbKrnDwhWg7ErxUofmC9kS/tNVv9BNFy1pgQDO/QJgsahWyak+cBkb9u7aVN2zyj0nt5fGHqgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uwkVPFG73LT4wFbZ6DdKLdcpk0/Q0XLSohUEnsP9r78=;
 b=Il4NT6gjypy8rAn9h++SJFpkCRAyb2x4nzWZ9C+FmyACsUWT5I5jsjRqhdxDWXPLLDhZdove063/XTZoP3gMKNVBvzTY0v4XB/aIsPwGnbT71WEqg94NyB7L5qi4ffJ27HjtrpH+2KOXyxYCY/azdnvLUOHOJiHuSI8qJ0D4GRswN+h2zgsWRTZ40KfcOFdqNDrTSIAu22fmzTHhphMaFsoQfJPw0cyX3xj48IBmTrX+1bn42oUwHYpUzfLq5OL15QpgFiFPblS70X8oqAtevDvlfFEtar1jHxmh/Klz8yeFLb5x08WJ3qfEg/cKwh+zoY0h4JRTifTCiSRwBsLAAg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB7003.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:27 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:27 +0000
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
Subject: [PATCH v10 10/19] docs/system/devices/usb: Note the automatic hub
 change
Thread-Topic: [PATCH v10 10/19] docs/system/devices/usb: Note the automatic
 hub change
Thread-Index: AQHdmMqQ8w6ZfbSJD0mR4eGtwVdCnw==
Date: Thu, 31 Dec 2026 01:59:27 +0000
Message-ID: <20261231015913.1659458-11-jamin_lin@aspeedtech.com>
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
client-request-id: 43988aa0-6669-4b0f-b18f-fe6ac1c9fb29
request-id: d80ea8cf-7a08-4256-d952-08df66e1b378
x-ms-office365-filtering-correlation-id: d80ea8cf-7a08-4256-d952-08df66e1b378
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|1800799024|23010399003|366016|56012099006|38070700021|921020|22082099003|18002099003|261009223027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: Ij/3oRRuqQfnhsyeoKJ6w+Rgbb7a0D645AflZ3gRDxxJzdbuzMiDcHa9SIKOnVqBZIQw32wr3eAtUt8zVHgQ9yCZ9bViTG0F1tu9AXSxdAwpjHpH4//eXqMjS9H+r1pwfom42qSPfsxVEzx1oWIT1lUCeZcYiBxMc9ZHv9jKTlweYOnBf5zRlyin1kg4pgRYb10rG73S72IlXHOmLadldgmR95UvvXWLuHsWIp77wkXXma7+asKX+b0WquN47BHHDkWxjAJKUJBMothC6cjWmebhE8hNQCisBlUh4Ys7CytopM0Fewpg3XHfUfA+vP477X/ZWMS4NcM7PnVjrgyAT5oiwIjOxcEUJ6vA2MEx4f8/Xo6QGJE6oU1ARZqO1bGsfqrHvn1ptZp8STAbKZaF1C47By25fu/GaeGrMZ4185mtFpMvcyqzJ0PdamS6P3Ih4rY8aNwqis5wZ3vy6EApGKjgbV48GamKNRrlRyD0aPtUII3Lx/Thzkx/qsO2Y8fbLMC8JHWmmNjA5zoFqYqBZ84IjlIbWAsu6hyZEqzjx27TMekHufxgJZDn5hO9/+TIignBu1r+BTqAFMBes7iKIVA827+lM/BIgmtGX2LiQtzIKp8IJax8QklTflbDrqhXN9rrUsU+TwQ4FgLOVdQD3x/XNmTi0VFWfAgSwuKNot+/T6qLfNlcbpDygvPT8G3d3mmTq5UG8rsZ+EekKNOfUeH0r4gdSRMdtc/CHHAbgHyoNKEBTa22ZwqkRCHPJdBV
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(1800799024)(23010399003)(366016)(56012099006)(38070700021)(921020)(22082099003)(18002099003)(261009223027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?+Jln4S5SlIIOavk6zDBfcJ8c82PRCWjX/L0cf0n7dX+PRbs5QA7dlXjkRN?=
 =?iso-8859-1?Q?cqziMmht67soOHzpBkpMVZkXswAXlkRvq2OhNMn5YprXh3o9//tykDaPSe?=
 =?iso-8859-1?Q?SWh2pr2+hECO8hlo8Gg3IBQpH6W961J4UCHw3CIyVT2cLrLeLBDZMqWJ7f?=
 =?iso-8859-1?Q?B8tRbfCnzzAhbA561ynA6V1zwiSayL5R05XiKw7LmhwTWsxai7YGOBltct?=
 =?iso-8859-1?Q?LTV3aHFCG4NbjKX4xp7etoSqdiG1qehO9Cp/encOXqhzeyqXBXF1BH5VM7?=
 =?iso-8859-1?Q?MsexHinyBhj3OHN8sKY8NwtwoVlsB3a2Gbe+yeag4wKxSJBKHu+LRIAYs1?=
 =?iso-8859-1?Q?wX0CEnPoxorCxlPpez13KEvQV9fxGRgZMVMcaYr/5LrJ3aYtg6MgmCEDTE?=
 =?iso-8859-1?Q?SSFTHsAiKlSUud0nxOYjaqY0RDGTvtSAnUT21+Sleik2qb8MM8EPGc0L0N?=
 =?iso-8859-1?Q?OoShO1JMfEIOIm2Wy3Soc3xffrI8wbK96nQtCu1hz8PRJcbbcp5TSvC6EG?=
 =?iso-8859-1?Q?JjlSBqrpdxPzV9AH4GA0fPxiXWP0OWX9sBqHH0BK5IUis9DL7TupypLkFM?=
 =?iso-8859-1?Q?C9fYbuyvHuM0Z6zfAbMrfcEF2b5ET9JHr9GgQgr18bC7Ng+MnZsrab/19K?=
 =?iso-8859-1?Q?EEsiG5dPmc03F+loggq/S7U51PaIjspSDH3fkMgZ/dc5qW/9LNYK57iQ21?=
 =?iso-8859-1?Q?Lfq6vxeSIody1NqtdQbTtzR7r9Q61H4zjnqXjuRxDuv2rwrh8YgTpbs7Sa?=
 =?iso-8859-1?Q?+/sdJ84Kw34oSOxCspShCE5U1XC+jSeg50frE6x59Oj/IXgH8NYYrRYInM?=
 =?iso-8859-1?Q?jCTqgjOsudQ7t1DulzY9lAQHROL0/qoYZZXTTFYPRUt8pAev9nfCx14Yhm?=
 =?iso-8859-1?Q?mEe8sm6AsvxvATApmgxZT0qC92AiwE8DElkCiQZDQefGiFEc8aW+lzpDYg?=
 =?iso-8859-1?Q?upgTbfjyI963Ks5xFEvQqRd4o1iizCbVmS3ETPv1gY28CWHo1hz+1zg0TV?=
 =?iso-8859-1?Q?PCPqH8GdG60h9MvnHYUxBC75HIbVU60CukpuJqldMVDcrsBA3kwfNqEG1i?=
 =?iso-8859-1?Q?ih+QfhJL8j+oWkX1cpssA75E1gTL/JYFfLsQCgWtI27UFFNdirQRSezcHC?=
 =?iso-8859-1?Q?N0d7KYVvejJVQ/CHln4KG5zNbhFhDOxlbqZZd/8CDYLZNVXtlWA7TosRqd?=
 =?iso-8859-1?Q?wj6tFbu4R8vgwXjvbJDK+L/TFMm4jXgj0qjwFvN/Q/kv/pt3wlnOjh+fff?=
 =?iso-8859-1?Q?zCpt8EYVmrlkV+sj3fXnTD0lcMhFAyXTkKLs1tdZzDjXG6LicT1o1rBggv?=
 =?iso-8859-1?Q?k0JhP8fDxJB4fhmQgFZ/VwtjSiv1y38TviYJofFS0/nLSWVw8oTS4xAve4?=
 =?iso-8859-1?Q?LmFFMz4QBJB5VHUrWMEO7VbmSw3vhYlM8Dob3y2MHaUWyNzVsE1EXA8uRk?=
 =?iso-8859-1?Q?Xt8wV+cXMvRvB4mMivKFwTarnDyR1J9pVE5N+Myt56J1YAMGfai2i0IbcM?=
 =?iso-8859-1?Q?7ujGT87KC2Lbc1eaHaBDqs3LLYT0P7BN8rhzk7Y95XusRsy5l6iK07zneV?=
 =?iso-8859-1?Q?pDWWSWHVNXudDDfWEH97cplZZe1cYn4hJhNqmS6i131ItsqaP0rlohu4ky?=
 =?iso-8859-1?Q?86F+4tJpqu56cOHaefn+oh0QG6pjyqFhQegiR5+rNUS5zLwTSVrxrceAE6?=
 =?iso-8859-1?Q?bFRgWWDrDP6YV6H9P9sSYwHGsQ76B9vsbTxhkxqWNGM7thYaN5fAjYETUQ?=
 =?iso-8859-1?Q?KGR6sPXXAtQdrNz7nQ33kPFuNgcSGIWitHyj8bY1SBTaQiblUibCvu7Kdy?=
 =?iso-8859-1?Q?GbD3coFRTQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QBQW1bovUuoVVQ+/p+rlTKXfqix8nEza/PpMluZ+ajkfWSwE1QqxRmKHId57VT2ID+ks/9uvt4Ki4d1HRANFfVUOSFDlnrSiurHVPtNRpMCt0CNktf/XTEuK9ng1HjBGsbh0yrrPWp7F2xzLc0Qd7O2QNVKj0qDikl842NDKjY1V+uAYgCB7CtDdaaURBPgqSejadqYi3TSahY8tKnPwlICP7f1+Q0CLcT/D7hJfivqkBgZxE0C6IoyG9zAaee+xnSt6OtL3BeNppjXbPgTfbRaO96Fq/tnngBBoR3N0h/5ihgRSBJu9o35g4AjXaCPkFjfhCAfUy53hXCr/RCGOiA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d80ea8cf-7a08-4256-d952-08df66e1b378
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:27.3995 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EQCs9VOnEHh9OytvZ4iQjjih0xP2Gi25+2dgpb7c2yjDW3WJ5mSLoGIba7LpScGTviM7FyHdIvpi5/J3VrZ42n2yY/Ox2te5xiXkOLncq1s=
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

The automatic hub is now off for a new machine type. Say how to get a=0A=
hub back: plug in a usb-hub, or turn auto-hub back on for the=0A=
controller.=0A=
=0A=
Suggested-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 docs/system/devices/usb.rst | 17 +++++++++++++++--=0A=
 1 file changed, 15 insertions(+), 2 deletions(-)=0A=
=0A=
diff --git a/docs/system/devices/usb.rst b/docs/system/devices/usb.rst=0A=
index dc694d23c2..dc73c4048e 100644=0A=
--- a/docs/system/devices/usb.rst=0A=
+++ b/docs/system/devices/usb.rst=0A=
@@ -3,8 +3,21 @@ USB emulation=0A=
 =0A=
 QEMU can emulate a PCI UHCI, OHCI, EHCI or XHCI USB controller. You can=0A=
 plug virtual USB devices or real host USB devices (only works with=0A=
-certain host operating systems). QEMU will automatically create and=0A=
-connect virtual USB hubs as necessary to connect multiple USB devices.=0A=
+certain host operating systems).=0A=
+=0A=
+A machine type older than 12.0 plugs a virtual USB hub into the last=0A=
+free port, so that more devices fit. A newer one does not, and a=0A=
+device that finds no free port fails.=0A=
+=0A=
+There are two ways to get a hub back. One is to add a hub yourself.=0A=
+Put it on the command line before the other USB devices::=0A=
+=0A=
+    -device usb-hub=0A=
+=0A=
+The other is to turn the automatic hub back on. Use the name of your=0A=
+USB controller, for example::=0A=
+=0A=
+    -global piix3-usb-uhci.auto-hub=3Don=0A=
 =0A=
 USB controllers=0A=
 ~~~~~~~~~~~~~~~=0A=
-- =0A=
2.43.0=0A=

