Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA421606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=pHVWStJb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5Sd-0003Ar-6t; Wed, 30 Dec 2026 21:00:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S8-0002nz-1v; Wed, 30 Dec 2026 20:59:40 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S4-0007QC-G1; Wed, 30 Dec 2026 20:59:39 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vZYvhdELILbosUrq+LZUST2IZNTGFi+lpyObbsZkdvRl2gvDy3wHMXMRYJjiCNaP+wqw0RdGzcCl1GHx1T1uBlVVnBctlYYX1iY5s90Irf4ahyAvXWOhssytsk2EZUbYXYGvkUZZuKNgghWodMMayw2R09DA7YcWiC760FTMF6280MCHBC8vAZZYV00206PV7au++IyIsyOvjHqkXcNBhGKDZipAa6pHgtKmZy2wHRbz+gCtPxwNYjfkq1KlPYeDC8sLBpy1ZwrwQNS6id5LHVQ0OREA4dTMvdTmVUaiA/u0SCThnSr1M9GzWIagZ6Q/wtGpLX23cTtHrpd/iAVN6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tszGa3B7R56eP45GuyH9+qTR7/SwX9ttjm4gs6s+ho8=;
 b=BdjLr3FiFVIAzUHuGyxmVgtQaIvYS2lMPeE23ibMT9aTp1eM5rSaoFQHjHzqS4s0LR1M0zYT7LQMh39sIFtAGkuu9gbp33GTJbDAhzk2eakcRCQeJ0F/oiDQDjEUwMaQYpn6w3iZY9VzSNaqhbmHksjlo+jCXEnjCqChmmyzr0Ks4ptvAYShlVHoLbgycYjWjuhvpAyY6zixZW2K4YSmMm0hr/wYGSekUHo8+mf9d/xXY7Ahf3Z8uV2E1Nms/pMTDYB7JovoX0kt5irn6ImRCCTO30PX94R2dPnzbuDhL2EeyOxDzC8dd9dM46LBtoOCj/c/jZ//vHTYbA8PiCeMXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tszGa3B7R56eP45GuyH9+qTR7/SwX9ttjm4gs6s+ho8=;
 b=pHVWStJbtIoHAb867FSj8quxn8mKaO+DFwek003aYpUuWFmljmqUUiky7IPlOOEudILPARjbF9y+S2MvPBHYothB3qnCpjn0GvLzutGjr+g/wcjQEpZABUadW/PfL4u+8BCV6VNpXClnqb2M9u+4Ky47gXWmHIGhLYxF9IMx27dUKzI81WkpE/KzhAHYRx26d4hK+kvy07UFhdP2LNgunIgWNIOfrAkhQ5ZjHgCulmn35pQfo+2pQfY4uY0G3p1JblqzBdN9LSMQJbc/NSP3bBy9aDkDM9kZ051KDQd75+GexHhiGlFLO2bYd1nNSMubfwCYIYolkv4gg8+BWZie6w==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TYQPR06MB8118.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:30 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:30 +0000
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
Subject: [PATCH v10 12/19] hw/usb/redirect-server: Connect usbredirparser to a
 chardev
Thread-Topic: [PATCH v10 12/19] hw/usb/redirect-server: Connect usbredirparser
 to a chardev
