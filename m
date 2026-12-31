Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6306E606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Aijsyln/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5Sd-0003CC-VV; Wed, 30 Dec 2026 21:00:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SE-0002ra-3r; Wed, 30 Dec 2026 20:59:46 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SA-0008Jk-Ak; Wed, 30 Dec 2026 20:59:45 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hV0JDpiNIG95t6nruEzsGYSnYr9vE9gjg4qIH5KFvdBRjjF950vWY3NeKyvH4xiPB+ELEfhgB97TkNJkqKsZUPwRjL1ue7raeBRKqFxACa7x5niUu4t1AdK2xj64TJdJI8A+H9ZLBnnKb69Y1v61TOU55tUUnipGi7yL5Y09CaJcwDCaH2B1QpANkFgT4TQ7rmxdSAjzIjyGB2ZpjzS0CCq1fSdngpgHyJMpxnP7ZxXUDBWAsidUjHRUuWCUlvOKwfytNryPttV6aSF107XEmlY41qZ9qjCscXkDREjI8EZpM276KmQsbzZI5tz52wdjIlF7KzgJiqnm63uUQOFsiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sF3e3KJxIrDSFzt/P4hlAFiDs55o3j56bc5MRPU70wU=;
 b=M9LVE1jqj/Jw+BX2gx/iwoNDl1OgreBleWWpmsTfHH3T4kLu04ITwlTDmDHGZYXSoLyzBqims7m08d3gqCjNyCctfKPrhu1rngfcqD0LrrykKX8Afaepu3+0SYV5aKR1+t1iJp0YlPdlGeQNnPg3yEANZMn2j35F3KS7NJ2xrEh5lZj16eZz4DvStjU7DPcU+1CT0aJbK0iCOo3k+2kUbEfxQ7ueKrfobtFAmilnTTJi3qA4h99TtIVpbiycCIMTPIxr5zvWtIcRpTkdhlmuPXbh3bmR0gf/bDa0JFOWzOvX33E969AN2VNFYBvpA11ieY6tTYMAMrihi0UOISaAgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sF3e3KJxIrDSFzt/P4hlAFiDs55o3j56bc5MRPU70wU=;
 b=Aijsyln/DhZPMDoB62NwG8deHz8iNK3uxQ60Wr+i4kLNInN1RMaWOHsG4PRBm4kCp9su2cE6r3jeWOIGVweMi5zLrrO2HMx9q8pAQ9MXyzhTtR0DYd52o8JW9MrqCR+I/h/N3SlnijykmA+WEtUYICrwynEcsq9yM4c9e5VXSgRIZ1pTv68W7J+gG22COkSsv3x3XDNpQJXvSCEXs1j0H3e7/YBDKzKd69+dz34z4tSNQEbcwo5tEIrWQpjhOFW/lxatWVblpSp4nJR2G3er4ZGkjIjNSdVBHSY6PLOyNrET3SXCtvbXQfXYHitv21CJOArUEG7ZZX7c32IzJX+VFg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by KL1PR0601MB5654.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:36 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:35 +0000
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
Subject: [PATCH v10 16/19] hw/usb/redirect-server: Implement bulk and
 interrupt transfers
Thread-Topic: [PATCH v10 16/19] hw/usb/redirect-server: Implement bulk and
 interrupt transfers
