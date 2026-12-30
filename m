Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF10E606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=kpKbULUM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximbL-00064l-SX; Wed, 30 Dec 2026 00:51:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZX-0004zI-SK; Wed, 30 Dec 2026 00:50:04 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZV-0005vo-Li; Wed, 30 Dec 2026 00:50:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v3O3XahWcc5OYTR4EmfNPBy9mP1XxrNBzdY3HvrkOMplyauNehMnyWd8sUPYCrLVLbYFuGJUiq8U8JxYIkcnoGQ/oUarWL2G40z18uGCP7jGOdsY5CK5ddrT9gG+hdPIRiT7xsFwUJApYYrb5Il8TAryC0lBr2lgxNsem1S2rvGOIex0S9TkQfetTHK4NGvsyoJnJil3nVGhbtUTQj6Anq2jjTLWTuKdqpG90YfCMQqqlbfzNhdYVuTwxn+jFsEfaHoKDaYbYss/yUDG8YJsyxsBO8Wl1wff27Ic+QqSVsawOmnakQ4y6kkX2TZb0E/q0NJrWZ1+w7kXvRzhywylLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i9wTGjCABXS9CGN1YW5yp/c+T8Zjo/j4SSI2WBiY5qA=;
 b=nYgZdA6XsmQJwOTrT4whUN/4Brpy9c0QQA6hGGmN///JlGkbDNG1rB1B0g98+NP3ZEM35M5/w0vyQBEwJCS6r37RwK7pC7waWLURT45gLMxd3EZnrYw8wX8fuxwatzqbgezCBMprgECP/L5kpT0wlI5s4GgFcy+boAHjZ8z7D8lnwY7UAkpEXBzXGkT58N/gWMfEqMzGqqgCwuSdHJoaSrMAEY7yupvcmp6p8e4BF/LqRcSAGp69zvXHrtOQhYPQ71ZFzLh5RZc3fnUZrHKobZP6csmNN3amsOmpC9rJWOf5Zj9HO9CFPlLR3KYUFRnZdabXKvjx9k0vaiKy+wzBsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i9wTGjCABXS9CGN1YW5yp/c+T8Zjo/j4SSI2WBiY5qA=;
 b=kpKbULUMbBzgw80J/4gVufeKaCXIWrF4YU5mY/KtontD0rUbeBi8UPr3pS4G+560bAWQ9doM3vp2jwCXr+ndFz+dl9U30UZ2joWX0R7/C1vsvVZl42ia7/9b1VBJYyfJGIjFJLFdjx+oVOliKkxZbV2GR8+hudQXgw0nWAFgpOWwdOQ62T9cfNzcd6Cyg9aYDG4Q2etvYJT1tW5UnMqCi3UfYK9FhO/ca50kfqzFBkjkfVBfTJN5zS/iqFPnRyxuGOGIkep8Rx5zM5dgp/JwubNKdRvjyctHZlg8pA4/04ex0g1ZYqLssOkZYgnxA4QoZ5N8lm3BBOMBSi3QCD1Iaw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by JH0PR06MB7326.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:55 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:55 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 12/27] hw/intc/aspeed_intc: Remove the old SSP models