Thread-Index: AQHdmMqSGbdNOp3GEUmXtv4zzOrTDA==
Date: Thu, 31 Dec 2026 01:59:30 +0000
Message-ID: <20261231015913.1659458-13-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TYQPR06MB8118:EE_
x-ms-publictraffictype: Email
client-request-id: 9f7f15d2-a819-4145-8fe1-2f2bc5c59818
request-id: 4f9edd9a-d057-484b-46c0-08df66e1b522
x-ms-office365-filtering-correlation-id: 4f9edd9a-d057-484b-46c0-08df66e1b522
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|38070700021|921020|10067099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261102130727099003|261022115727099003|261021135927099003|261022113327099003|261021133027099003|261026121527099003|261026140227099003|261028144727099003|261026130827099003|261022075727099003|261022105027099003|261026135527099003|261021130227099003|6133799003|5023799004|56012099006|3023799007;
x-microsoft-antispam-message-info: 0M+FYqByieKOTY3rnWDiqTiiJ3AAHmx4wx+8iaVN4zIGa78ALh8N3XvMqEibmIxZUXPqjJYzR0hxapa04ygR56mjatSjvsxu0eNs8iYdLu2AXEqUjJkpGcYaDvqt8K0qOPagfABPWnMmVSY5jPt/SYz1+9LdyjMZadj0RV6Rwa3tO6XC3GmS+CZG37czSui34WVRMRGUVFIbQRKnFh7huKiNQjqhcCnMjJBNu54RRJ211tBjPKrsl5X1JxKtrjsc0h0Psa6vXt+ckf4EYPz7Nhv4hYuWQdD1baBJSp4pkPEHEABM2cGX2VJlJIX7Lm2V735DtqQ01aWAG0cu2LYreP27++sd50Dn4f+hWR2QibL6unpyMlZtwvSz5ZvwK7zAOMK+wgBQKYWiZbHfcC6OhXf4ChicTkNLonjkSR7ofP0iSae6uglvL2Shu4/sWU9TwrRcUYYHTpM6RfkWb6L+qXYfm5ChSqQXaJ+6EZNLhBrKF6OyCFr4tsQej5A4+RQFjK1aZFmbVAqe5siuU2Ps3UN6ZqDQixqUR8V+3kXawm9P5LbmvU49RmLStK2z1mo/MbvJGWlgPosV8/kMGdEvFvejHSN/ujxvDXrJxilMdRM0vtIodIbRQ8nysaQA81qsYNqxadqxf8rTw6+DSMK9/JgIOmYkypZMAAmlQYqrHaNeXrgYrdc682AtG6EUdNbWZfVNrrrc4WewvtDY5BVUQ+CYbcU2PkF/YZPRQoGHY3sZ3oMdsjPJMbmc8OtpqOjc
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(921020)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261102130727099003)(261022115727099003)(261021135927099003)(261022113327099003)(261021133027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261026130827099003)(261022075727099003)(261022105027099003)(261026135527099003)(261021130227099003)(6133799003)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?TfCxXKoOb+P9b1Sc0tnMuXKtClVK8/FlUtDVyWMAfyFG5SHWlLgnXledBf?=
 =?iso-8859-1?Q?48sxT4lSoNweDRVH9oWdyXheWpcWo+lRSWHveLkzpRlC11j5cUWwiB+j+S?=
 =?iso-8859-1?Q?MPa84mpmmTovnt7PVBbHU7UTvlNeGfYOysGbZBs89BwP7iH9ZEy+39RoGu?=
 =?iso-8859-1?Q?PBM7YTJ7+nc29wTnE/kDIiVtYu+9kvC4cU+eyYdp0QkDUuPgCSgkrQJGrp?=
 =?iso-8859-1?Q?jMLwknBdImxiyz+SqRpe9OiwZes0cb6Jj8pAtwLI8GiPjY+dTirOiQm0Wy?=
 =?iso-8859-1?Q?nfXTDr7ih6b3uZb2lnWXeIlAiP5LGcXbtNgG7Sm8Aq/3XZt4eYxOvFal9E?=
 =?iso-8859-1?Q?ARZpj8DGEJ6MEVbmQsAK2kGZd48y1Dh14/F9+W+ea/PgkBnejQ2YVrYwYz?=
 =?iso-8859-1?Q?yAek0u0E4j8HDYFBd+1Gx0X1nGKMlDeXhxXf/CdnsAjgvT2WBoLZB0uCz2?=
 =?iso-8859-1?Q?5BKRX5qFEunjK3KDk5nbR6fdvncGzUSepLJllBYU9KvalWRDrj+dK42tqN?=
 =?iso-8859-1?Q?EVwBZikTlGIot5LFkb5m6wp9upg3NYJ11yvxwIz2h/jzX22NlfGJnT3+Ga?=
 =?iso-8859-1?Q?uWD59CIl6y6TG5sFKy4F1eDI98eihDJiHpNWo7LIN0x0WfJvTyh/qfS46w?=
 =?iso-8859-1?Q?iLNYBTHdzTbnmnCPvIVs+O3BEwIf2Yy1yOmNy1pcgqei+jsz4QoTpQcIc9?=
 =?iso-8859-1?Q?ljHSTZJornpqhrejeUa1KnuVM7BkIWDb6axefJ7bWHeX9gKC47F1kgKtsm?=
 =?iso-8859-1?Q?b/xH7AIlQh2yPF2da9WeXRfymPoBEu+Cau2azBbThlzpNoofJ0jMss3/iK?=
 =?iso-8859-1?Q?+Lk2aGDxV7d+k06NPhczQBNREDFSvwUNWhXFsunAwnGnX8zZHEehsBDSqe?=
 =?iso-8859-1?Q?S1HHhW8rkJgEiPetSVEpEfKHW9xsLSXMil8BgwxNlkSBGl44InE433Yucg?=
 =?iso-8859-1?Q?hjeutpZXbAxAfenF4lBpRlhr9Rg/CqHBJIwC0e1zD3QKrGd89EdmpzSbun?=
 =?iso-8859-1?Q?AbUTUjin3FUO2tv1tpL7C7g23qoB/9Z/kjV89tZdQBgGO18EIUSVxHGs3n?=
 =?iso-8859-1?Q?VJA7tiXXns+GAvE2HCZU/xK+2S3AEbbZ4z5XckYDDc9+8gvBL6wV08QunZ?=
 =?iso-8859-1?Q?3uVmGR/Es0p91S2/sEQaNDh5W2kE7DNFA2WmZSsc/coeVWP4L6QxjOuv9Z?=
 =?iso-8859-1?Q?2D4IsJAXmAvAUGIeSVq2HWRXoqFfSunOM+W/gfZR4hCXH+Sz7BQ5Dk//++?=
 =?iso-8859-1?Q?t4x/nPxGZgugnqwohh2F4s8BLBj4wZ9hvZQdI0NhMdWnNc8yBXSg5xkpCh?=
 =?iso-8859-1?Q?mQO3oDoC1VGzjE82ot4BsftGDTI70bFHjrUTsDQ8f6U/T66VOM2EVM7MIv?=
 =?iso-8859-1?Q?hpvhhX7Jmilu6Ru/nTWtUnczhcnavPOrDhNZinnXUKIVkpdB19ksGO3eph?=
 =?iso-8859-1?Q?69DJUWv3sdU2/I9r/QQCbfCUm42AePev5u53ufADvoQpZMF8NN2N7Uhs/r?=
 =?iso-8859-1?Q?JXg+PtcFY8YPxCm3qpsV9QkJVAJpCqBipuL6+MJXxhWeRiQCNzOMnWo5Pv?=
 =?iso-8859-1?Q?5U/b7PT/PQ8Exqu7RsyfB2pUiCIqj6/F4AtpQbu3srsW+kEb0JEmZbyzKd?=
 =?iso-8859-1?Q?Ig9/MbnI31DwIf/wz0vyRx7SNwe4CQskPZkMUq4q8MKozoWPencHN3CFQ/?=
 =?iso-8859-1?Q?VyBNYCegx2SkJKp2xyvKGaEGkm42CbWwmolAYIA4RDgqMMa3ZqRCkSSrDs?=
 =?iso-8859-1?Q?mRkkxhtCMM9MTjEz8SS5iGecaNYYp71fmL3YOBKrcYMa4u/c7qJ0AEEJJn?=
 =?iso-8859-1?Q?NNqi4/DYIQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: oHMQ+7kLCRd3vyvv8W9ysD/j0aonOMFEGWO7D8OGa9cF3UjxW3pCswvOFgiRDSWkP4E8IBIq18N/iXGzgqoHEZGBq+vboC7+9AbrTLt4RckkqTjy7QZj85mrJABbPzyptJtpw4qq/eBY7jmyMapX8oCBu/lVHBUgzM4YAEQb9TbhPqoIOMXAmNwPCZoVYQc7ZJaY8K5xU+4vBAghV+mZPTc3j3d/LSFDhd9BeaAPAEKihQe33jb+99BwzzRshalLC3cbFpBsHdF1JnXxTv/3qhVqb2JqGrCP5CiXdA/DAMO7fXxrsdXOfEyXOlXc/4XHdOZz7T3ybQdCE7kOvXVlpw==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f9edd9a-d057-484b-46c0-08df66e1b522
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:30.1912 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WlatgqpazL8OwqIz9ctUub4fnqp2D9vdZkMIbIL7/cDNKZQUHKgPM+dfCc2qFoaFWTxuliF4R8FDYfZ3mSXj+EDvmsjmtJismZ6xm9nUxyM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYQPR06MB8118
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

