Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494FB606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=KfpZ52WT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SB-0002pG-CB; Wed, 30 Dec 2026 20:59:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S2-0002ms-5Q; Wed, 30 Dec 2026 20:59:35 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Rw-0005aS-9T; Wed, 30 Dec 2026 20:59:33 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dVWPk2p40NbuFVddAKkDpySjtsHE6oO8ljFbKPLNg3vH4facIfnwZLP4HzgjANutc4oVoqRnCq1H8S7NBJrCnwJo+1+N5xKKaIBpvUM6qLqKX5PmSfuCwnZJXg4jfnfs2yR3EGYA8z1otMz3lUXQ+iULwcPtTV2pNM6GAcgk3WhRLRP3Tye+IHTkg0lO5UZ0FHUCcEvZQ2uJchOZq4x/bJRbNhZwOy69e71/SOxuu6+YL4vck4Uj/kE5s4XAFvsSexEik0R/H3g+Mk3g1ZMeFybsyV3NBrJyWTbvCB0iUDSRsQhkaQopbtENr6fh1KcpvIHNwya/NJHlgkgY2LGmQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t+iMLQF/AYehb5VJ78GU+E9zHQMY1bN+GoDhIPU36bU=;
 b=lw6EogmNrrkqPukp8haEllRSOUSUuk+EsT34lhY9JGqwDBNOfi90kfFFbtpSzyQLx7pbEtrHzN9xg2zQGipnkbR1NBmqxnHMk8a9qyAkQhwjMjdwzy01upDzkGJah8jO8YAoQGZoq/7rLKFg0mCrDwVYQlkoiqQUqwRgnk4W9MF2vdRRkJwgJR5bjPXx0CqUtCQbDF6aLNt3o5n3LRbzhN0cUSq2EnNBhYyStlnWKVcJxGQVNLjqNiJ6ZP5XZ/gcFMNW1sCAvKmfovL3KTWbnpxA4msmOSqV5FthE+auNE6UvsM40jsyG69iHfPQW5m22jO+pH7k15ZmjcLPEK34Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t+iMLQF/AYehb5VJ78GU+E9zHQMY1bN+GoDhIPU36bU=;
 b=KfpZ52WT+7icJ4OVW963dkbA/tM/wwN0o3jb2upf/3jgx8cokv1EzJmca4XigkrM1rzqTy8zbnd5tPIECjjMwP3NPUR65HJ5bgBxnc0d3JW6cOXdk50nV+qv5VHk9IsuC3SUNfwrb592xwbUzZoNXFs8LwiI3YK89v8+JfWbuR14sXTXr7onjM0/LA9ql2vgLnz300RBWyQHx5puxkG6qeW7uVeuJB+JCkTORqM+tCZr1lEMEr/nnXrbunLxi7X47OHEInGD1cYE+YTNQOsA9rFICalrBmt4NomdjctC7jnweWeo4AK8ADhlcI2grGT4lnXHVSIAYHbUMWqn16JPgQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TY2PPF7174D7211.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:15 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:15 +0000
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
Subject: [PATCH v10 01/19] hw/usb/bus: Add an auto-hub flag to the USB bus
Thread-Topic: [PATCH v10 01/19] hw/usb/bus: Add an auto-hub flag to the USB bus
Thread-Index: AQHdmMqJQM/YA8k+EUmgMUw6txQ6Kg==
Date: Thu, 31 Dec 2026 01:59:15 +0000
Message-ID: <20261231015913.1659458-2-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TY2PPF7174D7211:EE_
x-ms-publictraffictype: Email
client-request-id: 7f878b78-c8ce-4d38-8d1c-384d18e23bdb
request-id: 825679da-e97f-4dd7-9ec1-08df66e1ac41
x-ms-office365-filtering-correlation-id: 825679da-e97f-4dd7-9ec1-08df66e1ac41
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|921020|38070700021|261028144727099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|56012099006;
x-microsoft-antispam-message-info: 5TYtm6AzfsYBP/zXlmGwKfD4pmgqZ8dwFn0hIKQOKUphNViFyLsG4YlWabaqYhYXxnT9SmNPaUsaY+G34p4BBKe4aMsLvVFdRL176sJE7RxmclwrVBnGlAIIhrPpCR93jOgGplfGi2I0TuGK7bjvjxd6JSRat/8oSVbEQkiJ0nv2pOOwNmns12C0j4E5twcKyFPNBrJ5IMdvaXtUkDdVNFCPn7L8uVxppX1MUloR1VYhqOFD/sWl1bAREfX30eEYXLcmNK2xC7kdyk+0ViuDbqDBcCnNzwjThSIInDqkL2a07At9Vr17yc+lssdH6/dsZMRB2XtI8koGKtfCzovh5KLyf+ZriqnvRddLAoTA8U8FEfLySvp/6S/RC3JrqQfCmNd+G81FUajoMvyuxmzvpHDnmy62IIB5hav9JcltZx3InLYfIgTIq0JMB1yjIySN30gArj/+uK8VmeSqHGxACWQH5VImcP3lgjNuDVxeYxBdo8WcHf2LOvmudwONnmHLcGzOQtqGpHM28SH6YCvPMj5LzPkmkiOrIxXnoIgDLEsdZJ2kUPNawidRSXqpA18Nw9a0PzyDj7mPmDXyboB/3mTp1siyyuwwEb0unTrJHkGYYdKF0nCqdBHKG9qtLr+sLfvXULOUsowGSnsRcAwYAXfOUBIbcxdH/ol7Vtz6MkmG3+ZXpHuPdi0QTgnMTuRQJBUTFQ90DA3SFt6GLjf1KgAvVcMcXaO2llMa5U+gfwg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(921020)(38070700021)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?N22CnZpgXjnMVtTWGmhZy1oOZBgKg0EgrMFPtNugOpme6Jj35w9XU30A8u?=
 =?iso-8859-1?Q?oXbvg9zrEwPg8rAofKgsPF8FQdHdz5J0nZKJzKCHmGxqVd9In9/ZuyGQsW?=
 =?iso-8859-1?Q?xFJOgopw1imV2kyLwZYPbNz8jdHXDbK1OSrlYOjPMOUmhDIqXli4H/9+Q1?=
 =?iso-8859-1?Q?ZhNFCRu4YbKHu79hbaI8hebZCObTpJRxXT6YSexGOMzIUVK4fKIDphS3uw?=
 =?iso-8859-1?Q?sKzWibb1+b+zwKvT40QcWoIngyp5uPX/qHoVXlrDX9DXZDqU+JtG99FfDZ?=
 =?iso-8859-1?Q?XXo/CFxzFejCgLR/Aq30gW/gWtsA/mU7OsXJ9D1/vuYYPUEELrBPF53O1p?=
 =?iso-8859-1?Q?gGOdaPu0/0u0aMuryrRMyxSmtuEjHMOLaecHban3Vp9op+7/Yy7Htw+M8v?=
 =?iso-8859-1?Q?/VYSPsSv0sFetmxpNyV82/sxAZz2uZA1/2w3xdfKNcc0XwvK9VB4hLCAbB?=
 =?iso-8859-1?Q?vZHW8aCMlP5BlG8OEMl4iZkMYMkH3/VvC/7rLhaEjtEYqkYg/whbcCJQB9?=
 =?iso-8859-1?Q?r81e/GKylT3DA/EyQfRASXHWcg5rISbnhl796lj8NoqPs2Va0bnjSH5+Ex?=
 =?iso-8859-1?Q?lQQFtPUAmjExZaG4T7dStvBQPpm0LiHTCpOCLKIUg+xbW+00oMWTZ+alsL?=
 =?iso-8859-1?Q?5dFoqk+JGliIaPqAcSoimZPvU/Z3S/HuiBdlpmdWZKpZybW38yPb4W5ZKH?=
 =?iso-8859-1?Q?0zokn0XBcQ/WSVIyfiqUN54hs8sxBVUdpw4yCKlDlvQy8V4Zsd8G9Y6UQP?=
 =?iso-8859-1?Q?f/mVvhaPnT+xsHIxF7rk+j8Md1yndZVC4ZUjdlWWy1edhDZVV+fiTxjw/Z?=
 =?iso-8859-1?Q?/ZcXvj2KbVf1TG4FFMyYT+Rv4wc1ozrQstvOMSt1/xmbjMenFp7Mlq0K6G?=
 =?iso-8859-1?Q?st+wZl0k3wBsKMDngu3ADBvm0enp1QMYVkreZS4bQzSc7k/HlHyVvl+U1H?=
 =?iso-8859-1?Q?5z0lc1a4CQnnQ1SKE2xVLpffSwQVuGFVI9eesJFwS2ZSyEz4pRT2ISuo1l?=
 =?iso-8859-1?Q?iXgBXOvxF0hgglvGttITKxVkvmAVTisHrnzXVebk0j8ZyPOzayU41IbC8j?=
 =?iso-8859-1?Q?tjlIyPCQDS0dVFCkk38caTxFb9VaaVxV8aCQb+kOv1Qf1xjIXIYyn1YHiP?=
 =?iso-8859-1?Q?97SNN7HXNBIWryUby3RjK8xsc7Tsk8nNUsM6Ii+1SUXk2tWz3THjHh28qU?=
 =?iso-8859-1?Q?HpQkWcUvRh95Ck5mwPXWWhQtZoH3Bw4tYOb6Rlmn2FhASbdC4G9633RtVx?=
 =?iso-8859-1?Q?+oj8Arvv94NUJl8smzieH2HDwiw2/fO4VViWLl3Bjyl4DRvdDpDxFofoGE?=
 =?iso-8859-1?Q?JySn2u3GX7pfwPAmUQTbuSj4oKltq+Gtl3qK+Us8eF2UdPWksR4x4doThE?=
 =?iso-8859-1?Q?ujoeRfZF4m6of9gfpA41S9jzXRVD01VvLzGa8Y9fj1CQlz8owZBEqNaVfR?=
 =?iso-8859-1?Q?mkKvzze7DdQxwtaD5x/ETXsRCZ3LyKZOGnSmXozSFir1PGXMF9GrJvByJw?=
 =?iso-8859-1?Q?0N87jnv0EY9j+T8U63EkbkTagHp0NqnUF4CRipNEVhLcRvgU0SMhIRekKb?=
 =?iso-8859-1?Q?9QlEpM6vHZ+53CD7aEY1WSR2ofuo+Bc5vqvYy3um96l0PC8FEGCbGc5PFF?=
 =?iso-8859-1?Q?WHIogVzcQdV2yUo/Tl29kNsUvsMLF1Q/DG0o6G1SHRY51y8wldQissy2cy?=
 =?iso-8859-1?Q?zlvqTHeqZ8ip1yqaqS2b0ERjs7wiu+6qZf8F40gtyLBrqZBFtG0Z9+vn4i?=
 =?iso-8859-1?Q?S+roubphDUMeNTfXcq9x7HJQ9dHdKu4cyA2IvsH8GjTxxN+IfC3Q+NqUbc?=
 =?iso-8859-1?Q?DMlwijBGeg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DRde0WcY3LeOhYSusncpEODb06KPy7md6+hxBHhPurp5ZjkpHMZyv9Px0ZAUWkJoZSx6xtOICHhnd9pxU0hfY0BlOErms2chpxG5qRp1fQsIqaU10FB3R3pYliW92DJi8QNIZWHi68NiwpEChM6uFKkzNcgH3xrAUdx35xLfvukg2RDejzHy+lKaGBw/SEggV72uH8zF87HptjnDLdUTPxFbxTaPiCPr77gz7kKcFB+JJ+iqbP9qZWIXFClfm6ut4CahMqtUSq0KM6LwcF9ZEvJTJAI9+mtNwj4vrinlZzHiVERmelejJEMCZ5LmRmzZPfNyxm1YtkvFWQDQdltV/w==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 825679da-e97f-4dd7-9ec1-08df66e1ac41
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:15.3181 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9bp+mWHdV5vgCWfXQVcyulRuw6y9LSpv2rkG6WjeXgWDEl870w1h/ZA/O6LXnp6adsW/8fsa/hBNmw0JWyYjnhPc3R57I2UG23t16b/e2zM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPF7174D7211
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

