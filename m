Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61A4606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=A17qzSZN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SK-0002t9-H9; Wed, 30 Dec 2026 20:59:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S3-0002n2-OH; Wed, 30 Dec 2026 20:59:37 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S2-0007ER-2V; Wed, 30 Dec 2026 20:59:35 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QlCGCISYQ368smOxgklpz+reGJ9OrrRlmNDkQAeLgGYDeQZSAkFDlrs4v8zSAo0x8eV2b6mtVCwur8A56btkU/P8+TgtPMP/w3ffyi9C35u4v+mRm07BFf1Ti9TfLKhZjk2rkOvaS5Dc3Lv0WpWwhTMFF6SSt8FiiCiHLNqbm4DNpt9sk3pEExSCLXbd4oRhUohAEOgucXmhkDhNOdK/PPtkEWSMwlR2DfL/SPMiv0BxYJMankAEEl2eOMoBhuP1OoHkS6Tkv32lL5sfN5OqfEcrhFKSfvOe2hnywVz0OZXxTj7g5or2SipLYxzMSspYmz0RRc8hhcsXVNwKArpzzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m7Lwug8hOsF0j+JcduZ0RbghxZtyiG2nsDqjDex9dL8=;
 b=pFR/fLiTshE9vKjziLdzVUOGGjwdoy0JfjL2fbF0V8KNBRJrHAaRgJx3CVOPD7caoRRHNRaOKq9kggTCkqHONN9PVNiBE/Ye9jPwetcizIgVUTwNG3NANXK2ACtiHvIFrR7CkUoJ2A4ibnGPM5MG3Jqax1y/eLtN3qvPlpcXU2QY2E3OkLtweKPMdBHMqoF8XBXrWM/TcONkDI0HGCprbt9aGd98h0fLWDKfWEgxAxg+EAZGJy31oWXPEXyo8KrhdGjYhkB1Kwwm3XrBmqNZOTd9CvF8zSt7U4sXqJ4XgseNbPbcM9vda/hRPb8mjy6gESpK8VJJYIYAaYORwsEETQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m7Lwug8hOsF0j+JcduZ0RbghxZtyiG2nsDqjDex9dL8=;
 b=A17qzSZNk0LR/N0qylKSu3XG5MpOZ93U3iEj+rygQ1hNkuyVaPO/hUAIu2er8/zyInHW7Hnet2oEztMQYqEmxkQSt8zs3iHCprWXFsyipMPaUqqj+ejDVohg+qggAnzLiA8WC2zKWpR5nDrMVoXkFgFCzgDYJJ4V2EQl5zi1DSL+JNx8UK4YY4pPbQogPOYhu56ohKQG5LoMYId/w/8zZjW/LCMNlx5eRcqZQ3QIbKOXxyp9wRz29EqE7Z8pBzHQslDBCan7s7XtSJ/zITxVBF4zQE4ZTEdh+Aeg9o46slYWNpUtLdV1IyTPxXfjVf1NhucdRZWLATeInjW5JXS9XQ==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TYSPR06MB6945.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:26 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:26 +0000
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
Subject: [PATCH v10 09/19] hw/usb/bus: Turn off the automatic hub by default
Thread-Topic: [PATCH v10 09/19] hw/usb/bus: Turn off the automatic hub by
 default