Create a usbredirparser when the chardev opens. Feed it from the chardev=0A=
read handler. Destroy it when the chardev closes.=0A=
=0A=
The side that exports a device sets usbredirparser_fl_usb_host. This=0A=
side drives the device, so it is the USB host for it. redirect.c is the=0A=
other side and does not set the flag. The library uses it to decide=0A=
which direction a packet may travel.=0A=
=0A=
The chardev handling follows hw/usb/redirect.c: take no data before the=0A=
parser exists, do not write to a closed backend, do not re-enter the=0A=
writer, and let a close that is still queued finish before a new=0A=
connection opens.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
Reviewed-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Tested-by: Junjie Cao <junjie.cao@linux.dev>=0A=
---=0A=
 hw/usb/redirect-server.c | 289 +++++++++++++++++++++++++++++++++++++++=0A=
 hw/usb/trace-events      |   6 +=0A=
 2 files changed, 295 insertions(+)=0A=
=0A=
diff --git a/hw/usb/redirect-server.c b/hw/usb/redirect-server.c=0A=
index 1423564d22..5abaf7e01e 100644=0A=
--- a/hw/usb/redirect-server.c=0A=
+++ b/hw/usb/redirect-server.c=0A=
@@ -50,22 +50,46 @@=0A=
  */=0A=
 =0A=
 #include "qemu/osdep.h"=0A=
