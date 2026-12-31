Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE24D606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=TG2FyAbv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5TZ-0003sb-D8; Wed, 30 Dec 2026 21:01:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Sa-000362-FM; Wed, 30 Dec 2026 21:00:08 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SW-0002Rn-TX; Wed, 30 Dec 2026 21:00:08 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAkmm5778oocpeKaNhBO7YhxekixQgL4fNEVBz+MUzER9x62WjSK9wruoEEmMw13bCGX4KBJSgV6vhPW0fg5ZTydpgzZd8lEnXRkASku12lyO9IC7NeopFSYcKtp4L6vQPmd6UtDKPox1PkktgJm/yR4abOEnOpUU2wxQe71BqavPk8sEcTvU5wI+T1JC4lz+llocEeQ3piP9o5uaUiRuVX3zGNEQlqWhXoak4JP3NDYuxiLX2XjUeeR6nk/bUu31VkEVFb0IK5Oiee4LaLILvKkuCUlY17bQ9l0CHG15RPDZ68ywp8gJRUEVzt2nYo59k3WNIqzKarnV2ieFlIWbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0i+dDbnhs/ipwjDDII73SF8lfh+KFUTrj5s7rxXYH0w=;
 b=oHvfsgqI2smwpJ+rOCN/gOMsZabO+9MCP5WwaP2XPm8+RBag70KERZ+PYaD5367pX2/Kmwh0fKRHg19Q2gXfHxQEvNBue3OKEF6jMLuIip3NOqdbVSYIWK7kBfnTU4zdwboj55sUd8aQqyJTWw/SjUR7myy16ee+F9lJwlUe2Bkh1k5mnULwijrmY3zUW6QEPfsI6uRN5fRAyuVzLKJQcIiAjh87gHBbzuBrfduxUxMNqb7ijIphqiGHmcq7m3v5UUz5dvlrNZmb7yK/udriJ8jA2V0VXMyNO+jvEKTrNbqOSVc0kGr4hp3kgnDE07IGYxiKgs0AD4doa6AbjnoY2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0i+dDbnhs/ipwjDDII73SF8lfh+KFUTrj5s7rxXYH0w=;
 b=TG2FyAbv1JOjK5Gxuf7/6PcOsx0i9sl/0h+vZ4ijAGzWkQeFUzkgVFrCvt34je59sVQN8/fu6swZCE4zTPlDsYRjWkcvNAb39XztyD7LWe03T28RQuZW+YQG1NhggUdwNmEVBQvFTs+oezo/YtqDdisqYY4HgF/yECku0WGcA+NerKKH/cISF1NnLpaqNMq9vmbMA1R8aLgrlp/X+WKvPpW1opC5BdJW+/WXXciPbbTyuaSm13pIaSQIsbq+D6+xdXlAkKvkd2jP5X5qaLs1QV7eC4ILLlO7858CkoXw8Kw1EPT2DjqEekSPFruk8UGpLhjEJyWgfFLfzvaXdLxgtQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEZPR06MB7003.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:23 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:23 +0000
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
Subject: [PATCH v10 07/19] hw/usb/xen-usb: Do not insert an automatic hub
Thread-Topic: [PATCH v10 07/19] hw/usb/xen-usb: Do not insert an automatic hub
Thread-Index: AQHdmMqOxf6z3oTgRkGZNl7VEH5Y4Q==
Date: Thu, 31 Dec 2026 01:59:23 +0000
Message-ID: <20261231015913.1659458-8-jamin_lin@aspeedtech.com>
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
client-request-id: 2bf24c73-cbce-4676-9d73-50c8c923eebd
request-id: 6e9c37e1-13cd-4732-fdc7-08df66e1b114
x-ms-office365-filtering-correlation-id: 6e9c37e1-13cd-4732-fdc7-08df66e1b114
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|1800799024|23010399003|366016|56012099006|38070700021|921020|22082099003|18002099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: VXrVzdUGbtkO1BeuXwvW9EHTTkp9sZYgspcATV6JmfbEnF8lx0+r8g8JcCT9kk6mdEOEbCfi67P24qGzdzFAgNhTHuVykEw5kjWBeYFr4ubyvdLbZO/H+BOy44Y1tjr8FIeN2wda25Iv2Xssdw2KqhKdz5O1gGylVeYWNKV7tO7E97ATbmjEpyyoiV3saHTAsgEgjyVBSFIl7h5eRI3LpBVF/igA3rW2PxrO7kSz6nHfGim1rIvWTakH1tjT1haR/etqMEdb9bB8fWtXwC0c9CNMPKwDqsmQtA5/kjUY4NefrbdmUkD5JcF+l596j8kQ/tXiefp6uKL//kxhop+T5uDNDB2LrJFPNL8tAeZ2BsmTRcAgArjuX9EYkrYO4cvITH+dq1RQ1seC/fsknbOf5JX1xvDlAtJ7cEKqn6SoYvRf66JKVC6gatjiFGZj8Uxfj0s9QD+7moxl/rO2qxp/ghATe3urix3gsVI0WB06SJJIqmFStTSGFjkkujQK3q2LKBvR1fF1PdlJlM4T5KVw+CnvZRYb6fFCSUMLOLZVnz+NKatbY0nvrrJDVIC+4f7KHJqe7Sc3buUSWmvkKl7FPLxVhUHoAuVWP0FUgd4xSr9fWsJJO8OgliVUL0jWpLoAx3C4OcNI59AjjNOZfJsjAoFY3uia70uAJ6ybNH1jgPh27Mw8PXOpDLU1x6tfyn1IfvLjZZZ8rBTUYggVv7Sg00mZ1U8ptFk6pQnjjjJAtMuW6gMDVaN1QhvmPkD+eoaR
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(1800799024)(23010399003)(366016)(56012099006)(38070700021)(921020)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?0NeYHojW4sHPzc/hJ4n/KQPOeTnczeColckUAZTBN3JRuTCGg7TwlGW2T7?=
 =?iso-8859-1?Q?Gc/L28z5uBo4Q1UcbOzqmnsojaH70n5qw4BGjQCZ7SaoEabV43gdc03yTc?=
 =?iso-8859-1?Q?47ws2NaEYna9QJ09M7epWuBiVnPeTP9uXJPBehqvqyWrPiG8U4xszsufgJ?=
 =?iso-8859-1?Q?9i3006y4OzCaa0g+eHfsJEUn6WCLe4SSchgzO0gPOo532130TT/koo4aaf?=
 =?iso-8859-1?Q?1KI3Kz+fxutPC7lU1FuETzTTtUlwv/NuBpxhnkNJfIdB1j54jy9gV1QyKf?=
 =?iso-8859-1?Q?dPPZrRuUb4+D+NxYXg0DRvm0JQ7vw5h8aNGdkE2ATQScnEDgrJolTwfwyw?=
 =?iso-8859-1?Q?OCGHT1u3nxkVqP5e1c9bCtCmW5DoCiiGGWtZJjHbFlN40i2OcVbQB7U1Pe?=
 =?iso-8859-1?Q?EhbnzAZE6wWPXNwVxd+M/qcIixEF82Bd/TqIhU0cxkqtfkTl0t3U3X5S+T?=
 =?iso-8859-1?Q?puk/Op/uY2n01iCGKldpN9dD2dSanDHoyReE2vsh3oCzpbskARUN+MMzxq?=
 =?iso-8859-1?Q?jyJj02ryMUnZlLKXzIJ+lbmUc9SsPWs+gn/V/NSBxypkWGeP7J2CfPa9bD?=
 =?iso-8859-1?Q?19NLABR+mxqRynmEqgxWWjyDe6z9duUUfLBFQ3SkFmOQ0G8Usv0jHf+R5j?=
 =?iso-8859-1?Q?TwPWASpgMW4P0izaGqGpyc5L8BljGK6n6HG48w0FcxudEz/emXxAtkqX7f?=
 =?iso-8859-1?Q?vIoRQN9M2cTHwt8NkkdD6sfIqWueWXkZQG0m6MpqcQDu6NG9N9zZa0AScs?=
 =?iso-8859-1?Q?zREc9lRYvcND4zE1nL6P0rDI03W/TA+70yVWOrTUQk7Mm9fvBXgYl1cEGf?=
 =?iso-8859-1?Q?fzKsYH17yqbw7OzMWgtTD1w6CPGAgaahRyBDD7E4VTpHObkHqYHB6VE+p0?=
 =?iso-8859-1?Q?FTOifX19Wp89TNmjXtQzc6dC/rLNFgu5Y+XvjmiZjqU+KBhgo4E3rh+1Vt?=
 =?iso-8859-1?Q?nd4M069ktAZ71NBjjJs4F+2o+j106acz+cntrgZ+oyxrneVgzAcxDcKMsw?=
 =?iso-8859-1?Q?CsN2MenAajbQyWj0hjE5lHYG9GjXMOKB3EK7MhCLNAfd+HtT4q4Bn2AsHq?=
 =?iso-8859-1?Q?ib+mUPzXBhzzPvnClxAyKBG/2OttgvnQ98R7ATgjo4W8halQB5C419HmyZ?=
 =?iso-8859-1?Q?3Cpe4ITP+sbInotJP89if3YMPJrgOKTpVXflwnBynAnbJ/AUkCL4ITENSQ?=
 =?iso-8859-1?Q?5YdcIoOICdjLWjHx8271ufzoqMZjywB0O5w4dqbRVAFBjWYItw1V/hm5Wa?=
 =?iso-8859-1?Q?VeCXz1rdjMSwr0u/Tz57Fvx433/mwfLH4bYLgRGB23uA8zTMSd+G+6OXZk?=
 =?iso-8859-1?Q?bThPY4nR5EmN13iG5D0SilBrY0OYlz8y+OCH3ysqvAWO/uD2FvgR1ZDDSP?=
 =?iso-8859-1?Q?lDej6buIUJ8Z22zs2PV15a/zAArMyfsYw9EYISV2OyFEC2bgmr7ucqIdeR?=
 =?iso-8859-1?Q?5gkc83SnBcFwsMVdotuU2yGPQVVuCrZ58qVpmGZ27JciWa4LV3ir/qyXmn?=
 =?iso-8859-1?Q?VFngvGrWcY12NAJqwZEP3lAuzRxfwx21/TKK5QNc39EpZ2RUnADZ9aePZY?=
 =?iso-8859-1?Q?HZQnCJSqTDRf7W65Eyb/sJjIHA45ECxMkDrAcBsd1Cb0s+afQagjff7tDp?=
 =?iso-8859-1?Q?J5twlaE/Q2ma8UIEbwOJ6HHRGuoDIncejqWgg2bFGkoLS+wrsDG8/D1kqm?=
 =?iso-8859-1?Q?VkofzFHxxxzIUVmciPYN7+7uzSqR9juvx1Kr9w/7bgvK05nSen6oMLKrDZ?=
 =?iso-8859-1?Q?if2qYRUPnOl/0Q0q1XJS0cfMRM9T2Klmfi34rZRPjLFGlmgOGTWFhn/RTK?=
 =?iso-8859-1?Q?bWki7tVJkg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: bBE2gkQ52fphwmFhxv3cg/I9fAv92C1jTyKWkU5K8j/Qri4Y8fMY4lPwM5zXiyJW0Wqo7fGLCB9azI1EyERfg6quR86DY6Z49NuyuHwWLUgasPIz2YTKJvlkbMwSmQQnz1c6bEM3G/clh83aUya51wE4P7CHKuayEontUu30/Ygh4SM3ebuqdKKoFMhqkCjiGVfp0hNJMVxP2SmUgihl729mNGk9hjD4WoZnXmA7lpeVa2d4Cweq7Vo9XdinxMoVCe+L0S6XJ3eGvD12RfEvEmdv0ZYD+URuJRaojR+c2Wk50rfGAv51xkJSJFyFzOW/K6G1r6Vi97y7g8BH+TyPig==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e9c37e1-13cd-4732-fdc7-08df66e1b114
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:23.4499 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WaYpAtHFyomENX3fBCY/ZUJSxuCdLUWcvTfyGl2Mlrpm/N5lnF0YPb+EQUZkpEFtDAL+vU/W93Qc50O/NJ7RinSA5FElH5kfU5tvc3J1I7Q=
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