Thread-Index: AQHdmMqVf5a6ZE/FpEeXkdlFsVNroQ==
Date: Thu, 31 Dec 2026 01:59:35 +0000
Message-ID: <20261231015913.1659458-17-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|KL1PR0601MB5654:EE_
x-ms-publictraffictype: Email
client-request-id: a52b6fb3-b130-47e6-8c2b-cdeacf8a8f42
request-id: 11afbc3d-fb96-4ac2-aadf-08df66e1b87f
x-ms-office365-filtering-correlation-id: 11afbc3d-fb96-4ac2-aadf-08df66e1b87f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|261223233116899003|22082099003|18002099003|921020|38070700021|10067099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261009221227099003|261022113327099003|261102123227099003|261026130827099003|261026140227099003|261026135527099003|261026121527099003|261022115727099003|261028144727099003|6133799003|5023799004|56012099006;
x-microsoft-antispam-message-info: xCOkC4V2Kf4gszCTSIo+HnxY0PdP6kI7FmpgAL0X2fmoGheb7wsOJGN4pksapvuGuBHWI4goYsGBCabGRALgeAST8to27HHrLofAqXI3DhT5Y4250Gu9tTpvjxfEFzDpL70nNVEriUBm8o0yL2r+kbn+J/+6HWgYXnEcQhyryAD0FouVvKs/sit+1BsU/OM2O3RQFPaEa2sT2kAJiICzWX7OysrM0p33PHEOXwK2AZziMcV3PQMpFg25/BD+lua9+OD0dbIXRYKCJdVZvju6XokylmmVL8Q2jznmltn7h5r84gh8StEIBLhcH0b0Euw4EtmaBBfpLxtfPT10fNwgKUBJ/pV/idOwluIokAT2Aos0tqqVGij/7vAEtmMoq5NR4p6JEyBSC/w/hYSS4MP4qx+BG0RguJDtaPiTP6LqxVq0/yio85wfPKnbHuqDY5KOaI8ENXTmMTH8qlfBtt42Ope+nv4MFs5j2WKk5UwP61S34mn+k+iAXKcg4V8Y6IkJI2LSvV7U2z2tYJm5vQw92KEK3Dl8/XrJBbgUi/9MYdzxDp2JzVQeRP681IhNyYpJbOHMVsW9Rk5QuMru+Z9vb62G6pQgoNiH++LU9DRJGOPunneSMIcNqXh8ON6sLqz6vy4ShzXbk+8/6DZ9J2CTX5BGSIf//9uW8/YGnhHdJa5BH2mMStBxMhjKYO6CDEdlRczbaOaBnMG/P0VzaAfbwp+e+14LBLCS1TLFAemuBeOCHnGawnanyGjAPUY7RL1k
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261009221227099003)(261022113327099003)(261102123227099003)(261026130827099003)(261026140227099003)(261026135527099003)(261026121527099003)(261022115727099003)(261028144727099003)(6133799003)(5023799004)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?OPk24NhZgihKjTGKi1ldfUCI1HqUodSrhf2ngH7Hqq6+eenlgCyBIpmZN6?=
 =?iso-8859-1?Q?nASVLyOZSIGKyMHXvvu1lWdtsubGfEFZ8CeU/HZe2nPol6LR/rktSEfNxk?=
 =?iso-8859-1?Q?CZSkL++Q82aFu8Rm2q1xDnGf+OsNRmLAN8ibx/JFDzrWQB/dKFYjl4ZRop?=
 =?iso-8859-1?Q?3kmYAKSnyReMxu0Q8ygu7RRbkR9BOBtGRvp3dpBtqQC6duxBoz+dC89HLh?=
 =?iso-8859-1?Q?iVU+a9GW6hIOpL5T8iaY21Abv/KZ1JGnVS536d+cpYYtY7xy8Aoue4C+PP?=
 =?iso-8859-1?Q?5nzBj9nSUScaOMeB1cLzVcolCAQO9dom6hPCphpUBuG/nzNiddZNO9fQyl?=
 =?iso-8859-1?Q?hD/RZyHbnRzfUp7RQ+y1wY3vsUtFBdrZMh11jSMWmzfeHLyqAIousudtt/?=
 =?iso-8859-1?Q?rztGOnMJDDSWwvO3wjElP4GcQsFh7o1ubDF93ereScAtPk3yda6tjNqcyL?=
 =?iso-8859-1?Q?G/ZLagZB8K79/2XUxqTi81hiAp8Y7d6yTLTfVedUSuXjXrlktMynS/QpO5?=
 =?iso-8859-1?Q?lepKj4Nosakosj76sOlfQHf5eb4OtVTxxNm4IsADlmCh7kV/oNXurjUEwK?=
 =?iso-8859-1?Q?5qMFnywgE+2XcmYjd6hts/lMR7wU9/wT2qEd/Lwbeppzj/BpBX78GNY2lk?=
 =?iso-8859-1?Q?rEGARIEAeD7F/I9WefaX4ykIkbu+75jfn9b9OHP0DpuVOWwkUt+oxwCJlu?=
 =?iso-8859-1?Q?KzRvSLjic3HPh55NjfHjrD2MCTI4FfXarrmq4uTs+Rh65Q6b2pHxeR8Yat?=
 =?iso-8859-1?Q?Zkjd+Z/nODMR0LT+G1T1Dvfw9SBA1WygtfLMXup3OuiQeJp5bdFrJt/BJ3?=
 =?iso-8859-1?Q?QYPweMEHSr5IoU+aHZAZktqlmCeDatBB8SGXVmoyeinG45HESXqIDxTIKM?=
 =?iso-8859-1?Q?2jKoMg0zsvE2oTUsnlfny24qrHaOip167GG6PGwUkC+38P1pqlgQCZhFkn?=
 =?iso-8859-1?Q?KkC8dfTnjJLP054JsRJTYIcl+tMQlpT7i8tlDReDdkW2gWPhICOQsSuitf?=
 =?iso-8859-1?Q?xxRZKWJGncPW3O7/imSL3TBESUKpfrC7/ajEgah3f+ezBeG64JsvadMVGR?=
 =?iso-8859-1?Q?Fb3Dm5Cko3sZ+HZqBBMTX/mxW8RQLnItne7R9KyVZG411BbrvNb0Pai6xM?=
 =?iso-8859-1?Q?hySZ+RtUT8bFMxCf6BJVGbqVQWS9eZaJoA6PGTA3dyKXhX6y1xkMm3t0WM?=
 =?iso-8859-1?Q?cyV/BbNGPd5xMkBWnUYHKj+2vk95yVH0whTllc06D9MOKAHnDWaovvGAgZ?=
 =?iso-8859-1?Q?wU51GFtqqV7nWZurmYhXGOfITEIKlJILJgWXujcr0o9QuzuHjwMhvnQAU4?=
 =?iso-8859-1?Q?+8atwrgYH4U+zgPW6VfV708GXweevlQ7B4ppgz5yu8Qza11zloH41O9VWA?=
 =?iso-8859-1?Q?anvpDFx9Q75u8jE0nbrjM+TrKpM7J+NzhYH3Ohvbx6CxcgdqXtcAYynE51?=
 =?iso-8859-1?Q?uQ0Xn7jTz6ZFmDJMmtKKviS5mQn2+IFQaUXy/CFYOz4OCSQbKXmMwt4FyK?=
 =?iso-8859-1?Q?UI4c9VBmn04whPVnq/n73+6JTTPpIsSYhsqHo6JoFkzCf5T2/cXAn+Awq2?=
 =?iso-8859-1?Q?iVK+EOAN0xdTLoZzFstl+ybEuDyiuzKFVZxfuSu/1axSh56b1KRkvXvfMa?=
 =?iso-8859-1?Q?DKJe9Lt/xhRr6T/6UmuAZ9NzPiBOugFXGPvQuMQLAiJCiS92vUTA4i2pJp?=
 =?iso-8859-1?Q?qGpfy89fpAvnTqTIGPhJv+VolsDVPR2JhoUd0Ua/P1yGenUiCk6Jl8o6NB?=
 =?iso-8859-1?Q?0/O814PxZ7Yq/i9WLtSJeX/NMDJhPCd1W8e6o4EqusZ/8OahNnOSCGKVRC?=
 =?iso-8859-1?Q?TadQeOix3w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: P623/kgj7Rv/dqiqASEXb9bRrNRDwELy1nonFqIl7OfAPEMf+l31ack2ODZAs88r6xXQRSxxJpnsSbtVUxED+3BPZiATyhQJBZJkY11EIt35UxzQiwkY1o6Cqt7S6Yd1QWvOom20gYDFrRe00aCDyidPZ9vGcb5nvuMo0mXtkiRtX4oIC1pAYsD13HXzfAhy/p/zVXw1/ndVE5AeBtr4PKqilu51PvnnwMAM+Z6wUL5i4eT1P/GMQIf0EFIqzs+SFrIgbzol0I4xJm6oY3AO3DneU3ITk4+BYBdxFlR+RWVynKC5cqDoMOlOfhIz7DBHqMXQApH4hXlyEsXwW+knYA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11afbc3d-fb96-4ac2-aadf-08df66e1b87f
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:35.8322 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Y6Mpz/MLi9xQcY4KIbRa+QNqOfcajENqvlVFKc3he1qbHdQnKJXzO17EZG8fApVtavP+GPlXbV7Sf449XH2vKIu8eoRlugXmZQboNLSqOWs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR0601MB5654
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

