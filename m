Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2682E606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=UayDCMQ2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SI-0002sM-Am; Wed, 30 Dec 2026 20:59:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S2-0002mr-2X; Wed, 30 Dec 2026 20:59:35 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5Rw-0005s0-Li; Wed, 30 Dec 2026 20:59:32 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ui7DgFcd9MctS3A3xw/Bl33dKk1915yFBxHIuclJRwtI+6oQHRh8K1XafaTTlHwrUBUe5nJpyNlXP785gc6eU2H/IgmXdDNXn27BoJ8/vEjqjNOZ2kancLSAP2Wl/kcjqAWzC6lNqTkZFXf0ZMje1xBG7gdZE4qmHXbwf+JKT39SXAaxrg9JKdE3mdcj39fzPgesIuAP+vdY1ANzuH1lbmAz/SAHivTSh4Mup7bTpNWsW0/SIzpr8352iGbLBgFzUHJJi0OlluLaTSeGl5s9PcieoFEVdj83t3nRfND/JH9M/j/rrGsNW0O7cfxB/34JW7imGrdELwSFrST3dsiE/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uXTAOwjtMNEuWI62yQBmIap66QCyxCnJVzIsgEtxZRI=;
 b=U00McwAj3gCVg7uAHVOiNZrT7G3hxgjGNC8I03eY17AIGqg5v9e0NYOrVijwGqO9iF6BnkddCXJJfr7+xz3mgTPDkDSdydsEd8iGJ2Uz5NVVEfoySFfXyTFzye0DIXVs32Kw9Jqj8moqs4+U6yMBsZDI9m2z9vLqzN1wmfOLHmpZH4gGYXFUd9M4HNYoldxfYtJMw/axNnQRQk104uZGDB0xmG1OXzKVs/tvu4PFpPLaFaoE5OwrqI0Kvo/YFYxxzzNDlOvT0BvvoAzzZ6Frnwz2AicwHxYEV1CsdObICZ3uHw6pE19P1Hge4uvV3ksW2QXOp6WMxXtOYfrb42w2pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uXTAOwjtMNEuWI62yQBmIap66QCyxCnJVzIsgEtxZRI=;
 b=UayDCMQ2hBhNSXYcOuVbmk+cb4CDLyAKEMYdNmoz0bskoT98ugH8zDreyqVogl+xEjXFR0MRCWVcCp0nI4f54GKmwzLGwB+stRfAOlaBHJmqBMElohK/eaCh59+Bzr9OY7tibnda66uvjSq2OZYV9in6ArF7ryK8Ziu4zf0jGk6ERNMToe9sSxBQo6768wAyg/gwVnmowIi7IMtp5B8BIBGJT2pLPG/wAF3n0PF0rOyaMD56YPos6sE1zw/K8tM4FeWEl1af85ZyTnNPfZ3z6Uec5lNbkr7G3aE+zBNe6Esc6mydw7K8/FcONhN0YWvp+lCuaxcd21ivQDf1rjkTFw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by JH0PR06MB7211.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:17 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:16 +0000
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
Subject: [PATCH v10 02/19] hw/usb/hcd-xhci: Add an auto-hub property and leave
 it off
Thread-Topic: [PATCH v10 02/19] hw/usb/hcd-xhci: Add an auto-hub property and
 leave it off