xen-usb gives every device a port number. usb_claim_port() then uses=0A=
that port, and never reaches the automatic hub.=0A=
=0A=
Set auto_hub to false. Every bus creator then sets the flag itself,=0A=
and usb_bus_new() can stop setting a default.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Acked-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
---=0A=
 hw/usb/xen-usb.c | 1 +=0A=
 1 file changed, 1 insertion(+)=0A=
=0A=
diff --git a/hw/usb/xen-usb.c b/hw/usb/xen-usb.c=0A=
index caf9efbb77..5d1dbe6b1b 100644=0A=
--- a/hw/usb/xen-usb.c=0A=
+++ b/hw/usb/xen-usb.c=0A=
@@ -1023,6 +1023,7 @@ static void usbback_alloc(struct XenLegacyDevice *xen=
dev)=0A=
 =0A=
     usb_bus_new(&usbif->bus, sizeof(usbif->bus), &xen_usb_bus_ops,=0A=
                 DEVICE(xendev));=0A=
+    usbif->bus.auto_hub =3D false;=0A=
     for (i =3D 0; i < USBBACK_MAXPORTS; i++) {=0A=
         p =3D &(usbif->ports[i].port);=0A=
         usb_register_port(&usbif->bus, p, usbif, i, &xen_usb_port_ops,=0A=
-- =0A=
2.43.0=0A=