Send bulk and interrupt packets to the device and return the result to=0A=
the host. Each one is a request and an answer, so they reuse the packet=0A=
tracking and the NAK handling added for control transfers.=0A=
=0A=
A bulk request carries a 32 bit length, so the host can ask us to=0A=
allocate up to 4 GB. Refuse a request that big. Do not answer it with=0A=
fewer bytes instead: the host counts the bytes it gets back, and it=0A=
resets the device when some are missing.=0A=
=0A=
Advertise usb_redir_cap_32bits_bulk_length. We already read and write=0A=
the high half of the length, but without the capability redirect.c=0A=
asserts when its own guest asks for a transfer larger than 64KiB.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
Reviewed-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Tested-by: Junjie Cao <junjie.cao@linux.dev>=0A=
---=0A=
 hw/usb/redirect-server.c | 240 ++++++++++++++++++++++++++++++++++++++-=0A=
 hw/usb/trace-events      |   6 +=0A=
 2 files changed, 245 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/hw/usb/redirect-server.c b/hw/usb/redirect-server.c=0A=
index 914697fdea..dce92eb263 100644=0A=
--- a/hw/usb/redirect-server.c=0A=
+++ b/hw/usb/redirect-server.c=0A=
@@ -117,6 +117,12 @@ OBJECT_DECLARE_SIMPLE_TYPE(USBRedirServer, USB_REDIR_S=
ERVER)=0A=
  */=0A=
 #define USBREDIR_SERVER_RETRY_MS 1000=0A=
 =0A=
