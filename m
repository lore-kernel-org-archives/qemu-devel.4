Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23A8606A685
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=RZ2lYL8E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SP-0002wu-Uq; Wed, 30 Dec 2026 20:59:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SG-0002sD-K7; Wed, 30 Dec 2026 20:59:49 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SE-0000Ku-E3; Wed, 30 Dec 2026 20:59:47 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O8LY8K2JVB+ROCjIA46nd8cnhCq+Lok0N3vOelt5P/JQGW5VIHRTIxAo2NgYx/ppI0k9atzei173aGreOuVvDR/8U4LO+2Po/Iysf8mkL06TBzt3R8+1FeeMYbaCHTBExNxAntkGRJ64FGqse5bxRrhKmzqfTwWSN8R7WHgSkVYelZ7n+AYTZq2qJcY0PGvp7C0qixCX0fARmt5hxj/JaJq+3E9DelB2w/XrnkqnR6DnrVb+mRBZlWt3NKFUNYFZct7tzkRqLmM6HeQA1IVrFicULn+8qUrL8NqNi7cd1bGtYooELDVuc0o+6nAzJGSdoxF+lopvUe86a6cuagHaAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JyKnVcNB9bb9Oppe6x9bCVeam2Cwo6wbpr3zl72AnQA=;
 b=lTzV3HMSmy22rxutbJxeK0cI8v+c47cFrgZGPXvc+ydXyxyYVaG5XVcZTe3u4dLHjNRTxHkFnezNJTI+QE1DBbB1/En0Z88aKT8EEpUy9VHR2/2ZY2sWiZldZsHqNz0nycGXFdnatBwCagWu4cL7lLXY4TAcNax+mdXdY64zY8D6PKbh+/HCMUlN+xjvSIYkXrUXuyzaY2mOicfyBhufM12tfeMqh1SptfXbjNzLcshKkby4QPEgkpCSscjRmD4kq++SXN1V9WXHgseZD0Xyr2BV61Z2R5XdqEvi0dvpY9qgbbhEkoZq/IHYC4IZtP0/NhmohUvkFQ3IZUiCaTDUIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JyKnVcNB9bb9Oppe6x9bCVeam2Cwo6wbpr3zl72AnQA=;
 b=RZ2lYL8Etb6yu9Pc/FP8+TaL7Tj1qG8tRomac8AKW9i4oDJmKqbHVd0jdBfiuAxA+htVxRX2ltdtwNU4qneH09+l49FJWXDDgNk6mpVb4zdzx2200oAa35X7VmFHeOXtJqkBqq5krHlvlLoAju+skIc7ed6OxgGPlc+m2vCxlbjSd98xSRi+f8lZDgLMwyvg3OVw81VB4SP7DpERMsQ3k14jrhv/2Q4tVG0KK/DPLD5eF8XyAoahD/GRhdnAV2hFQN4E8XzGdULbrDV0uR1EOk1HrCmpDwdNbGivYx5tFl7KhZCxWkQm/oyEVMXIRcKpKK+FCjuMYy/PQm5nJEcUBg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KU2PPF05820AE09.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:40 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:40 +0000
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
Subject: [PATCH v10 19/19] hw/arm/aspeed: Enable the usbredir server transport
Thread-Topic: [PATCH v10 19/19] hw/arm/aspeed: Enable the usbredir server
 transport