Thread-Topic: [PATCH v1 12/27] hw/intc/aspeed_intc: Remove the old SSP models
Thread-Index: AQHdmCGY0gvRwIbvDEqov+WHj+7VfA==
Date: Wed, 30 Dec 2026 05:49:55 +0000
Message-ID: <20261230054939.2760302-13-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|JH0PR06MB7326:EE_
x-ms-publictraffictype: Email
client-request-id: 31d361d6-daa8-4bdd-9f49-e22082ae310a
request-id: 3b01f030-60b9-4e9f-c676-08df6638bb2e
x-ms-office365-filtering-correlation-id: 3b01f030-60b9-4e9f-c676-08df6638bb2e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|5023799004|56012099006|38070700021|22082099003|18002099003|261026140227099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|261021121427099003|261009221227099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: dH8bLP4ekPSECFXpFSZ0X58pP+ptbqHbFWYGHO4d26fdB8vgrtRCjAqoHlCYp8cmSBAQdDZPC0vRRifsoWApc4+jgvBrYNEQtaWCjs0dtlYL5nMJZ1Tb8f5jep3Vw29xvAsxmOvgWduErJwP3oqmNl/B242yyw3Ovzi/m4sXACfgU+4G3cNZ5yLtzWSJUI9JUxcOGZJpIH4tfASzrcAABh1aCNOUMfmewBczvua6hLbGZEyrLtQ0fk89SO6NN+CwSQr7esREjSfyYeQ/jm2h1Tz4cdIyEUbD5Kqb+VRg2CJaJl0VGysMzh20hI6QetOwblpdej4D0D6TCa3auO20y3cw4UW6tbzzbHDWcCiNBBnvZiDdaVkCTKV1CJtRka/lRmEh2uzlKSPP06yYh6uECaIItJiYbb7gYI5Sk5VV/1l5/3sKyUjIPhS9ctfYayAWy0GcND5mFGIMYsgww1M9boT9uMLiDx9FdjL+3Y9BaTLIIiqD0ZsGl96QmVFXPD0Qzp26PceXcL5op2EjxGLnnHooks7zmCiHurtbr4dhn4AU+8WCa0hn7csQycky+pd4+2Z5J5KCcPAoofrIzgkVomj1BaKT5qjAHtOb77llnXyyxtMdbEhMyw/9YGNYqYkazKp4iv7gQYAygnQXr/PHR7r0R4TmsfuD11ZxFNJkS/uHH2hZCQJFaTLjAAVbpz/YkrE5ye1K01dOiNOdXN+22gODDyBchYKLJ45529BbbCw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(5023799004)(56012099006)(38070700021)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261009221227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?IAnv/oxC6EKMuSpVUbA+xrRGRnP9ggJU4hACkkkx3R/QETC3t/Zf8PTKnu?=
 =?iso-8859-1?Q?G3boCf1M0K3EVD22OUhN6f7pfs38uXYBOdra1FiSoU1NiIMCFO3xhz0D8S?=
 =?iso-8859-1?Q?95ZdXnEUn9ZwoD5WSWSrFV5guTDmHk3lTux6i0Et+HQREl692cg1bvMKPa?=
 =?iso-8859-1?Q?84E3O09A8af/avZ8kgtqhb8OsKSQQIzEPi52+zS6VO+o8MMkC0xwZMfNBe?=
 =?iso-8859-1?Q?f7fYk59TEtLjSgc/ADKdvCVPXW5QrvqtyEv6UkwnsDb0fVYQTorz1Mwk1Y?=
 =?iso-8859-1?Q?F5rIRqGUJgmimhTR+0GQe51A40PY/AzpuK/RKTm0QK1H2pQ2tMTEro6ec5?=
 =?iso-8859-1?Q?oIAv/jeLV3Yh4WGR4CFeFXS0Uts6JdLBbrNYD5WzELE8hIyUcP7B0hQ2di?=
 =?iso-8859-1?Q?8jCkSKTAQ/yIhEJgJ0mh19lGpms3atKXLSN2EL8zHgSXu2rdk2QZwHc+Aa?=
 =?iso-8859-1?Q?pfjDb2BxbNO65wpA0f47+ormNUhPIzPohO1bFn2fK8gXKWO/p48Uebihnm?=
 =?iso-8859-1?Q?SYLmCI2RWDiBjDl15D2VWzUXv/C07HmqfgnnEV/4yE2R/DrNJXr8nxHRSc?=
 =?iso-8859-1?Q?1w3VeMVoI/WiWLUsKYKa9yZmAwRtJefXILkLujknAcmwXp9BU3vh6SX/0M?=
 =?iso-8859-1?Q?WtDRhQANLzLRjd91pLpwEesDdQynvGm4947pn1xXXDp2GWr5KAZe2QOGZn?=
 =?iso-8859-1?Q?Nzja1TOODGSfdN1TgWFA5Z3mhU55sBnikS9/vuYoerwUJt/it7T/DV5zfl?=
 =?iso-8859-1?Q?Eb5hYA6zmyrWsIQ7BxSxS4OrKKNRMAbIZMw5VHgsJkTMyII0OdiuCZ4Ibz?=
 =?iso-8859-1?Q?OLF6YEUA+9zBjccIjj7N6ib7R8qiXvum+6VeKopYMOTdJe4s494GdBC2bB?=
 =?iso-8859-1?Q?xUF1BWPttQtubHRVfR2AIA8TMlwbF9GHDhqIrr0k8aX0VRaUCuPFQs/olW?=
 =?iso-8859-1?Q?g5kFJ6mhHeaC34BmP1CXapu1HZFihVNrUS01CcrK5/OKs1wnGwLsyuBIps?=
 =?iso-8859-1?Q?iDJvUM54qh5BiFyiJoh8rkyzJLV4vgxDCvj5x+YS05rrfYmzlMisMoHRRt?=
 =?iso-8859-1?Q?1pErWpkYHnfWO3H9RXm8rSAbzfiMhMdJYHhCgXNb94W05x9AnhXYq9+zCH?=
 =?iso-8859-1?Q?GC6kUEbD0Xay9U22rng323yhRyPqRnW0K1qrZxWaD5sw/s78+TX//ml2Ma?=
 =?iso-8859-1?Q?6qc4BEfZVs0rZwdoZyh051jSPTb+KYBFVH1UT7krUQuI/vkrRqHbJoigVS?=
 =?iso-8859-1?Q?muOPcxIuV7BWbfrLyQ46ZbOe2MK4Jlql7IGBWyWkIZCT5e5eELxZqjUSxc?=
 =?iso-8859-1?Q?76rmlFZMTJ0Lo+OdD4l2BpXsBnwWQJtIAbCbHK+pQnBt7kGLnzhnH+Amee?=
 =?iso-8859-1?Q?7KCgp1ToEX0AkRb+OyA9la87h9hRCjPxE31b2Hn6UQgHDx0/Oen50UNdwX?=
 =?iso-8859-1?Q?mMma8TTKEkWwI341mc0aSh/o9qivPFb1tWqc2fksBq9+0zyjatkwscCegu?=
 =?iso-8859-1?Q?6sUL8VNSMkTki9fwuOmdaxpcLYV6tKyNUX4uw8RY2Cmg82SOk7ayowK1si?=
 =?iso-8859-1?Q?4JPhTBnA7oMyjdkfsxLfOQwPpLc1kMZ60hMogNsk876Uw8dk7VBvSG8mzJ?=
 =?iso-8859-1?Q?A2YQ2j2PWZxRGOwSq9NjzsUtuJDOJN1SkYFCs+w9LC2QB8utVMSubrT/Kb?=
 =?iso-8859-1?Q?hD+k5infg46jiVsOy6/KquG/lKWBEH4AXMBfjqcThSl+EXieLgXWnO5hMu?=
 =?iso-8859-1?Q?nVMmzFCI6Ux2Xu7ooEa3XV4YTwU8CKn8rbm6nNxzndG26hSRCxvr9N+87t?=
 =?iso-8859-1?Q?cBBToQAF4Q=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b01f030-60b9-4e9f-c676-08df6638bb2e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:55.3331 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +PacCLSq9ZTA1SfkH5c9L7uJwisBZT9bCyMvBRCP/ZduaMHkIa999lVPr+tuqYJOQkWdOAfw6R/1txTlEn1kZKSRoJ50BzWnZDIgCy4Y+Cc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR06MB7326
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