+/*=0A=
+ * The bulk length field is 32 bits, so the host can ask for up to 4 GB.=
=0A=
+ * This is the largest transfer accepted.=0A=
+ */=0A=
+#define USBREDIR_SERVER_MAX_BULK (1 * MiB)=0A=
+=0A=
 /*=0A=
  * The steps to read the descriptors, in order:=0A=
  *=0A=
@@ -145,6 +151,8 @@ typedef enum {=0A=
 typedef enum {=0A=
     USBREDIR_SERVER_CTRL,=0A=
     USBREDIR_SERVER_DESCRIPTOR,=0A=
+    USBREDIR_SERVER_BULK,=0A=
+    USBREDIR_SERVER_INTERRUPT,=0A=
 } USBRedirServerPktType;=0A=
 =0A=
 /* Which message answers the host when a control transfer ends. */=0A=
@@ -168,7 +176,9 @@ typedef struct USBRedirServerPkt {=0A=
     USBPacket pkt;=0A=
 =0A=
     /* Kept for the usbredir response. */=0A=
+    struct usb_redir_interrupt_packet_header intr_hdr;=0A=
     struct usb_redir_control_packet_header ctrl_hdr;=0A=
+    struct usb_redir_bulk_packet_header bulk_hdr;=0A=
 =0A=
     /*=0A=
      * The IOV points here. IN data lands in it, OUT data is copied in.=0A=
@@ -1105,6 +1115,67 @@ static void usbredir_server_ctrl_complete(USBRedirSe=
rver *s,=0A=
     }=0A=
 }=0A=
 =0A=
+static void usbredir_server_bulk_reply(USBRedirServer *s, uint64_t id,=0A=
+    const struct usb_redir_bulk_packet_header *hdr, uint8_t status,=0A=
+    uint8_t *data, int actual)=0A=
+{=0A=
+    struct usb_redir_bulk_packet_header resp =3D *hdr;=0A=
+    bool is_in =3D !!(hdr->endpoint & USB_DIR_IN);=0A=
+    int data_len =3D is_in ? actual : 0;=0A=
+=0A=
+    resp.status =3D status;=0A=
+    /* Both directions report how much the device moved. */=0A=
+    resp.length =3D actual;=0A=
+    resp.length_high =3D actual >> 16;=0A=
+=0A=
+    usbredirparser_send_bulk_packet(s->parser, id, &resp,=0A=
+                                    data_len > 0 ? data : NULL, data_len);=
=0A=
+    usbredirparser_do_write(s->parser);=0A=
+}=0A=
+=0A=
+static void usbredir_server_bulk_complete(USBRedirServer *s,=0A=
+                                          USBRedirServerPkt *rp)=0A=
+{=0A=
+    uint8_t status =3D usbredir_server_status(rp->pkt.status);=0A=
+    int actual =3D rp->pkt.actual_length;=0A=
+=0A=
+    trace_usbredir_server_bulk_complete(rp->redir_id, rp->bulk_hdr.endpoin=
t,=0A=
+                                        status, actual);=0A=
+    usbredir_server_bulk_reply(s, rp->redir_id, &rp->bulk_hdr, status,=0A=
+                               rp->data, actual);=0A=
+}=0A=
+=0A=
+static void usbredir_server_interrupt_reply(USBRedirServer *s, uint64_t id=
,=0A=
+    const struct usb_redir_interrupt_packet_header *hdr, uint8_t status,=
=0A=
+    uint8_t *data, int actual)=0A=
+{=0A=
+    struct usb_redir_interrupt_packet_header resp =3D *hdr;=0A=
+    bool is_in =3D !!(hdr->endpoint & USB_DIR_IN);=0A=
+    int data_len =3D is_in ? actual : 0;=0A=
+=0A=
+    resp.status =3D status;=0A=
+    /* Both directions report how much the device moved. */=0A=
+    resp.length =3D actual;=0A=
+=0A=
+    usbredirparser_send_interrupt_packet(s->parser, id, &resp,=0A=
+                                         data_len > 0 ? data : NULL,=0A=
+                                         data_len);=0A=
+    usbredirparser_do_write(s->parser);=0A=
+}=0A=
+=0A=
+static void usbredir_server_interrupt_complete(USBRedirServer *s,=0A=
+                                               USBRedirServerPkt *rp)=0A=
+{=0A=
+    uint8_t status =3D usbredir_server_status(rp->pkt.status);=0A=
+    int actual =3D rp->pkt.actual_length;=0A=
+=0A=
+    trace_usbredir_server_interrupt_complete(rp->redir_id,=0A=
+                                             rp->intr_hdr.endpoint,=0A=
+                                             status, actual);=0A=
+    usbredir_server_interrupt_reply(s, rp->redir_id, &rp->intr_hdr, status=
,=0A=
+                                    rp->data, actual);=0A=
+}=0A=
+=0A=
 /*=0A=
  * USB port ops=0A=
  */=0A=