Thread-Index: AQHdmMqKdgMUNGYGzUaSmGfI2zZGzg==
Date: Thu, 31 Dec 2026 01:59:16 +0000
Message-ID: <20261231015913.1659458-3-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|JH0PR06MB7211:EE_
x-ms-publictraffictype: Email
client-request-id: 40414103-8c28-49d6-9688-d2a76b7c3e5d
request-id: 910a0954-82e9-4e51-97c3-08df66e1ad17
x-ms-office365-filtering-correlation-id: 910a0954-82e9-4e51-97c3-08df66e1ad17
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|1800799024|366016|261223233116899003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|921020|38070700021|261028144727099003|261102123227099003|56012099006|10067099003|18002099003|22082099003;
x-microsoft-antispam-message-info: bwCSkM/v7OlB5AMOJyzzngzXd7L8XrUUH6Osl/fOxqR7LSZHt7zR7RiQIhHfO8maPIUG1Y4y2JP7HgEzGJFVsvMmo/vIcU++u7mGqulhNseg/jd3w5JVia7Eh6MC/jQRopouGVb/v21NjHdq0MsVeSr6OdKN+nhflbXdoODC7jDybKSdFFCsYTYV1BLXwUb2TH8HlGz5LKNUPsXhrppGpfdOiso5Rc3qvVk+HD8ekFFyUz7fF8Ypcj5xrOD5hnE2ZAV+ObC04K0MsErEVC6GSXI7EILVsIpemCeN04zo3GADvZ2KvXFBDkG2iQVSy0s2krthpzRUYm707kPAE/m8rAkTAiW60LUedV0EPKvvRj8tNhoOh9WjnIhoz0H2KTpvmDd3/3K/xGsjbf1fK5aKA+ok68AQHtfHh7pz3LkyAVuwrG4YL1669uu5y+PLt8XFJ3QuIztUFie80yEBo+tk1O+bLxZ8WrfnjSYLJusR6Z7PBFYSuab9MAAregBguo5Jt3/42H9+D1bzZmKW3p+Ptavf5Dva+U+hY8nKnxZUbIO6w7Mo2rL3pALdbXYB/99+DFCV2Vlp5/w7YQv0RlrRMD8UC3uqdD4FOKGjrGnXtVRaaa2fzWWJpbc5e41UNzsQuZoATejSD5SyJQuGt0mRPXG+69rvNVZwnBYJaZsasL8F4mdWD8J8dLjoC7jzzCyevQMgRjGXlCTympYZ5U/1A8bneW6jvox3JcIpNno8CCalQLO451wFzk3v4CRh0cB5
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(261223233116899003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(921020)(38070700021)(261028144727099003)(261102123227099003)(56012099006)(10067099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?P5e0ivPdlyh8YZpUrDCXFn8gJ4vrMLgey9XIKOxfZn54+rhqI5cWbqfbHc?=
 =?iso-8859-1?Q?oBDViI9P1Uj6mReFS85OSde841dHthJfWQyaHg17JcwfIiHadrM/53eZar?=
 =?iso-8859-1?Q?Jgo9Djz+d2uMJJmsbafIhcsOi8tcX/VZldiarb7Afb6wpFP9trusOfHsZp?=
 =?iso-8859-1?Q?Pn4ZSF/3Z7htCEhtP15w/r2NKFfVZKhEksSH2bCYa80HPipRL2XCsJ4LZP?=
 =?iso-8859-1?Q?ydniFJE6g7wraN5sX0kwjru66sFXP9jkSqapay9t+rYwDYSOt32lRtBJbo?=
 =?iso-8859-1?Q?tr02imRlzKxVPqPdEgnU8YenXQw42eR9ZEdykfsitz/liu8VIYd/eCT5wC?=
 =?iso-8859-1?Q?3HfYBBWFZwg3Qg8KoYNj+zR/CfQt+c31kjgukZE3CU4q2zQVDVKuL6iSBG?=
 =?iso-8859-1?Q?dtUQ95haYUUAznZxajBKbhw+W4Fu2f2tQgz/Qhi4nl6TRtjoSP8TL7WTH5?=
 =?iso-8859-1?Q?SzMGp7N/Hc1jisZ6BOwJCtJMG7rR2qPQYBsR6uBpcg+XG2rsbQI/ya4G1Z?=
 =?iso-8859-1?Q?IaPUmvxrrxkosf0JbBpwAQa6zPFBqtqHGVefqIeCYRPhvkiBSB6iVpEA/j?=
 =?iso-8859-1?Q?Dx55rOPUgYSSUu9tKY1P4ZY8l+/RgAYyFjvOnYv1/a74ZEd1NESpw+y0Ih?=
 =?iso-8859-1?Q?YppCJPeQPV7d4zB0TETEqHLihycZq8g0v4DdpHjcl3q/DhDtVKVwUPrB00?=
 =?iso-8859-1?Q?iSvWp55X48ZLjppRlUVJRCX7IByjx2y5ucg0kF06WcNgvr/aPyAQtslR1j?=
 =?iso-8859-1?Q?LC3mVh6gqrmOljYPzHnqszzJi5qNeUO0Lwc35pCgCv1WIXeb6tf3bHhAxS?=
 =?iso-8859-1?Q?+MXZmmgUlR73h2Jylb8+7eQhjfm1rQvuqXbP4gAYhJ7DHF7QSMu0fjZmEL?=
 =?iso-8859-1?Q?7HTo8+4EAJxqt8yIOkZ4E1GGeGLpsxxi7lIlE67fMQ8wILD7pYwGrR4zM3?=
 =?iso-8859-1?Q?eMQ9UAK83/zMa9A5b2RO7WOD82Gf5F3jtBFKT07Jwj+cVkGlCVJDXPadmW?=
 =?iso-8859-1?Q?Csso75a4Qbg8Q7qrTOHcfmGuCHXBiJOaGJm1SD6Zd9OXpcsf71ZbivZXo/?=
 =?iso-8859-1?Q?WmmXP/UJ0PcWkylYaIvmVDWJHENHu0zM5vVVrViFODhhQ4dXFoT7aGvKLj?=
 =?iso-8859-1?Q?w1hnN7P+ldA5R6+0vyHP+kQRSG82B3uEQO9o21cF0NZ4Y/LAP+xVrrSnNJ?=
 =?iso-8859-1?Q?IXOrk+iPD0twYJEKMzRznNlyMB2pJwn5nr68XHuKTob5Bq2zb1wLBxd72J?=
 =?iso-8859-1?Q?M6jEsXgQpSl/f2b57aYOwg4gLIPrOXyTca4yDSpgK8b1coOWTppaBZo53b?=
 =?iso-8859-1?Q?YjrUBXArOOGcU2TTb9GOHWDX+LRVhgoHxqcu++09VqwugIMi21NmJOZ2MN?=
 =?iso-8859-1?Q?2X87497jk9NFcCS8Q1Jvjr0RMT4QDH0AXmhCX9WHJTJu3Khkn712dF9XDy?=
 =?iso-8859-1?Q?gKCigSyL2ihE7gvdo4mKw3HPvnnob5PKdd4CsaODbB0lEK16oKVA4XJDG4?=
 =?iso-8859-1?Q?ER56huikuxtx8fGNw6s2y8QbHhkCZM5I2Noe11aj/GgUS6eKr4EbYTHDhC?=
 =?iso-8859-1?Q?xnvgJVIN508R2hrVGnxcqHUKeA+RPNSMEwTbb40I9vA86ofA/T3dMuu3XQ?=
 =?iso-8859-1?Q?n0QP6Fz9afX7iAr7BZwj91GLw+2x7s1id0tfeEeIOnKjXtqbfDobNLppxp?=
 =?iso-8859-1?Q?pVw5PIscNqb579AwSsD9RmcOZ40yPcR/JfvqepatVyh5CRDBSUPxtRyAhF?=
 =?iso-8859-1?Q?NmhrDZLe560k/aAbTJMVJ6y8fvFIvSNPbLQY7UOXRJsEsY2dA2a6W/VEuX?=
 =?iso-8859-1?Q?sMKbZwjYRg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OGwRzvLGmDDr8uBkCmwpJpTrF1M3WAiSLiSp9sMMPxI/9+jQOl1S/VCqrmBM/G62k8edRC7VqSAEWtHX98RDLy+Ku3zwkJO1WDOj7N2dwlwp/xKfi124R6+cktpPQgXHgVY+sT4h1fH84ZyWEUBEgYWLIgbsUrwc6jWlvZ1i0M58tMD/scu155o8RHcZ4O2532JpGx7SwfvZYGW5Qv9LoDuCk3RwGd7lofmdscWXMs7Ug5xqr6+qlk4WOHK+TOV6qyQfYVVmDkyYYra2310xql0N8hiFUO1+SGUVwwzBokIBLqxIKgi75mouHTLOwOVe+MVdMu+klGIHsMM8YwE/FA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 910a0954-82e9-4e51-97c3-08df66e1ad17
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:16.6945 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mXrWxn2pP9FPaGdJgcwnzQbHAeKINrx33YPeos1v9hH7Gl/C4rSqf0RD8QaIGQT73pcHzM3+0tGAO/eEfiDslkAagamsArfl3nxnHDMozYY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR06MB7211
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

xHCI has up to 15 root ports and does not need a hub to fit more=0A=
devices.=0A=
=0A=
Add auto-hub and leave it off. hw_compat_11_2 turns it on, so an older=0A=
machine type keeps the hub it has today and a guest saved by an older=0A=
QEMU still loads.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Reported-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
---=0A=
 hw/usb/hcd-xhci.h | 1 +=0A=
 hw/core/machine.c | 4 +++-=0A=
 hw/usb/hcd-xhci.c | 2 ++=0A=
 3 files changed, 6 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/hw/usb/hcd-xhci.h b/hw/usb/hcd-xhci.h=0A=
index 5cb9e06d1d..a3eaf2ebb6 100644=0A=
--- a/hw/usb/hcd-xhci.h=0A=
+++ b/hw/usb/hcd-xhci.h=0A=
@@ -191,6 +191,7 @@ typedef struct XHCIState {=0A=
     uint32_t numslots;=0A=
     uint32_t flags;=0A=
     uint32_t max_pstreams_mask;=0A=
+    bool auto_hub;=0A=
     void (*intr_update)(XHCIState *s, int n, bool enable);=0A=
     bool (*intr_raise)(XHCIState *s, int n, bool level);=0A=
     /*=0A=
diff --git a/hw/core/machine.c b/hw/core/machine.c=0A=
index e2b9fa223a..20387eac63 100644=0A=
--- a/hw/core/machine.c=0A=
+++ b/hw/core/machine.c=0A=
@@ -41,7 +41,9 @@=0A=
 #include "qemu/audio.h"=0A=
 #include "hw/arm/smmuv3.h"=0A=
 =0A=
-GlobalProperty hw_compat_11_2[] =3D {};=0A=
+GlobalProperty hw_compat_11_2[] =3D {=0A=
+    { "base-xhci", "auto-hub", "on" },=0A=
+};=0A=
 const size_t hw_compat_11_2_len =3D G_N_ELEMENTS(hw_compat_11_2);=0A=
 =0A=
 GlobalProperty hw_compat_11_1[] =3D {=0A=
diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c=0A=
index 32c3b78b3f..dc2d658794 100644=0A=
--- a/hw/usb/hcd-xhci.c=0A=
+++ b/hw/usb/hcd-xhci.c=0A=
@@ -3409,6 +3409,7 @@ static void usb_xhci_init(XHCIState *xhci)=0A=
     xhci->numports =3D xhci->numports_2 + xhci->numports_3;=0A=
 =0A=
     usb_bus_new(&xhci->bus, sizeof(xhci->bus), &xhci_bus_ops, xhci->hostOp=
aque);=0A=
+    xhci->bus.auto_hub =3D xhci->auto_hub;=0A=
 =0A=
     for (i =3D 0; i < usbports; i++) {=0A=
         speedmask =3D 0;=0A=
@@ -3691,6 +3692,7 @@ static const Property xhci_properties[] =3D {=0A=
     DEFINE_PROP_UINT32("p3",    XHCIState, numports_3, 4),=0A=
     DEFINE_PROP_LINK("host",    XHCIState, hostOpaque, TYPE_DEVICE,=0A=
                      DeviceState *),=0A=
+    DEFINE_PROP_BOOL("auto-hub", XHCIState, auto_hub, false),=0A=
 };=0A=
 =0A=
 static void xhci_reset_hold(Object *obj, ResetType type)=0A=
-- =0A=
2.43.0=0A=