The SSP uses the INTC and INTCIO of the PSP. Nothing uses the SSP INTC and=
=0A=
SSP INTCIO models, so remove them.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |   2 -=0A=
 hw/intc/aspeed_intc.c         | 133 ----------------------------------=0A=
 2 files changed, 135 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index cb29babf9f..ab495d4117 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -16,8 +16,6 @@=0A=
 #define TYPE_ASPEED_2700_INTCIO TYPE_ASPEED_INTC "io-ast2700"=0A=
 #define TYPE_ASPEED_2700_INTCIOEXP1 TYPE_ASPEED_INTC "-ast2700-ioexp1"=0A=
 #define TYPE_ASPEED_2700_INTCIOEXP2 TYPE_ASPEED_INTC "-ast2700-ioexp2"=0A=
-#define TYPE_ASPEED_2700SSP_INTC TYPE_ASPEED_INTC "-ast2700ssp"=0A=
-#define TYPE_ASPEED_2700SSP_INTCIO TYPE_ASPEED_INTC "io-ast2700ssp"=0A=
 #define TYPE_ASPEED_2700TSP_INTC TYPE_ASPEED_INTC "-ast2700tsp"=0A=
 #define TYPE_ASPEED_2700TSP_INTCIO TYPE_ASPEED_INTC "io-ast2700tsp"=0A=
 =0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index e1518cc826..62a51653e1 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -708,28 +708,6 @@ static void aspeed_intc_write(void *opaque, hwaddr off=
set, uint64_t data,=0A=
     }=0A=
 }=0A=
 =0A=