@@ -1196,6 +1267,12 @@ static void usbredir_server_packet_complete(USBPort =
*port, USBPacket *p)=0A=
     case USBREDIR_SERVER_CTRL:=0A=
         usbredir_server_ctrl_complete(s, rp);=0A=
         break;=0A=
+    case USBREDIR_SERVER_BULK:=0A=
+        usbredir_server_bulk_complete(s, rp);=0A=
+        break;=0A=
+    case USBREDIR_SERVER_INTERRUPT:=0A=
+        usbredir_server_interrupt_complete(s, rp);=0A=
+        break;=0A=
     default:=0A=
         g_assert_not_reached();=0A=
     }=0A=
@@ -1601,6 +1678,121 @@ static void usbredir_server_get_alt_setting(void *p=
riv, uint64_t id,=0A=
                                USBREDIR_SERVER_REPLY_ALT);=0A=
 }=0A=
 =0A=
+static void usbredir_server_bulk_packet(void *priv, uint64_t id,=0A=
+    struct usb_redir_bulk_packet_header *hdr,=0A=
+    uint8_t *data, int data_len)=0A=
+{=0A=
+    USBRedirServer *s =3D priv;=0A=
+    int idx =3D usbredir_server_ep_index(hdr->endpoint);=0A=
+    USBDevice *device =3D usbredir_server_device(s);=0A=
+    bool is_in =3D !!(hdr->endpoint & USB_DIR_IN);=0A=
+    int pid =3D is_in ? USB_TOKEN_IN : USB_TOKEN_OUT;=0A=
+    int ep_nr =3D hdr->endpoint & 0x0f;=0A=
+    USBRedirServerPkt *rp;=0A=
+    USBEndpoint *ep;=0A=
+    uint8_t status;=0A=
+    uint32_t len;=0A=
+=0A=
+    /* The host still waits for an answer, even to a request we refuse. */=
=0A=
+    status =3D usbredir_server_ep_status(s, hdr->endpoint,=0A=
+                                       USB_ENDPOINT_XFER_BULK);=0A=
+    if (status !=3D usb_redir_success) {=0A=
+        trace_usbredir_server_refused(id, hdr->endpoint, status,=0A=
+                                      USB_ENDPOINT_XFER_BULK,=0A=
+                                      s->ep[idx].type);=0A=
+        usbredir_server_bulk_reply(s, id, hdr, status, NULL, 0);=0A=
+        usbredirparser_free_packet_data(s->parser, data);=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    /* IN: what the host asked for. OUT: what the host sent. */=0A=
+    len =3D is_in ? (((uint32_t)hdr->length_high << 16) | hdr->length)=0A=
+                : (uint32_t)data_len;=0A=
+=0A=
+    /*=0A=
+     * Too big. Tell the host the transfer failed.=0A=
+     * Do not send back less data instead. The host would see the=0A=
+     * missing bytes as an error and reset the device.=0A=
+     */=0A=
+    if (len > USBREDIR_SERVER_MAX_BULK) {=0A=
+        trace_usbredir_server_bulk_too_big(id, hdr->endpoint, len);=0A=
+        usbredir_server_bulk_reply(s, id, hdr, usb_redir_inval, NULL, 0);=
=0A=
+        usbredirparser_free_packet_data(s->parser, data);=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    ep =3D usb_ep_get(device, pid, ep_nr);=0A=
+    rp =3D usbredir_server_pkt_alloc(len, idx);=0A=
+    rp->redir_id =3D id;=0A=
+    rp->type =3D USBREDIR_SERVER_BULK;=0A=
+    rp->bulk_hdr =3D *hdr;=0A=
+=0A=
+    usb_packet_setup(&rp->pkt, pid, ep, 0, s->next_id++, false, false);=0A=
+=0A=
+    /* OUT data comes from the host. IN data is written by the device. */=
=0A=
+    if (!is_in && len > 0) {=0A=
+        memcpy(rp->data, data, len);=0A=
+    }=0A=
+    usb_packet_addbuf(&rp->pkt, rp->data, len);=0A=
+=0A=
+    trace_usbredir_server_bulk(id, hdr->endpoint, len);=0A=
+    usbredirparser_free_packet_data(s->parser, data);=0A=
+    usbredir_server_submit(s, rp);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * The host sends an interrupt_packet. It is a request: interrupt OUT=0A=
+ * data to write, or a single IN request to answer.=0A=
+ */=0A=
+static void usbredir_server_interrupt_packet(void *priv, uint64_t id,=0A=
+    struct usb_redir_interrupt_packet_header *hdr,=0A=
+    uint8_t *data, int data_len)=0A=
+{=0A=
+    USBRedirServer *s =3D priv;=0A=
+    int idx =3D usbredir_server_ep_index(hdr->endpoint);=0A=
+    USBDevice *device =3D usbredir_server_device(s);=0A=
+    bool is_in =3D !!(hdr->endpoint & USB_DIR_IN);=0A=
+    int pid =3D is_in ? USB_TOKEN_IN : USB_TOKEN_OUT;=0A=
+    int ep_nr =3D hdr->endpoint & 0x0f;=0A=
+    USBRedirServerPkt *rp;=0A=
+    USBEndpoint *ep;=0A=
+    uint8_t status;=0A=
+    int len;=0A=
+=0A=
+    /* The host still waits for an answer, even to a request we refuse. */=
=0A=
+    status =3D usbredir_server_ep_status(s, hdr->endpoint,=0A=
+                                       USB_ENDPOINT_XFER_INT);=0A=
+    if (status !=3D usb_redir_success) {=0A=
+        trace_usbredir_server_refused(id, hdr->endpoint, status,=0A=
+                                      USB_ENDPOINT_XFER_INT,=0A=
+                                      s->ep[idx].type);=0A=
+        usbredir_server_interrupt_reply(s, id, hdr, status, NULL, 0);=0A=
+        usbredirparser_free_packet_data(s->parser, data);=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    /* IN: what the host asked for. OUT: what the host sent. */=0A=
+    len =3D is_in ? hdr->length : data_len;=0A=
+=0A=
+    ep =3D usb_ep_get(device, pid, ep_nr);=0A=
+    rp =3D usbredir_server_pkt_alloc(len, idx);=0A=
+    rp->redir_id =3D id;=0A=
+    rp->type =3D USBREDIR_SERVER_INTERRUPT;=0A=
+    rp->intr_hdr =3D *hdr;=0A=
+=0A=
+    usb_packet_setup(&rp->pkt, pid, ep, 0, s->next_id++, false, false);=0A=
+=0A=
+    /* OUT data comes from the host. IN data is written by the device. */=
=0A=
+    if (!is_in && len > 0) {=0A=
+        memcpy(rp->data, data, len);=0A=
+    }=0A=
+    usb_packet_addbuf(&rp->pkt, rp->data, len);=0A=
+=0A=
+    trace_usbredir_server_interrupt(id, hdr->endpoint, len);=0A=
+    usbredirparser_free_packet_data(s->parser, data);=0A=
+    usbredir_server_submit(s, rp);=0A=
+}=0A=
+=0A=
 static void usbredir_server_filter_reject(void *priv)=0A=
 {=0A=
     trace_usbredir_server_filter_reject();=0A=
@@ -1624,6 +1816,24 @@ static void usbredir_server_interface_info(void *pri=
v,=0A=
     /* The host should not send this to a device. Nothing to do. */=0A=
 }=0A=
 =0A=
+static void usbredir_server_alloc_bulk_streams(void *priv, uint64_t id,=0A=
+    struct usb_redir_alloc_bulk_streams_header *hdr)=0A=
+{=0A=
+    /* We do not advertise bulk streams. Nothing to do. */=0A=
+}=0A=
+=0A=
+static void usbredir_server_start_bulk_receiving(void *priv, uint64_t id,=
=0A=
+    struct usb_redir_start_bulk_receiving_header *hdr)=0A=
+{=0A=
+    /* We do not advertise this. Nothing to do. */=0A=
+}=0A=
+=0A=
+static void usbredir_server_stop_bulk_receiving(void *priv, uint64_t id,=
=0A=
+    struct usb_redir_stop_bulk_receiving_header *hdr)=0A=
+{=0A=
+    /* We do not advertise this. Nothing to do. */=0A=
+}=0A=
+=0A=
 static void usbredir_server_cancel_data_packet(void *priv, uint64_t id)=0A=
 {=0A=
     USBRedirServer *s =3D priv;=0A=
@@ -1664,7 +1874,9 @@ static void usbredir_server_cancel_data_packet(void *=
priv, uint64_t id)=0A=
 static void usbredir_server_send_cancelled(USBRedirServer *s,=0A=
                                            USBRedirServerPkt *rp)=0A=
 {=0A=
+    struct usb_redir_interrupt_packet_header intr;=0A=
     struct usb_redir_control_packet_header ctrl;=0A=
+    struct usb_redir_bulk_packet_header bulk;=0A=
 =0A=
     switch (rp->type) {=0A=
     case USBREDIR_SERVER_CTRL:=0A=
@@ -1674,6 +1886,21 @@ static void usbredir_server_send_cancelled(USBRedirS=
erver *s,=0A=
         usbredirparser_send_control_packet(s->parser, rp->redir_id,=0A=
                                            &ctrl, NULL, 0);=0A=
         break;=0A=
+    case USBREDIR_SERVER_BULK:=0A=
+        bulk =3D rp->bulk_hdr;=0A=
+        bulk.status =3D usb_redir_cancelled;=0A=
+        bulk.length_high =3D 0;=0A=
+        bulk.length =3D 0;=0A=
+        usbredirparser_send_bulk_packet(s->parser, rp->redir_id,=0A=
+                                        &bulk, NULL, 0);=0A=
+        break;=0A=
+    case USBREDIR_SERVER_INTERRUPT:=0A=
+        intr =3D rp->intr_hdr;=0A=
+        intr.status =3D usb_redir_cancelled;=0A=
+        intr.length =3D 0;=0A=
+        usbredirparser_send_interrupt_packet(s->parser, rp->redir_id,=0A=
+                                             &intr, NULL, 0);=0A=
+        break;=0A=
     default:=0A=
         return;=0A=
     }=0A=
@@ -1726,6 +1953,8 @@ static void usbredir_server_create_parser(USBRedirSer=
ver *s)=0A=
     s->parser->hello_func =3D usbredir_server_hello;=0A=
     s->parser->reset_func =3D usbredir_server_reset;=0A=
     s->parser->control_packet_func =3D usbredir_server_control_packet;=0A=
+    s->parser->bulk_packet_func =3D usbredir_server_bulk_packet;=0A=
+    s->parser->interrupt_packet_func =3D usbredir_server_interrupt_packet;=
=0A=
     s->parser->set_configuration_func =3D usbredir_server_set_configuratio=
n;=0A=
 =0A=
     /* The parser calls these directly, so they must not be NULL. */=0A=
@@ -1737,12 +1966,21 @@ static void usbredir_server_create_parser(USBRedirS=
erver *s)=0A=
     s->parser->device_disconnect_ack_func =3D=0A=
         usbredir_server_device_disconnect_ack;=0A=
     s->parser->interface_info_func =3D usbredir_server_interface_info;=0A=
+    s->parser->alloc_bulk_streams_func =3D usbredir_server_alloc_bulk_stre=
ams;=0A=
     s->parser->cancel_data_packet_func =3D usbredir_server_cancel_data_pac=
ket;=0A=
+    s->parser->start_bulk_receiving_func =3D=0A=
+        usbredir_server_start_bulk_receiving;=0A=
+    s->parser->stop_bulk_receiving_func =3D=0A=
+        usbredir_server_stop_bulk_receiving;=0A=
 =0A=
-    /* Capabilities: 64-bit IDs, connect_device_version, ep_info sizes */=
=0A=
+    /*=0A=
+     * Capabilities: 64-bit IDs, connect_device_version, ep_info sizes=0A=
+     * and 32-bit bulk lengths.=0A=
+     */=0A=
     usbredirparser_caps_set_cap(caps, usb_redir_cap_connect_device_version=
);=0A=
     usbredirparser_caps_set_cap(caps, usb_redir_cap_ep_info_max_packet_siz=
e);=0A=
     usbredirparser_caps_set_cap(caps, usb_redir_cap_64bits_ids);=0A=
+    usbredirparser_caps_set_cap(caps, usb_redir_cap_32bits_bulk_length);=
=0A=
 =0A=
     /*=0A=
      * In USB the host is the side that starts every transfer; a device=0A=
diff --git a/hw/usb/trace-events b/hw/usb/trace-events=0A=
index 9592ffb11c..162b9c2fcf 100644=0A=
--- a/hw/usb/trace-events=0A=
+++ b/hw/usb/trace-events=0A=
@@ -426,3 +426,9 @@ usbredir_server_nak_park(uint64_t id, int ep) "id %" PR=
Iu64 " ep %d"=0A=
 usbredir_server_nak_retry(uint64_t id, int ep) "id %" PRIu64 " ep %d"=0A=
 usbredir_server_ctrl_complete(uint64_t id, int status, int actual) "id %" =
PRIu64 " status %d actual %d"=0A=
 usbredir_server_ctrl_refused(uint64_t id, int status) "id %" PRIu64 " stat=
us %d"=0A=
+usbredir_server_bulk(uint64_t id, uint8_t ep, size_t len) "id %" PRIu64 " =
ep 0x%02x len %zu"=0A=
+usbredir_server_bulk_complete(uint64_t id, uint8_t ep, int status, int act=
ual) "id %" PRIu64 " ep 0x%02x status %d actual %d"=0A=
+usbredir_server_bulk_too_big(uint64_t id, uint8_t ep, uint32_t len) "id %"=
 PRIu64 " ep 0x%02x len %u"=0A=
+usbredir_server_refused(uint64_t id, uint8_t ep, int status, uint8_t want,=
 uint8_t got) "id %" PRIu64 " ep 0x%02x status %d, wanted type %u, it is %u=
"=0A=
+usbredir_server_interrupt(uint64_t id, uint8_t ep, size_t len) "id %" PRIu=
64 " ep 0x%02x len %zu"=0A=
+usbredir_server_interrupt_complete(uint64_t id, uint8_t ep, int status, in=
t actual) "id %" PRIu64 " ep 0x%02x status %d actual %d"=0A=
-- =0A=
2.43.0=0A=