Thread-Index: AQHdmMqYMnpbwQCUaUG/nOXxDQl18w==
Date: Thu, 31 Dec 2026 01:59:40 +0000
Message-ID: <20261231015913.1659458-20-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KU2PPF05820AE09:EE_
x-ms-publictraffictype: Email
client-request-id: 782c9433-e68e-4400-bd54-c23886491425
request-id: 00fd3bc6-14bb-4dd1-d0b6-08df66e1bb09
x-ms-office365-filtering-correlation-id: 00fd3bc6-14bb-4dd1-d0b6-08df66e1bb09
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|7416014|261223233116899003|18002099003|22082099003|921020|38070700021|10067099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261102123227099003|261102130727099003|261026140227099003|261009223027099003|56012099006;
x-microsoft-antispam-message-info: wcdDxPWsDFdliMZwOU4DqANGmFK0zi8MlnIfxap80D8v6WP/izuh4jscwWe4wfw+WW8Ju3Vf9uINcuNzbfDEN5HdxCI43dl2kJgstlDohPimQmdEJA4KyGMTSWBkyU7beqkLSw8fKQneS9LfRgTP0a8CgMkxkYZ69vbImJKhWabtavllhZh6f0DjeD0KsDnCP4zAUtlxbefTLhW7iznRb5kQaW0X7PqcGwvhfT1WAb9inmXgpPRDiIP1ZHn4GEbY3w6vzfiLFIAUyOtFPB26teQah1ncNQnvuF+PR9vH7vpAE4TXKud3jjOSuZSoN44Qp4lFLDcONCj9PVTqqvlpnDXM0chZyiB+r2j3WnuQgFKvi5tXUZWRntpSFPkrOUAdPR56K3m5zbZzan5eWHbIt1SqhnQrflB6mV69mT7u+ryOlrSM0/lWR7UbUIf2R/Q2fPRCsj4UJ5qEItqwRpWjRmZt7uXGG8/H+vwDHpOiDAETJMN3eGdTyVELwb+yWEAxyQvwyPxrSRwOlC8cuNU+gaaP38aotSQaQMZW1NVUYhJ/X/mlcqJ0H3VC1kweaeVJF8d/x/XgmuN0pk0rUwJRUWkITcbgUjEkb2o+GC3BHyQD4/FYdCa95Vw2TBT9EjW550DRmehexBd8vwWkk6zJoHlug308+saNcwzhoYI0qCcc4MhOtuvYvMudWZe0tHeSuIjeh+6o1r0KElDVfwc7gSlns4I9LwtsmUVsd1btWRBfXZ6Q1sC1DEGNhPoZIvoX
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(921020)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261102130727099003)(261026140227099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?dmmMbMTw6Rl6inNePpvLdJ+yXfSR5+FFX8Pip1DDOil50OeQrmkerveLP+?=
 =?iso-8859-1?Q?aJrNRRWEGM7XO/y3AL1a69bGFBibasgvx8o2q3v67L5MM+Itgcq1UECgS6?=
 =?iso-8859-1?Q?RWbxfXEigeY5XUS8SBXDe3kegPJ7bXbtssWXoncp1IhF0h1lqEmLBLssBV?=
 =?iso-8859-1?Q?0TXqpnACP74RFitvJC3/bfCBHULLhXeAkVOuMS24mEXSK0paDxr/QOBsfp?=
 =?iso-8859-1?Q?4znL4Ca0kchB6ysimWEAd0IxXLohvyuGXMfLsy+zt4P87mkc3cBYpUZQ1l?=
 =?iso-8859-1?Q?wZaos45xrAZycmtwdse+UdpalDSdYaPMjOxExuJxkc5Rf41uDRig1gk+Ut?=
 =?iso-8859-1?Q?ZxXDhnhFGedRKn0yxXb84KhdRuawShNwP4Prf/64oh2gvxqtOF7Yft0GzQ?=
 =?iso-8859-1?Q?urEsqpj68ao9FEXr+Lgx+DX6/7jO4OHTPHuCb7KNBDZF4XWMCwMc8lBG00?=
 =?iso-8859-1?Q?WfBTsBApmOObiQSJQahZ2cd2p6bi7eZix/2eT7MzDcH0EYWkQwvXpvfXDO?=
 =?iso-8859-1?Q?eRnTo8GulcmrTPEO80px7xCjpUYzyKb2H0u5s4Uxz4+nqEz1S/ZDehxLtd?=
 =?iso-8859-1?Q?HnFxIMMG9bH2IAfphbZ/wt1JcA5ob3yYou5um5l2FSQotg64M8l3kxSUg6?=
 =?iso-8859-1?Q?IW/Cl/VKjh15U5xUSEVt6X40v7ZSKJV3jxeZU4pBEK/BOCadmYKG8qmkiu?=
 =?iso-8859-1?Q?8po4Sh2kNUL+8RDxfUkEZVtuZA+tPANgT4cFyPwepfKWZcEFiQUVPOC1VK?=
 =?iso-8859-1?Q?mRIkoB9/4yt4ZajHWp1ilzWD+SfCkoRyZwdpHr26UcVz56xgysGPoEMeTy?=
 =?iso-8859-1?Q?BaMuc6xUihT/AUeRydg0hMplCgcL6gGYx22NVWESs9Z7Fw/hh1jlx5geIW?=
 =?iso-8859-1?Q?DUDgDmcANMhSI5KdjEd/hJV10Ufdt0cXAmcfCrDVsIZOdXFZJf7SuJqzU/?=
 =?iso-8859-1?Q?1b3ar2FSzHHsN/BXbL6m7Jhv3wVyw0GoYGXOcEWtYyizCbQemKLS/39oi9?=
 =?iso-8859-1?Q?ZWODL+1/UMzLrayeoFPVycgUH4iA2vegw+0qZWRYo12LbAGzunsyYp212s?=
 =?iso-8859-1?Q?1QzFHOElRg4Q+uMEyIYwimWaljtzLWKypCFihHN4ADjKogelLxB6sNX+fB?=
 =?iso-8859-1?Q?K2b6nl6trZGQb1SoHMEduIs7dxp6DcSkm916B7No7Jo9Jsk0ltDY/RM/bV?=
 =?iso-8859-1?Q?8r+90He33JDECDCqHcQ8ogTmfDcDHI1BrR9NO+O5LfdtShsaoylihr4Bx3?=
 =?iso-8859-1?Q?OQ6M3sEHqLwveJLvSMMIEC0dyFBoDHIUgIIg2MuvJ+jCRxtj5BvwHgKxPe?=
 =?iso-8859-1?Q?UVPRPukVQyWea5WuzXxiYsHahcTr/uta/3a85SFw1+85KVCJAjFZt3g2OT?=
 =?iso-8859-1?Q?/DlwiebVuYYqJHtNLorxfB46UYMiKHly7riqVCbT4aq1Oqsnv3rDN9ASAT?=
 =?iso-8859-1?Q?RW6tDaeB7v61Gw2SyLpBVtb+xGhVV2Qqpkce8Ct+yZEGgH5F3yAGBO6Aoi?=
 =?iso-8859-1?Q?LNqnnw96EkBRL27QrWsRdnRAIX1XfqzfMflJNJuRmTi0sqEgz/aGOROI3C?=
 =?iso-8859-1?Q?yTSfFz1iPkD8BzraqAQNuhDBBSFF1VeV/U2RWDhjIVbBZAF5hE0D+g1x3i?=
 =?iso-8859-1?Q?DvswsgR0ti+W0pV/YC2AXxlyz+6mPI548GPKQBrpeT5GKpznwQKAm3v3id?=
 =?iso-8859-1?Q?T7ZuSKua7AYEgq6j9idEX9OwNV5XV8Ikw0QN5rNAfo3/P7kexR9chuO2SB?=
 =?iso-8859-1?Q?1TG4Ga9QbPq6COkjbGFsT02ZOdHA+t25kYZopk1Ofyn7FisqiCGTZfE6JV?=
 =?iso-8859-1?Q?CLXTRD5jpQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hPe7+61urghpgYVhfUfygrgNHOYbFKi8iUbpFG7dlc7q26d0aWirEL+vwsdkoL45wj02uCjCrAahipWRJXs3eRCNnxDVZmrUOp9mYg7JSPDW8ubTmWkBMiRcHTLIm8MYF9jOA7yKA6aC9NXW7+oakPszPslhQO2M0iUByLpA7keKapBa1wNwhEOWzG0sPG70rYVnaO4+Aor+zIYtRbBhtUZ6sH67sbbFWr2bswEuy14+H7TCGocZkNrQtU/3M2kdG+xwGCyAleLH8JQq+cadHUVs0puG7TKsfrHQu5mk9UDhIBmMnL+U8f66+qw7XFF42VpIx+ok4wMtxIs0QQPocw==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00fd3bc6-14bb-4dd1-d0b6-08df66e1bb09
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:40.0992 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /UGWNJJ3Ds2rDRrMOz3ea/L+mjltvHcXsFPlaQjtlSzx9s9UFxlpR3Fzkmwb+A5600DIg9kzmHjlzLYhEEvu+lmnRuK6RLMFvPbmnXaWtRY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPF05820AE09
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

Let the ASPEED machines accept "x-usb-redir-server" with -device, so a=0A=
UDC gadget can be exported to a USB host running in another QEMU:=0A=
=0A=
  -device x-usb-redir-server,id=3Dredirsrv,chardev=3D<chr>=0A=
  -device aspeed.udc-gadget,bus=3Dredirsrv.0,udc=3D/machine/soc/udc=0A=
=0A=
x-usb-redir-server sits on the main system bus so that the USB bus it=0A=
provides can be found by "bus=3D<id>.0". That makes it a sysbus device, and=
=0A=
a sysbus device can only be created with -device if the machine lists it.=
=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
---=0A=
 hw/arm/aspeed.c | 7 +++++++=0A=
 1 file changed, 7 insertions(+)=0A=
=0A=
diff --git a/hw/arm/aspeed.c b/hw/arm/aspeed.c=0A=
index a7cfbd6c5e..fc27ac1788 100644=0A=
--- a/hw/arm/aspeed.c=0A=
+++ b/hw/arm/aspeed.c=0A=
@@ -409,6 +409,13 @@ static void aspeed_machine_class_init(ObjectClass *oc,=
 const void *data)=0A=
     mc->no_cdrom =3D 1;=0A=
     mc->no_parallel =3D 1;=0A=
     mc->default_ram_id =3D "ram";=0A=
+    /*=0A=
+     * Lets a UDC gadget be exported to another QEMU instance over usbredi=
r.=0A=
+     * The type name is spelled out rather than used through its macro so=
=0A=
+     * that this still builds when the usbredir library is absent.=0A=
+     */=0A=
+    machine_class_allow_dynamic_sysbus_dev(mc,=0A=
+                                           "x-usb-redir-server");=0A=
     amc->macs_mask =3D ASPEED_MAC0_ON;=0A=
     amc->uart_default =3D ASPEED_DEV_UART5;=0A=
 =0A=
-- =0A=
2.43.0=0A=