-static void aspeed_ssp_intc_write(void *opaque, hwaddr offset, uint64_t da=
ta,=0A=
-                                        unsigned size)=0A=
-{=0A=
-    AspeedINTCState *s =3D ASPEED_INTC(opaque);=0A=
-    const char *name =3D object_get_typename(OBJECT(s));=0A=
-    uint32_t reg =3D offset >> 2;=0A=
-=0A=
-    trace_aspeed_intc_write(name, offset, size, data);=0A=
-=0A=
-    switch (reg) {=0A=
-    case R_SSPINT160_169_EN:=0A=
-        aspeed_intc_enable_handler(s, offset, data);=0A=
-        break;=0A=
-    case R_SSPINT160_169_STATUS:=0A=
-        aspeed_intc_status_handler_multi_outpins(s, offset, data);=0A=
-        break;=0A=
-    default:=0A=
-        s->regs[reg] =3D data;=0A=
-        break;=0A=
-    }=0A=
-}=0A=
-=0A=
 static void aspeed_tsp_intc_write(void *opaque, hwaddr offset, uint64_t da=
ta,=0A=
                                         unsigned size)=0A=
 {=0A=
@@ -861,38 +839,6 @@ static void aspeed_intcio_write(void *opaque, hwaddr o=
ffset, uint64_t data,=0A=
     }=0A=
 }=0A=
 =0A=
-static void aspeed_ssp_intcio_write(void *opaque, hwaddr offset, uint64_t =
data,=0A=
-                                unsigned size)=0A=
-{=0A=
-    AspeedINTCState *s =3D ASPEED_INTC(opaque);=0A=
-    const char *name =3D object_get_typename(OBJECT(s));=0A=
-    uint32_t reg =3D offset >> 2;=0A=
-=0A=
-    trace_aspeed_intc_write(name, offset, size, data);=0A=
-=0A=
-    switch (reg) {=0A=
-    case R_SSPINT160_EN:=0A=
-    case R_SSPINT161_EN:=0A=
-    case R_SSPINT162_EN:=0A=
-    case R_SSPINT163_EN:=0A=
-    case R_SSPINT164_EN:=0A=
-    case R_SSPINT165_EN:=0A=
-        aspeed_intc_enable_handler(s, offset, data);=0A=
-        break;=0A=
-    case R_SSPINT160_STATUS:=0A=
-    case R_SSPINT161_STATUS:=0A=
-    case R_SSPINT162_STATUS:=0A=
-    case R_SSPINT163_STATUS:=0A=
-    case R_SSPINT164_STATUS:=0A=
-    case R_SSPINT165_STATUS:=0A=
-        aspeed_intc_status_handler(s, offset, data);=0A=
-        break;=0A=
-    default:=0A=
-        s->regs[reg] =3D data;=0A=
-        break;=0A=
-    }=0A=
-}=0A=
-=0A=
 static void aspeed_tsp_intcio_write(void *opaque, hwaddr offset, uint64_t =
data,=0A=
                                 unsigned size)=0A=
 {=0A=
@@ -947,28 +893,6 @@ static const MemoryRegionOps aspeed_intcio_ops =3D {=
=0A=
     }=0A=
 };=0A=
 =0A=
-static const MemoryRegionOps aspeed_ssp_intc_ops =3D {=0A=
-    .read =3D aspeed_intc_read,=0A=
-    .write =3D aspeed_ssp_intc_write,=0A=
-    .endianness =3D DEVICE_LITTLE_ENDIAN,=0A=
-    .impl.min_access_size =3D 4,=0A=
-    .valid =3D {=0A=
-        .min_access_size =3D 4,=0A=
-        .max_access_size =3D 4,=0A=
-    }=0A=
-};=0A=
-=0A=
-static const MemoryRegionOps aspeed_ssp_intcio_ops =3D {=0A=
-    .read =3D aspeed_intcio_read,=0A=
-    .write =3D aspeed_ssp_intcio_write,=0A=
-    .endianness =3D DEVICE_LITTLE_ENDIAN,=0A=
-    .impl.min_access_size =3D 4,=0A=
-    .valid =3D {=0A=
-        .min_access_size =3D 4,=0A=
-        .max_access_size =3D 4,=0A=
-    }=0A=
-};=0A=
-=0A=
 static const MemoryRegionOps aspeed_tsp_intc_ops =3D {=0A=
     .read =3D aspeed_intc_read,=0A=
     .write =3D aspeed_tsp_intc_write,=0A=
@@ -1183,53 +1107,6 @@ static void aspeed_2700_intcio_class_init(ObjectClas=
s *klass, const void *data)=0A=
     aic->has_group_route_regs =3D true;=0A=
 }=0A=
 =0A=