+#include "qemu/units.h"=0A=
 #include "qapi/error.h"=0A=
+#include "qemu/error-report.h"=0A=
+#include "qemu/main-loop.h"=0A=
 #include "qemu/module.h"=0A=
 #include "migration/vmstate.h"=0A=
 #include "hw/core/sysbus.h"=0A=
 #include "hw/usb/usb.h"=0A=
+#include "chardev/char-fe.h"=0A=
 #include "qom/object.h"=0A=
 =0A=
+#include <usbredirparser.h>=0A=
+=0A=
+#include "hw/core/qdev-properties.h"=0A=
+#include "hw/core/qdev-properties-system.h"=0A=
+#include "trace.h"=0A=
+=0A=
 #define TYPE_USB_REDIR_SERVER "x-usb-redir-server"=0A=
 OBJECT_DECLARE_SIMPLE_TYPE(USBRedirServer, USB_REDIR_SERVER)=0A=
 =0A=
+#define USBREDIR_SERVER_VERSION "qemu " TYPE_USB_REDIR_SERVER " " QEMU_VER=
SION=0A=
+=0A=
 struct USBRedirServer {=0A=
     SysBusDevice parent_obj;=0A=
 =0A=
     /* USB bus */=0A=
     USBBus bus;=0A=
     USBPort port;=0A=
+=0A=
+    /* Properties */=0A=
+    CharFrontend cs;=0A=
+=0A=
+    /* usbredir over the chardev */=0A=
+    struct usbredirparser *parser;=0A=
+    QEMUBH *chardev_close_bh;=0A=
+    const uint8_t *read_buf;=0A=
+    int read_buf_size;=0A=
+    bool in_write;=0A=
+    guint watch;=0A=
+    bool host_connected;=0A=
 };=0A=
 =0A=
 /*=0A=
@@ -94,6 +118,237 @@ static USBPortOps usbredir_server_port_ops =3D {=0A=
 static USBBusOps usbredir_server_bus_ops =3D {=0A=
 };=0A=
 =0A=
+/*=0A=
+ * usbredirparser I/O and logging callbacks=0A=
+ */=0A=
+=0A=
+static void usbredir_server_log(void *priv, int level, const char *msg)=0A=
+{=0A=
+    switch (level) {=0A=
+    case usbredirparser_error:=0A=
+        error_report(TYPE_USB_REDIR_SERVER ": %s", msg);=0A=
+        break;=0A=
+    case usbredirparser_warning:=0A=
+        warn_report(TYPE_USB_REDIR_SERVER ": %s", msg);=0A=
+        break;=0A=
+    default:=0A=
+        trace_usbredir_server_log(msg);=0A=
+        break;=0A=
+    }=0A=
+}=0A=
+=0A=
+static int usbredir_server_read(void *priv, uint8_t *data, int count)=0A=
+{=0A=
+    USBRedirServer *s =3D priv;=0A=
+=0A=
+    if (s->read_buf_size < count) {=0A=
+        count =3D s->read_buf_size;=0A=
+    }=0A=
+=0A=
+    memcpy(data, s->read_buf, count);=0A=
+=0A=
+    s->read_buf_size -=3D count;=0A=
+    if (s->read_buf_size) {=0A=
+        s->read_buf +=3D count;=0A=
+    } else {=0A=
+        s->read_buf =3D NULL;=0A=
+    }=0A=
+=0A=
+    return count;=0A=
+}=0A=
+=0A=
+static gboolean usbredir_server_write_unblocked(void *do_not_use,=0A=
+                                                GIOCondition cond,=0A=
+                                                void *opaque)=0A=
+{=0A=
+    USBRedirServer *s =3D opaque;=0A=
+=0A=
+    s->watch =3D 0;=0A=
+    usbredirparser_do_write(s->parser);=0A=
+=0A=
+    return G_SOURCE_REMOVE;=0A=
+}=0A=
+=0A=
+static int usbredir_server_write(void *priv, uint8_t *data, int count)=0A=
+{=0A=
+    USBRedirServer *s =3D priv;=0A=
+    int ret;=0A=
+=0A=
+    if (!qemu_chr_fe_backend_open(&s->cs)) {=0A=
+        return 0;=0A=
+    }=0A=
+=0A=
+    /*=0A=
+     * Re-entry guard. The chain is:=0A=
+     *   usbredirparser_do_write() -> this -> qemu_chr_fe_write()=0A=
+     *   -> chardev feeds us -> usbredirparser_do_read()=0A=
+     *   -> a callback -> usbredirparser_do_write() again=0A=
+     *=0A=
+     * The second usbredirparser_do_write() would walk the same buffer=0A=
+     * queue as the first. Returning 0 means "sent nothing", so the=0A=
+     * buffer stays for the outer one to send.=0A=
+     */=0A=
+    if (s->in_write) {=0A=
+        trace_usbredir_server_write_recursion();=0A=
+        return 0;=0A=
+    }=0A=
+    s->in_write =3D true;=0A=
+=0A=
+    ret =3D qemu_chr_fe_write(&s->cs, data, count);=0A=
+    if (ret < count) {=0A=
+        if (!s->watch) {=0A=
+            s->watch =3D qemu_chr_fe_add_watch(&s->cs, G_IO_OUT | G_IO_HUP=
,=0A=
+                                             usbredir_server_write_unblock=
ed,=0A=
+                                             s);=0A=
+        }=0A=
+        if (ret < 0) {=0A=
+            ret =3D 0;=0A=
+        }=0A=
+    }=0A=
+=0A=
+    s->in_write =3D false;=0A=
+=0A=
+    return ret;=0A=
+}=0A=
+=0A=
+/* The remote host greets us once the socket is up. */=0A=
+static void usbredir_server_hello(void *priv,=0A=
+                                  struct usb_redir_hello_header *hello)=0A=
+{=0A=
+    USBRedirServer *s =3D priv;=0A=
+=0A=
+    s->host_connected =3D true;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Parser setup and teardown=0A=
+ */=0A=
+=0A=
+static void usbredir_server_create_parser(USBRedirServer *s)=0A=
+{=0A=
+    uint32_t caps[USB_REDIR_CAPS_SIZE] =3D {};=0A=
+=0A=
+    s->parser =3D usbredirparser_create();=0A=
+    if (!s->parser) {=0A=
+        error_report(TYPE_USB_REDIR_SERVER ": failed to create usbredirpar=
ser");=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    s->parser->priv =3D s;=0A=
+    s->parser->log_func =3D usbredir_server_log;=0A=
+    s->parser->read_func =3D usbredir_server_read;=0A=
+    s->parser->write_func =3D usbredir_server_write;=0A=
+=0A=
+    /* Callbacks for messages the remote host sends to us */=0A=
+    s->parser->hello_func =3D usbredir_server_hello;=0A=
+=0A=
+    /* Capabilities: 64-bit IDs, connect_device_version, ep_info sizes */=
=0A=
+    usbredirparser_caps_set_cap(caps, usb_redir_cap_connect_device_version=
);=0A=
+    usbredirparser_caps_set_cap(caps, usb_redir_cap_ep_info_max_packet_siz=
e);=0A=
+    usbredirparser_caps_set_cap(caps, usb_redir_cap_64bits_ids);=0A=
+=0A=
+    /*=0A=
+     * In USB the host is the side that starts every transfer; a device=0A=
+     * only answers. The exported device sits on our bus and we issue=0A=
+     * its transfers, so for that device we are the host. That is what=0A=
+     * fl_usb_host means, and why the side that exports a device sets it.=
=0A=
+     *=0A=
+     * The other QEMU does not drive the device, it receives it. In this=
=0A=
+     * protocol that makes it the client, and redirect.c leaves the flag=
=0A=
+     * clear.=0A=
+     *=0A=
+     * Without it the library refuses to send device_connect.=0A=
+     */=0A=
+    usbredirparser_init(s->parser, USBREDIR_SERVER_VERSION,=0A=
+                        caps, USB_REDIR_CAPS_SIZE,=0A=
+                        usbredirparser_fl_usb_host);=0A=
+    usbredirparser_do_write(s->parser);=0A=
+}=0A=
+=0A=
+static void usbredir_server_destroy_parser(USBRedirServer *s)=0A=
+{=0A=
+    s->host_connected =3D false;=0A=
+=0A=
+    g_clear_handle_id(&s->watch, g_source_remove);=0A=
+=0A=
+    if (s->parser) {=0A=
+        usbredirparser_destroy(s->parser);=0A=
+        s->parser =3D NULL;=0A=
+    }=0A=
+}=0A=
+=0A=
+static void usbredir_server_chardev_close_bh(void *opaque)=0A=
+{=0A=
+    usbredir_server_destroy_parser(opaque);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * chardev callbacks=0A=
+ */=0A=
+=0A=
+static int usbredir_server_chardev_can_read(void *opaque)=0A=
+{=0A=
+    USBRedirServer *s =3D opaque;=0A=
+=0A=
+    if (!s->parser) {=0A=
+        return 0;=0A=
+    }=0A=
+    /* usbredirparser_do_read() consumes everything we hand it */=0A=
+    return 1 * MiB;=0A=
+}=0A=
+=0A=
+static void usbredir_server_chardev_read(void *opaque, const uint8_t *buf,=
=0A=
+                                         int size)=0A=
+{=0A=
+    USBRedirServer *s =3D opaque;=0A=
+=0A=
+    if (!s->parser) {=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    /* No recursion allowed */=0A=
+    assert(s->read_buf =3D=3D NULL);=0A=
+=0A=
+    s->read_buf =3D buf;=0A=
+    s->read_buf_size =3D size;=0A=
+=0A=
+    usbredirparser_do_read(s->parser);=0A=
+    /*=0A=
+     * usbredirparser_do_read() ran our callbacks. Flush whatever=0A=
+     * replies they queued.=0A=
+     */=0A=
+    usbredirparser_do_write(s->parser);=0A=
+}=0A=
+=0A=
+static void usbredir_server_chardev_event(void *opaque,=0A=
+                                          QEMUChrEvent event)=0A=
+{=0A=
+    USBRedirServer *s =3D opaque;=0A=
+=0A=
+    switch (event) {=0A=
+    case CHR_EVENT_OPENED:=0A=
+        trace_usbredir_server_chardev_open();=0A=
+        /*=0A=
+         * A close event only schedules chardev_close_bh. If it has not=0A=
+         * run yet, it would destroy the parser we are about to create,=0A=
+         * so run it now and cancel it.=0A=
+         */=0A=
+        usbredir_server_chardev_close_bh(s);=0A=
+        qemu_bh_cancel(s->chardev_close_bh);=0A=
+        usbredir_server_create_parser(s);=0A=
+        break;=0A=
+    case CHR_EVENT_CLOSED:=0A=
+        trace_usbredir_server_chardev_close();=0A=
+        qemu_bh_schedule(s->chardev_close_bh);=0A=
+        break;=0A=
+    case CHR_EVENT_BREAK:=0A=
+    case CHR_EVENT_MUX_IN:=0A=
+    case CHR_EVENT_MUX_OUT:=0A=
+    case CHR_EVENT_RESIZE:=0A=
+        break;=0A=
+    }=0A=
+}=0A=
+=0A=
 /*=0A=
  * Device registration=0A=
  */=0A=
@@ -102,14 +357,46 @@ static void usbredir_server_realize(DeviceState *dev,=
 Error **errp)=0A=
 {=0A=
     USBRedirServer *s =3D USB_REDIR_SERVER(dev);=0A=
 =0A=
+    if (!qemu_chr_fe_backend_connected(&s->cs)) {=0A=
+        error_setg(errp,=0A=
+                   TYPE_USB_REDIR_SERVER ": 'chardev' property must be set=
");=0A=
+        return;=0A=
+    }=0A=
+=0A=
     /* One port: usbredir carries a single device. */=0A=
     usb_bus_new(&s->bus, sizeof(s->bus), &usbredir_server_bus_ops, dev);=
=0A=
     s->bus.auto_hub =3D false;=0A=
     usb_register_port(&s->bus, &s->port, s, 0, &usbredir_server_port_ops,=
=0A=
                       USB_SPEED_MASK_LOW | USB_SPEED_MASK_FULL |=0A=
                       USB_SPEED_MASK_HIGH);=0A=
+=0A=
+    s->chardev_close_bh =3D qemu_bh_new_guarded(usbredir_server_chardev_cl=
ose_bh,=0A=
+                                              s, &dev->mem_reentrancy_guar=
d);=0A=
+=0A=
+    qemu_chr_fe_set_handlers(&s->cs,=0A=
+                             usbredir_server_chardev_can_read,=0A=
+                             usbredir_server_chardev_read,=0A=
+                             usbredir_server_chardev_event,=0A=
+                             NULL, s, NULL, true);=0A=
+}=0A=
+=0A=
+static void usbredir_server_unrealize(DeviceState *dev)=0A=
+{=0A=
+    USBRedirServer *s =3D USB_REDIR_SERVER(dev);=0A=
+=0A=
+    qemu_chr_fe_deinit(&s->cs, true);=0A=
+    usbredir_server_destroy_parser(s);=0A=
+=0A=
+    if (s->chardev_close_bh) {=0A=
+        qemu_bh_delete(s->chardev_close_bh);=0A=
+        s->chardev_close_bh =3D NULL;=0A=
+    }=0A=
 }=0A=
 =0A=
+static const Property usbredir_server_props[] =3D {=0A=
+    DEFINE_PROP_CHR("chardev", USBRedirServer, cs),=0A=
+};=0A=
+=0A=
 /*=0A=
  * The link to the remote host is a chardev, and we cannot migrate=0A=
  * that. So this device cannot be migrated either.=0A=
@@ -125,8 +412,10 @@ static void usbredir_server_class_init(ObjectClass *kl=
ass, const void *data)=0A=
 =0A=
     dc->desc =3D "USB Redirection Server";=0A=
     dc->realize =3D usbredir_server_realize;=0A=
+    dc->unrealize =3D usbredir_server_unrealize;=0A=
     dc->vmsd =3D &vmstate_usbredir_server;=0A=
     set_bit(DEVICE_CATEGORY_USB, dc->categories);=0A=
+    device_class_set_props(dc, usbredir_server_props);=0A=
 }=0A=
 =0A=
 static const TypeInfo usbredir_server_types[] =3D {=0A=
diff --git a/hw/usb/trace-events b/hw/usb/trace-events=0A=
index 15f2d27dbf..8ba079be7f 100644=0A=
--- a/hw/usb/trace-events=0A=
+++ b/hw/usb/trace-events=0A=
@@ -395,3 +395,9 @@ aspeed_udc_handle_data(int ep_nr, const char *dir, uint=
32_t iov, int ep_idx) "ep=0A=
 aspeed_udc_ep_data_in(unsigned ep, uint32_t rptr, uint32_t wptr, uint32_t =
iov) "ep %u, rptr %u, wptr %u, iov %u"=0A=
 aspeed_udc_ep_data_out(unsigned ep, uint32_t wptr, uint32_t avail, uint32_=
t iov) "ep %u, wptr %u, avail %u, iov %u"=0A=
 aspeed_udc_ep_ack(unsigned ep) "ep %u"=0A=
+=0A=
+# redirect-server.c=0A=
+usbredir_server_chardev_open(void) "chardev opened"=0A=
+usbredir_server_chardev_close(void) "chardev closed"=0A=
+usbredir_server_write_recursion(void) "recursive write, leaving it queued"=
=0A=
+usbredir_server_log(const char *msg) "%s"=0A=
-- =0A=
2.43.0=0A=