usb_claim_port() plugs a usb-hub into the last free port, so that more=0A=
devices fit. Every bus gets that today, and a controller cannot turn=0A=
it off.=0A=
=0A=
Add auto_hub and have usb_claim_port() check it. usb_bus_new() turns it=0A=
on.=0A=
=0A=
No functional change.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
---=0A=
 include/hw/usb/usb.h | 1 +=0A=
 hw/usb/bus.c         | 4 +++-=0A=
 2 files changed, 4 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/include/hw/usb/usb.h b/include/hw/usb/usb.h=0A=
index cbd4711933..cc1d6d74b1 100644=0A=
--- a/include/hw/usb/usb.h=0A=
+++ b/include/hw/usb/usb.h=0A=
@@ -484,6 +484,7 @@ struct USBBus {=0A=
     int busnr;=0A=
     int nfree;=0A=
     int nused;=0A=
+    bool auto_hub;=0A=
     QTAILQ_HEAD(, USBPort) free;=0A=
     QTAILQ_HEAD(, USBPort) used;=0A=
     QTAILQ_ENTRY(USBBus) next;=0A=
diff --git a/hw/usb/bus.c b/hw/usb/bus.c=0A=
index 5cc5ffec33..92f67de4fe 100644=0A=
--- a/hw/usb/bus.c=0A=
+++ b/hw/usb/bus.c=0A=
@@ -92,6 +92,7 @@ void usb_bus_new(USBBus *bus, size_t bus_size,=0A=
     qbus_set_bus_hotplug_handler(BUS(bus));=0A=
     bus->ops =3D ops;=0A=
     bus->busnr =3D next_usb_bus++;=0A=
+    bus->auto_hub =3D true;=0A=
     QTAILQ_INIT(&bus->free);=0A=
     QTAILQ_INIT(&bus->used);=0A=
     QTAILQ_INSERT_TAIL(&busses, bus, next);=0A=
@@ -413,7 +414,8 @@ void usb_claim_port(USBDevice *dev, Error **errp)=0A=
             return;=0A=
         }=0A=
     } else {=0A=
-        if (bus->nfree =3D=3D 1 && strcmp(object_get_typename(OBJECT(dev))=
, "usb-hub") !=3D 0) {=0A=
+        if (bus->nfree =3D=3D 1 && bus->auto_hub &&=0A=
+            strcmp(object_get_typename(OBJECT(dev)), "usb-hub") !=3D 0) {=
=0A=
             /* Create a new hub and chain it on */=0A=
             hub =3D USB_DEVICE(qdev_try_new("usb-hub"));=0A=
             if (hub) {=0A=
-- =0A=
2.43.0=0A=