-static AspeedINTCIRQ aspeed_2700ssp_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS=
] =3D {=0A=
-    {0, 0, 10, R_SSPINT160_169_EN, R_SSPINT160_169_STATUS,=0A=
-     ASPEED_INTC_ROUTE_SSP},=0A=
-};=0A=
-=0A=
-static void aspeed_2700ssp_intc_class_init(ObjectClass *klass, const void =
*data)=0A=
-{=0A=
-    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_CLASS(klass);=0A=
-=0A=
-    dc->desc =3D "ASPEED 2700 SSP INTC Controller";=0A=
-    aic->num_lines =3D 32;=0A=
-    aic->num_inpin_groups =3D 1;=0A=
-    aic->num_outpin_groups =3D 10;=0A=
-    aic->nr_regs =3D 0x2B08 >> 2;=0A=
-    aic->reg_ops =3D &aspeed_ssp_intc_ops;=0A=
-    aic->inpin_group_names =3D aspeed_intc_inpin_group_names;=0A=
-    aic->irq_table =3D aspeed_2700ssp_intc_irqs;=0A=
-    aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700ssp_intc_irqs);=0A=
-}=0A=
-=0A=
-static AspeedINTCIRQ=0A=
-aspeed_2700ssp_intcio_irqs[ASPEED_INTC_MAX_INPIN_GROUPS] =3D {=0A=
-    {0, 0, 1, R_SSPINT160_EN, R_SSPINT160_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
-    {1, 1, 1, R_SSPINT161_EN, R_SSPINT161_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
-    {2, 2, 1, R_SSPINT162_EN, R_SSPINT162_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
-    {3, 3, 1, R_SSPINT163_EN, R_SSPINT163_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
-    {4, 4, 1, R_SSPINT164_EN, R_SSPINT164_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
-    {5, 5, 1, R_SSPINT165_EN, R_SSPINT165_STATUS, ASPEED_INTC_ROUTE_SSP},=
=0A=
-};=0A=
-=0A=
-static void aspeed_2700ssp_intcio_class_init(ObjectClass *klass,=0A=
-                                             const void *data)=0A=
-{=0A=
-    DeviceClass *dc =3D DEVICE_CLASS(klass);=0A=
-    AspeedINTCClass *aic =3D ASPEED_INTC_CLASS(klass);=0A=
-=0A=
-    dc->desc =3D "ASPEED 2700 SSP INTC IO Controller";=0A=
-    aic->num_lines =3D 32;=0A=
-    aic->num_inpin_groups =3D 6;=0A=
-    aic->num_outpin_groups =3D 6;=0A=
-    aic->nr_regs =3D 0x1d8 >> 2;=0A=
-    aic->reg_ops =3D &aspeed_ssp_intcio_ops;=0A=
-    aic->irq_table =3D aspeed_2700ssp_intcio_irqs;=0A=
-    aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700ssp_intcio_irqs);=0A=
-}=0A=
-=0A=
 static AspeedINTCIRQ aspeed_2700tsp_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS=
] =3D {=0A=
     {0, 0, 10, R_TSPINT160_169_EN, R_TSPINT160_169_STATUS,=0A=
      ASPEED_INTC_ROUTE_TSP},=0A=
@@ -1296,16 +1173,6 @@ static const TypeInfo aspeed_intc_types[] =3D {=0A=
         .parent =3D TYPE_ASPEED_INTC,=0A=
         .class_init =3D aspeed_2700_intcio_class_init,=0A=
     },=0A=
-    {=0A=
-        .name =3D TYPE_ASPEED_2700SSP_INTC,=0A=
-        .parent =3D TYPE_ASPEED_INTC,=0A=
-        .class_init =3D aspeed_2700ssp_intc_class_init,=0A=
-    },=0A=
-    {=0A=
-        .name =3D TYPE_ASPEED_2700SSP_INTCIO,=0A=
-        .parent =3D TYPE_ASPEED_INTC,=0A=
-        .class_init =3D aspeed_2700ssp_intcio_class_init,=0A=
-    },=0A=
     {=0A=
         .name =3D TYPE_ASPEED_2700TSP_INTC,=0A=
         .parent =3D TYPE_ASPEED_INTC,=0A=
-- =0A=
2.43.0=0A=