Thread-Index: AQHdmMqQzDPl3QgmQk+MLCLSSLxRNA==
Date: Thu, 31 Dec 2026 01:59:26 +0000
Message-ID: <20261231015913.1659458-10-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TYSPR06MB6945:EE_
x-ms-publictraffictype: Email
client-request-id: 43a6b10f-a3bb-4531-b462-388a2c16334c
request-id: f1b74ffc-0015-4b9b-9522-08df66e1b2ae
x-ms-office365-filtering-correlation-id: f1b74ffc-0015-4b9b-9522-08df66e1b2ae
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|38070700021|921020|10067099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|56012099006;
x-microsoft-antispam-message-info: Er/HDCfn6STt/J0M50uZXASOMW/R30uOmgx+MAfht4b3UrU0Kaq9BWdVYRG8KZoRjx1tT41bIh9JGKwrqoXjAQZ2VG1wFp5wl2xfwKncJS1/Oipc1nLar5ojQuR45RiIZ7p46qXox76b71H64HhGds8p7QLbgZRP7qM9UKtRXr0Y7Y9DuXN/WzYgseBcQOEF5xfemh+Z3ClFL1iyc2T5C5wFrP6DVbLsGCqesai+rS7LhvVBfI65ox9z+xjobVbNiCsKZeYmpYaGbR5CWbqYWDyHSlYSVqhsha1jiZ0QKSj0MzIQ/UTVPsWg/BN78RiV4aI7sWIkoGz+3MDGzgXe2T7Pl5QVfEpPE9QLGrwiV44pLzKnU5hR/G9PJ5vqGJqzOuLxvnhSSg10fCRw9ftOvj/PbKB6O7gRcdhm0ppd7g7BccA1fRUSptbxKB/t+t3NvssvSTEgHr+6qsdcs/nDijdJ/wN0MaAnfUhmUsLNF/EKlw++v93+E4v/wGw35+ga9ZEsXv6GTw9ZnwOsjJv3hFRD5qO8QWwLHveD0rBAtcLlDvhKQZL9KWrn7KpPNI5wmH8wrFut0bnTKsTP0/dQXRTZaFonXI1VzGlADD7Pw/PG3I09vWXnsaKudoapIv9YJHDG6pnT5lU416L3jJ2ueGUVHLW7xMPG5BFNSMNxOn/yfIeIzo+tHndbo1+vZZUTQv7yytsttnVXGq/pibIUm5k0aFsaS0KuUAxVZALAePZ4kez9w4HQ58f4Vxu3siKX
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(921020)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?GsA9jyRbpqfg2UwS3pF/6mPfk2fmYrprEY5mWPv4Q7kzYojbJpmOiEVTRS?=
 =?iso-8859-1?Q?tskps4sAYn4GNUQbBTD6FTA6NrhHlfanw8BbxakUQBy+R6bqH1TlG9+314?=
 =?iso-8859-1?Q?ffnxYn2dULpMKzXeV1I6ZkfosJ0eQjxby/1oH6I9yvTMdfP2CeMHi9nvfA?=
 =?iso-8859-1?Q?zNRG9CsCMXbXdlR4nHHY6jm+xqSYBM47xgfGwdNCFFgeZ6ZSwxNvwTXjeH?=
 =?iso-8859-1?Q?LKLhxizLG33To9OkgL/hhslvOleNdYEPxzeY6jKYhXoqiAq9b3iZHPbrxe?=
 =?iso-8859-1?Q?QOD6C3gJr7Yb0j4ezshd5w6WkpuKEZB1UHezZG/wvz06OSwRAxOuZbxkq0?=
 =?iso-8859-1?Q?3BTFc3MyUnsJHTG3pLVpeWebqOaJ4VW4HBe/uTTmd3f9Jb7XS+DhJOmSkM?=
 =?iso-8859-1?Q?pR9ZWB8lCU7l/1RGvDsQs21cC8csU4Gptzm+GcVBf8vrK8iBjvdnACWwPb?=
 =?iso-8859-1?Q?tivCabqW0alMxHsbkY6V+dQRAKi2P+8FicyalKaKfTdb6nnMdsrMWwfMh5?=
 =?iso-8859-1?Q?+dOmXhEiIfHBf+/UyilMc7GP8ALU6yyBRMvKIeXuJMRAE3lX6ncmun051X?=
 =?iso-8859-1?Q?PjS3yA+bu/812ueYrOfN6XGvF+7u7jHzNB3dayYKBv4VAuSoAU4yC3q8aL?=
 =?iso-8859-1?Q?dbhypGG1uMxYdpIPPSO3mI4nuwUpD7dSocwwRGICqv7EaJCeo/DyH1qTs6?=
 =?iso-8859-1?Q?5FhYaBbfmXQtz2OhD1fTiGKjvssretc2gD2wfhZCvO3KrrmN0xc6gSaKb9?=
 =?iso-8859-1?Q?Pp/bwzd3auzZlt59/UEP36Yv0cWh/iaar4B61sU+p5xSlrc2DjpNWneHXv?=
 =?iso-8859-1?Q?sh3gquiLWnsRzchP/kCn8Wg/QeEGnQ+y9OP0ebDqAOvYOGF1xzUoGhwwXr?=
 =?iso-8859-1?Q?9ADqlrrGcxV3KCLGbSyH0i72Bq+Bp2ulzu6gjkvK4s47O+67usDVisweHQ?=
 =?iso-8859-1?Q?g7897XhH5fRMu6bnTmk6623CNBx9UF5YqerbmAEmd7g3M4nPqtJYmOYKLQ?=
 =?iso-8859-1?Q?mhsJjRbKE2k7R2AoxVUxjansv/vjxNFyHs1q6YiIuE4yJe9XlUaRwiKNv4?=
 =?iso-8859-1?Q?c3UHbUeB2j4M18dLD+NSHbX5NNglqqy/gy+kDKyZtWXq1g47zEa7MW6PS0?=
 =?iso-8859-1?Q?0SXF/MYLAmR8Fgr0x2OG5GuxEiisAVDInOrKIsSClai9E+VmALt56bKAIw?=
 =?iso-8859-1?Q?GJ2EhJQqbXNKVtZVtA4tesiHYogSFXop943ge8lp0/5knaY4iayNFgVfKP?=
 =?iso-8859-1?Q?0dfVrpOPS6xPdwPadBqlxq0hav44Ttj+o2nsnEaelkJdhpKA7ZWWim8gTz?=
 =?iso-8859-1?Q?ZmimY4EvmeScShXN3hkA+Qh0B2rhk2HYjM4uizAl6DrAZ2z6q3y6kqyYDr?=
 =?iso-8859-1?Q?PV0My0tT7X48rNh+Lus+/CaqiRiXPLIVEEuSV1y7bKcBXS62ki6rDNKRZX?=
 =?iso-8859-1?Q?BzU4Yl7oxu6X4LndvhcRD0rDqErTp/tgd/OCbFeIjD0Q79bFiibYjl/LN3?=
 =?iso-8859-1?Q?JnGS1I7m7ezO6bg9E2dZ8XMcNEONxjp8wbjs0kQ8+ELDUW9zl8XeWzf3k7?=
 =?iso-8859-1?Q?t7syHD7PTSbkWUjE7RNYcGau4ef+K5rcLmvOFMbgyM+LlTWNB+eVIp3gXS?=
 =?iso-8859-1?Q?ip5AniYRL9i3nVWvR6zNNJ830fTxVrUHukWaAFNfwkeWEw5WuXojAwqYS0?=
 =?iso-8859-1?Q?d9eev50hiv159LTObAzzS/gbIhTa+WqjKTmvQzRpaXtv+gVDrRkDJpZM5M?=
 =?iso-8859-1?Q?jCaQhWq91S3+BnOau+Epm/3PsjBSXrEfqTuJqKgdPNd8wk55jyXKk3wFJ7?=
 =?iso-8859-1?Q?e0SwFUqc+w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fq8ksOE9GdVcoPLkhMNdF8Pg+bgMH+ZuNmI+5x0sVxMXejq4nwwPPWsMrnLabYGnb49VhKtyxBlTJS9YXjogy2BEBPZJZbzj+svkTY/2SdDfF/8gQ9WQkZIOrO+DDiZ/EQoSMnl9nFgyfYN37P7DtKZCFZiMu5xsbdEmpyhyWnaAedVozBcnCVwdFu2dkmZtqEQLPfuULVf7yqHy+fT0a+Y5z4rnT020xlZ6S+JIkOydOcBKUUzDoVVEeIoFZpvjnYoBDX9dJPR9iQUg2OaSn+jXLy5n8gU+88j6t0zQe07B9iyR2arBzYKe8c7bh5ZIOg1KlyBQkVRrwFsP/bjVJQ==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1b74ffc-0015-4b9b-9522-08df66e1b2ae
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:26.1154 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AX3Sd9sTxLlz7PU3Fe513ti8soyXgeIf74nDmCoLAuS3sLEPEkjc5H1gxltLulm1FdvUX4kM+zkD/LKpCC97OF3V4HMX3iSXZx4qxg5zUHM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6945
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

Every bus creator now sets auto_hub from its own property, or clears=0A=
it outright, so the value usb_bus_new() leaves there is never read.=0A=
=0A=
Drop the line. A new bus then has no hub unless its controller asks=0A=
for one.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
---=0A=
 hw/usb/bus.c | 1 -=0A=
 1 file changed, 1 deletion(-)=0A=
=0A=
diff --git a/hw/usb/bus.c b/hw/usb/bus.c=0A=
index 92f67de4fe..cd587db892 100644=0A=
--- a/hw/usb/bus.c=0A=
+++ b/hw/usb/bus.c=0A=
@@ -92,7 +92,6 @@ void usb_bus_new(USBBus *bus, size_t bus_size,=0A=
     qbus_set_bus_hotplug_handler(BUS(bus));=0A=
     bus->ops =3D ops;=0A=
     bus->busnr =3D next_usb_bus++;=0A=
-    bus->auto_hub =3D true;=0A=
     QTAILQ_INIT(&bus->free);=0A=
     QTAILQ_INIT(&bus->used);=0A=
     QTAILQ_INSERT_TAIL(&busses, bus, next);=0A=
-- =0A=
2.43.0=0A=

