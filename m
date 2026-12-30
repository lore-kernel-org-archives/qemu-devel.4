Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C726C606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=EmUzauO8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcH-0007tO-Fq; Wed, 30 Dec 2026 00:52:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZg-00052m-62; Wed, 30 Dec 2026 00:50:13 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZb-0007HO-Pu; Wed, 30 Dec 2026 00:50:10 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XNXentN1SiLV5OE+BAg7ItJOMI3DqqRS5EeLOSyMJXs+IQPz5nNnOpoE+2PpR3An3jxiQib3awE+iKuavda1G+ea5y4veLwbLYlXXSUxvCxh6uBOzkBowkllpAplQU/USAElA73wj6AbvkiFnJK3IXQgYHHI47ZAMbEy5xoyj1imhNluMwUOsRmWlr/zPgwD0Rkl+pZQivmOBgMwrMjMuU8LcbthTgT1URXVVboSdsqh4sdLS7rh97jM3MofRlv3O91r9WwJJ569r3duAVRhp2/dIjACVaJ+vbufo+HPgqiMdPmZFzvaw3mczqcs0jbhKxc83JKQYpvCvXbHVO5I9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lU47q24tTHSJdOyBbQ/7CPJUemJS+ymUgFQzr+f9+1k=;
 b=t6Vm22EipmSb5rtpKeGUhuPSlbFKVAiw+hzl62aQncEttoIjk9T2EJLoSNssMNbtBJl5PoZ/JjB7WITmHI8bRJyaycTw5/AY5kjInHTFPSuwIh2fw8sAQJlcz+6uTe08fLXX9iIZ6ZLQjtkzrRgntRwgvBCrHKoUd7hXGqY20Ac3+FUtE4YJ417oX+N6cNAMt/+XSxf3JygqlQXnAo0GaxMrY0TczQVXjHQJ1mJi1Y2f6Bc4+/Alu4U3Fr8MjQKw1EiW6hyi1GXpuRaTpkECXk5gb4p8ZywlajK9YS4OuT7R2JcrunCg6RIda73NuXCNlGjCZiGPjws2Ax82zp5YSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lU47q24tTHSJdOyBbQ/7CPJUemJS+ymUgFQzr+f9+1k=;
 b=EmUzauO8Gq9rRBzLR8diMNqofStqapct3jfxjVVTbFxK03Gj4TqKhdowL0ZU9mkBO2CqnS2sAoEGydYKmLoWdeV4gapGXX4xH6tzvxw1Ibp6kdZGgFGdBCTaIk0WHBkxn77Cqi2CPfKFENkab16M5psPc0KDJyMDffsZyzlLRghNaxkTaIKExs88HmJ6sEG9BWGlbObU+KpGhI9heU500414vIsVPfqxnOSEQhChr5CI0dcqLUEHbt7I1sk+RY/isBdTv/MS3g1EQ8TkZSC5zwiRxfJmIC9KRnXLiOXT1hGDjaPWpeSFI/ZuHaW0BFMn+g6HjZPWnduBTgXDnJmCzg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SI4PR06MB8921.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:03 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:03 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 18/27] docs/specs/aspeed-intc: Describe the AST2700
 interrupt routing
Thread-Topic: [PATCH v1 18/27] docs/specs/aspeed-intc: Describe the AST2700
 interrupt routing
Thread-Index: AQHdmCGdjl+pZ3sQYESOsK379/G10A==
Date: Wed, 30 Dec 2026 05:50:02 +0000
Message-ID: <20261230054939.2760302-19-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SI4PR06MB8921:EE_
x-ms-publictraffictype: Email
client-request-id: e34cbf99-ef23-45d1-bca6-77f188334f09
request-id: 81a3c374-c38c-4ce9-e4f0-08df6638bfad
x-ms-office365-filtering-correlation-id: 81a3c374-c38c-4ce9-e4f0-08df6638bfad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|261223233116899003|366016|22082099003|18002099003|10067099003|261026121527099003|261021123027099003|261009223027099003|261022075727099003|261102123227099003|261021121427099003|56012099006|38070700021|3023799007;
x-microsoft-antispam-message-info: d0R5LV/eNX5MCZFAaZkU5/se533O6TYcSanK+B0lNV8V4vTC04lWSG9DlXa0eNA55U1+oKLspmjNzPvMEQ2uwb/xfnGkxzgAuCDxDUGjph980/8K2/kt+HekwZsnig1lLQ+inFz8A7z+OB1KbEQ4eH08CSI+0TyRswD64VAdSlyFfVRoofDbeDQjoqE9uFynsntvLE1pNHgH+6GtVkmzHaR+PmxccVS/oQ9QvW4owCUCgfy2DwYl1upyiWo+HSe55cpL2OlzwjFhQT6Nf7Ip8gRlSHCZPka9d0rCWM3zJkOMNhWWTe2tZW7+Eo0d6seRaCqnY9Gyk+vmfyd3UpsCoPH6FfdbE8Dfuhj5eUKA/uGF8Bg7BRWC9lNiXpQfo+eTQKOvxWcC+qtu0U711QeEti3oQ1OAuYLdEITvbxdp18rCFgRGuaDh/mH9DH8o9OMjze3n6V/eUZJSIuiVziLopAQprIHvE7V3MTpcTd+23QivYpGzsNaHy8yOZ+3Bo3dg4EcFWZlMX+A/7Mjrcg35VxRRHnzQeFn2cWSJwALwo0/V/rr46OFjGpVoyngIsP6lzLwuCudw81gRCvQ2BlpX0SdTTp35VjmzUcGK5Jv7eour13W3CaLLi69dFodkIW5W8m/fYLjbKxmExOcEzFeNaL40aa01sHqO4miW+/I8tFdiGq2RWH0EN7QxI+qejcKH+gCP7qLOq6AG3ujQ0eOy7YOxwMQwoIH1AwpDaI9IxLc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(261223233116899003)(366016)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021123027099003)(261009223027099003)(261022075727099003)(261102123227099003)(261021121427099003)(56012099006)(38070700021)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?nPKxANMsQwc1DKHLFNniknq7j24Tbbxd8iGxz0iQOV33TtIEcGKaWJePnh?=
 =?iso-8859-1?Q?7ec6rvSTwUhcIi7dkC2072tUhrCVHTqm7etMyuQf9CUDad4UihEsi4i4Is?=
 =?iso-8859-1?Q?JGQK95Jixayl59Sab9pnVWZQb0BwsWtFArwgjs/Oc1sLm7f6uI1XQPsfJe?=
 =?iso-8859-1?Q?wrzmwydZjkOC+wsoSGBO8NqmgWYv7zSX0BadfI3nHDO0ZGkCvpOkpt1dps?=
 =?iso-8859-1?Q?OrzRKv1MQ80RiqrQBiNWYYFU11EzrX85vYijsFETOPFesGnl3aAp/FApI3?=
 =?iso-8859-1?Q?S+1FuW9On5kmnQc0pj4IRZrdXoNrVyJXxUEoQTrKqffnuj7pPP0xM3ZDQM?=
 =?iso-8859-1?Q?+7681KK8Fhu8Og6vxwY5n3MjIkI5hcpL/iif7O9xOsZh3buK0KwMkG5nuS?=
 =?iso-8859-1?Q?NqifrPxAq1lMO525PDqqw3fqnrYNjHdoT9F6LuDi97bvDV1Cz845uMM3FG?=
 =?iso-8859-1?Q?RcrrKPQi6/FUl/ZBAZAcSkk/cik61FHRr7s1b/lFRzSg88mhvOI6t4iA48?=
 =?iso-8859-1?Q?aEBL+VqmJA46AbbYpHJniBtouZno2Df3mVZ54mEPmt9eqsCnfn1EQa9vor?=
 =?iso-8859-1?Q?8CI5NubxIrGHh7HTcB2tag2vQnr6s5KKLbu3yJXCtpIjvbnYfKVUzSd+H4?=
 =?iso-8859-1?Q?PvnfK2z04mCp84gRGxYSpKJBxFGWkdK4uegc3cE7zs1E8i1U+UvY8WR8pi?=
 =?iso-8859-1?Q?ZWUEFF0g6djGr4Q12BGx0vEr8myKqh2Vi1r1g5k8iwN0+Nyzex8QBUMCAn?=
 =?iso-8859-1?Q?M2poH/CyTdGh77AjVICoscjEODBDCYM+008FfulC0TUYZi8uVW7YLdG9ua?=
 =?iso-8859-1?Q?Em3nqnVEjsw5I0bt44wjb5lV+TFNetGVswt0tPz2MrcIcdOiDo7qyF6EHW?=
 =?iso-8859-1?Q?Z6y7jRAP4iN8y9KgnKpCnFdbvp8I2WJ9MBqGnJyr5+ZqqeD8q6x712QpRC?=
 =?iso-8859-1?Q?jo5JxLjqWF5HnLzx/8Q1uhGZ7vumIWE4hgGYwtgwHqRHWhXGip85WgXShm?=
 =?iso-8859-1?Q?f2TT+4dYVSe0YmAGMQbRCgH5dde4xsyejjjtqbwroxUdADO39LqMO8l1fn?=
 =?iso-8859-1?Q?UP4ofOtGC7c87pU00J2aKtz9DJ6rCbiEr6w/hmKZqMTgmvFo2gI7UMQMoa?=
 =?iso-8859-1?Q?H7mqzPdWMnuqPTXwVOW53taV91m2TsfUjCbCDmAdZbYBQ8DCIGYpAb/qaX?=
 =?iso-8859-1?Q?BGTulTTr8wou3w8FQKZopK4HnNNH4Afuqhq8mZOMCsNz5Jgo5kKeYwpeYS?=
 =?iso-8859-1?Q?NHOOiULx7UHlDNgSq+OPoNJFsTvswIezIvHY5PIi4dl9cymkdWBMFICRWw?=
 =?iso-8859-1?Q?QhV9CeF2GM6SKC4sGYffsByvsmndjwnnXmsV0uByp1F3SYl7ISmlqNMioo?=
 =?iso-8859-1?Q?KsuegWRF11fk4/tv3d7zuFi8b3D1iEHa/7iW2pBCSnjpVBx16IZS4ohDXw?=
 =?iso-8859-1?Q?YiNoocpUMqLHPOVfQ8XTHmnqoOntXhNeQMjchkKE/ZHoebQX2daSIYvCX9?=
 =?iso-8859-1?Q?TDq7ni7BC8it3VCN02jClJiFpGtIQEcDxJQBuHxG3d01/muf2wI5nkAAdo?=
 =?iso-8859-1?Q?pngYB6zCvYaX1yW1VhTG6eNkR82aEVIiW5tRXf+WVwHltzCJwrx9D+9P0Z?=
 =?iso-8859-1?Q?pujA71rwVKvWZerev/0GPLM085Lr6wqIl02gM9kpAksCZPqGJZ9pW9yaK0?=
 =?iso-8859-1?Q?oiiHdOcpLC6mlQzsp6VEHKfG9RPB8vgqhqlRHwQBzIt9yhLTGmck/q8ajQ?=
 =?iso-8859-1?Q?pY16FpX/C1JzqljrfHMS4GgEYmd6KSby4ARFuBbQ5zV1jBYqGBL6eSR2ab?=
 =?iso-8859-1?Q?RRHbvrtylw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81a3c374-c38c-4ce9-e4f0-08df6638bfad
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:02.9825 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JxrzM7Po482b5XZBV8+NJ4zg7t1XyIDCI0L6ZyrGHsMI+It3cVehimO+N/WGg2i4QadFiJx4QP21IYtqVxHG35LJzLMU3DshFz1KuA7rkQo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI4PR06MB8921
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

The document only has the PSP and its GIC. Update it for the SSP and the=0A=
TSP:=0A=
=0A=
1. The route value which sends an interrupt to each processor.=0A=
2. A block diagram of INT0 to INT127, which do not use INTCIO.=0A=
3. A block diagram of INT256 to INT287, which go to INTCIO first, and then=
=0A=
   to INTC. It shows that only the interrupts with the same route are=0A=
   merged.=0A=
=0A=
Remove the text and the pin table of GIC 192 to 201, because the new diagra=
m=0A=
of INT256 to INT287 shows the same pins.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 docs/specs/aspeed-intc.rst | 198 +++++++++++++++++++++++--------------=0A=
 1 file changed, 124 insertions(+), 74 deletions(-)=0A=
=0A=
diff --git a/docs/specs/aspeed-intc.rst b/docs/specs/aspeed-intc.rst=0A=
index 892a74a0c3..cf138b05ad 100644=0A=
--- a/docs/specs/aspeed-intc.rst=0A=
+++ b/docs/specs/aspeed-intc.rst=0A=
@@ -3,7 +3,7 @@ ASPEED Interrupt Controller=0A=
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=0A=
 =0A=
 AST2700=0A=
--------=0A=
+=3D=3D=3D=3D=3D=3D=3D=0A=
 There are a total of 480 interrupt sources in AST2700. Due to the limitati=
on of=0A=
 interrupt numbers of processors, the interrupts are merged every 32 source=
s for=0A=
 interrupt numbers greater than 127.=0A=
@@ -16,79 +16,129 @@ Interrupt Mapping=0A=
 - INTC: Handles interrupt sources 0 - 127 and integrates signals from INTC=
IO.=0A=
 - INTCIO: Handles interrupt sources 128 - 319 independently.=0A=
 =0A=
-QEMU Support=0A=
-------------=0A=
-Currently, only GIC 192 to 201 are supported, and their source interrupts =
are=0A=
-from INTCIO and connected to INTC at input pin 0 and output pins 0 to 9 fo=
r=0A=
-GIC 192-201.=0A=
-=0A=
-Design for GICINT 196=0A=
----------------------=0A=
-The orgate has interrupt sources ranging from 0 to 31, with its output pin=
=0A=
-connected to INTCIO "T0 GICINT_196". The output pin is then connected to I=
NTC=0A=
-"GIC_192_201" at bit 4, and its bit 4 output pin is connected to GIC 196.=
=0A=
-=0A=
-INTC GIC_192_201 Output Pin Mapping=0A=
------------------------------------=0A=
-The design of INTC GIC_192_201 have 10 output pins, mapped as following:=
=0A=
-=0A=
-=3D=3D=3D=3D  =3D=3D=3D=3D=0A=
-Bit   GIC=0A=
-=3D=3D=3D=3D  =3D=3D=3D=3D=0A=
-0     192=0A=
-1     193=0A=
-2     194=0A=
-3     195=0A=
-4     196=0A=
-5     197=0A=
-6     198=0A=
-7     199=0A=
-8     200=0A=
-9     201=0A=
-=3D=3D=3D=3D  =3D=3D=3D=3D=0A=
-=0A=
-Block Diagram of GICINT 196 for AST2700 A1=0A=
-------------------------------------------------------------------------=
=0A=
+Interrupt Routing=0A=
+-----------------=0A=
+Each interrupt goes to only one processor. The firmware selects the proces=
sor=0A=
+with the route value of the interrupt:=0A=
+=0A=
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D  =3D=3D=3D  =
=3D=3D=3D=0A=
+Interrupt         PSP  SSP  TSP=0A=
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D  =3D=3D=3D  =
=3D=3D=3D=0A=
+INT0 to INT127    0    1    2=0A=
+INT128 to INT319  0    2    3=0A=
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D  =3D=3D=3D  =
=3D=3D=3D=0A=
+=0A=
+For example, to send an interrupt to the SSP:=0A=
+=0A=
+- UART4 is INT8, so set its route to 1 in INTC.=0A=
+- UART0 is INT263, so set its route to 2 in INTCIO.=0A=
+=0A=
+The default route is 0, so all the interrupts go to the PSP.=0A=
+=0A=
+Block Diagram of INT0 to INT127=0A=
+-------------------------------=0A=
+INT0 to INT127 do not use INTCIO. They are connected to INTC, which has th=
eir=0A=
+route registers.=0A=
+=0A=
+The interrupts go from left to right. ``-->`` is one interrupt line, and=
=0A=
+``=3D=3D>`` is the interrupts with this route. Each interrupt has its own =
route and=0A=
+its own output pins, so there is no OR.=0A=
+=0A=
+For example, UART4 is INT8 and uses ``int-in[8]``. If its route is 1, it g=
oes to=0A=
+``ssp-int-out[8]`` and NVIC 8 of the SSP.=0A=
+=0A=
+.. code-block::=0A=
+=0A=
+                      INTC (CPU die)=0A=
+                      +---------------------------------------------------=
----------------------------------------+=0A=
+                      |                +----------------------------------=
----+                                   |=0A=
+                      |                | INT0-31 route: 0x200, 0x300, 0x40=
0   |           +--------------------+  |=0A=
+   SDMC   (INT0)   -->| int-in[0]   -->| INT0                             =
    |           | PSP                |  |    PSP GIC=0A=
+                      | int-in[1]   -->| INT1                             =
    |           | psp-int-out[0]     |--|--> GIC 0=0A=
+                      | int-in[2]   -->| INT2                             =
    | route 0   | psp-int-out[1]     |--|--> GIC 1=0A=
+                      | int-in[3]   -->| INT3                             =
    |=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>|     ...            |  |=0A=
+   HACE   (INT4)   -->| int-in[4]   -->| INT4                             =
    |           | psp-int-out[8]     |--|--> GIC 8=0A=
+   XDMA   (INT5)   -->| int-in[5]   -->| INT5                             =
    |           |     ...            |  |=0A=
+                      | int-in[6]   -->| INT6                             =
    |           | psp-int-out[127]   |--|--> GIC 127=0A=
+                      | int-in[7]   -->| INT7                             =
    |           +--------------------+  |=0A=
+   UART4  (INT8)   -->| int-in[8]   -->| INT8                             =
    |                                   |=0A=
+                      | int-in[9]   -->| INT9                             =
    |           +--------------------+  |=0A=
+                      | int-in[10]  -->| INT10                            =
    |           | SSP                |  |    SSP NVIC=0A=
+                      | int-in[11]  -->| INT11                            =
    |           | ssp-int-out[0]     |--|--> NVIC 0=0A=
+   SCU    (INT12)  -->| int-in[12]  -->| INT12                            =
    | route 1   | ssp-int-out[1]     |--|--> NVIC 1=0A=
+   RTC    (INT13)  -->| int-in[13]  -->| INT13                            =
    |=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>|     ...            |  |=0A=
+                      | int-in[14]  -->| INT14                            =
    |           | ssp-int-out[8]     |--|--> NVIC 8=0A=
+   EMMC   (INT15)  -->| int-in[15]  -->| INT15                            =
    |           |     ...            |  |=0A=
+                      |    ...         | ...                              =
    |           | ssp-int-out[127]   |--|--> NVIC 127=0A=
+                      |                | INT96-127 route: 0x20C, 0x30C, 0x=
40C |           +--------------------+  |=0A=
+                      | int-in[118] -->| INT118                           =
    |                                   |=0A=
+                      | int-in[119] -->| INT119                           =
    |           +--------------------+  |=0A=
+                      | int-in[120] -->| INT120                           =
    |           | TSP                |  |    TSP NVIC=0A=
+                      | int-in[121] -->| INT121                           =
    |           | tsp-int-out[0]     |--|--> NVIC 0=0A=
+                      | int-in[122] -->| INT122                           =
    | route 2   | tsp-int-out[1]     |--|--> NVIC 1=0A=
+                      | int-in[123] -->| INT123                           =
    |=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>|     ...            |  |=0A=
+                      | int-in[124] -->| INT124                           =
    |           | tsp-int-out[8]     |--|--> NVIC 8=0A=
+                      | int-in[125] -->| INT125                           =
    |           |     ...            |  |=0A=
+                      | int-in[126] -->| INT126                           =
    |           | tsp-int-out[127]   |--|--> NVIC 127=0A=
+                      | int-in[127] -->| INT127                           =
    |           +--------------------+  |=0A=
+                      |                +----------------------------------=
----+                                   |=0A=
+                      +---------------------------------------------------=
----------------------------------------+=0A=
+=0A=
+Block Diagram of INT256 to INT287=0A=
+---------------------------------=0A=
+INT256 to INT287 are connected to INTCIO first, and then to INTC. They are=
=0A=
+group 4, so they only use ``psp-group-in[4]``, ``ssp-group-in[4]`` and=0A=
+``tsp-group-in[4]`` of INTC.=0A=
+=0A=
+The first interrupt of INTCIO is INT128, so ``in[0]`` is INT128 and ``in[1=
28]``=0A=
+is INT256.=0A=
+=0A=
+Each interrupt has its own route, so the interrupts of one group can go to=
=0A=
+different processors. Only the interrupts with the same route are merged b=
y the=0A=
+OR. Bit 0 is INT256 and bit 31 is INT287.=0A=
+=0A=
+For example, if the route of UART0 is 0, and the route of UART1 and UART2 =
is 2,=0A=
+UART0 goes to GIC 196. UART1 and UART2 are merged and go to NVIC 164 of th=
e SSP.=0A=
 =0A=
 .. code-block::=0A=
 =0A=
-   |----------------------------------------------------------------------=
---------------------------------|=0A=
-   |                                                   AST2700 A1 Design  =
                                 |=0A=
-   |           To GICINT196                                               =
                                 |=0A=
-   |                                                                      =
                                 |=0A=
-   |   ETH1    |-----------|                    |-------------------------=
-|        |--------------|       |=0A=
-   |   ------->|0          |                    |         INTCIO          =
 |        |  orgates[0]  |       |=0A=
-   |   ETH2    |          4|   orgates[0]------>|inpin[0]-------->outpin[0=
]|------->| 0            |       |=0A=
-   |   ------->|1         5|   orgates[1]------>|inpin[1]-------->outpin[1=
]|------->| 1            |       |=0A=
-   |   ETH3    |          6|   orgates[2]------>|inpin[2]-------->outpin[2=
]|------->| 2            |       |=0A=
-   |   ------->|2        19|   orgates[3]------>|inpin[3]-------->outpin[3=
]|------->| 3  OR[0:9]   |-----| |=0A=
-   |   UART0   |         20|-->orgates[4]------>|inpin[4]-------->outpin[4=
]|------->| 4            |     | |=0A=
-   |   ------->|7        21|   orgates[5]------>|inpin[5]-------->outpin[5=
]|------->| 5            |     | |=0A=
-   |   UART1   |         22|   orgates[6]------>|inpin[6]-------->outpin[6=
]|------->| 6            |     | |=0A=
-   |   ------->|8        23|   orgates[7]------>|inpin[7]-------->outpin[7=
]|------->| 7            |     | |=0A=
-   |   UART2   |         24|   orgates[8]------>|inpin[8]-------->outpin[8=
]|------->| 8            |     | |=0A=
-   |   ------->|9        25|   orgates[9]------>|inpin[9]-------->outpin[9=
]|------->| 9            |     | |=0A=
-   |   UART3   |         26|                    |-------------------------=
-|        |--------------|     | |=0A=
-   |   ------->|10       27|                                              =
                               | |=0A=
-   |   UART5   |         28|                                              =
                               | |=0A=
-   |   ------->|11       29|                                              =
                               | |=0A=
-   |   UART6   |           |                                              =
                               | |=0A=
-   |   ------->|12       30|     |----------------------------------------=
-------------------------------| |=0A=
-   |   UART7   |         31|     |                                        =
                                 |=0A=
-   |   ------->|13         |     |                                        =
                                 |=0A=
-   |   UART8   |  OR[0:31] |     |                |-----------------------=
------|          |----------|    |=0A=
-   |   ------->|14         |     |                |            INTC       =
      |          |     GIC  |    |=0A=
-   |   UART9   |           |     |                |inpin[0:0]--------->out=
pin[0]|--------->|192       |    |=0A=
-   |   ------->|15         |     |                |inpin[0:1]--------->out=
pin[1]|--------->|193       |    |=0A=
-   |   UART10  |           |     |                |inpin[0:2]--------->out=
pin[2]|--------->|194       |    |=0A=
-   |   ------->|16         |     |                |inpin[0:3]--------->out=
pin[3]|--------->|195       |    |=0A=
-   |   UART11  |           |     |--------------> |inpin[0:4]--------->out=
pin[4]|--------->|196       |    |=0A=
-   |   ------->|17         |                      |inpin[0:5]--------->out=
pin[5]|--------->|197       |    |=0A=
-   |   UART12  |           |                      |inpin[0:6]--------->out=
pin[6]|--------->|198       |    |=0A=
-   |   ------->|18         |                      |inpin[0:7]--------->out=
pin[7]|--------->|199       |    |=0A=
-   |           |-----------|                      |inpin[0:8]--------->out=
pin[8]|--------->|200       |    |=0A=
-   |                                              |inpin[0:9]--------->out=
pin[9]|--------->|201       |    |=0A=
-   |                                              |-----------------------=
------|          |----------|    |=0A=
-   |                                                                      =
                                 |=0A=
-   |                                                                      =
                                 |=0A=
-   |----------------------------------------------------------------------=
---------------------------------|=0A=
+                      INTCIO (I/O die)                                    =
                                                              INTC (CPU die=
)=0A=
+                      +---------------------------------------------------=
--------------------------------------------------------+     +------------=
--------------------------+=0A=
+                      |            +--------------------------------------=
-+                                                      |     |            =
                          |=0A=
+                      |            | INT256-287 route: 0x090, 0x0B0, 0x0D0=
 |           +---------------------------------------+  |     | PSP: enable=
 0x1B00, status 0x1B04    |    PSP GIC=0A=
+   ETH1   (INT256) -->| in[128] -->| INT256                               =
 |           | PSP: enable 0x140, status 0x144       |  |     | psp-group-i=
n[0] --> psp-group-out[0] |--> GIC 192=0A=
+   ETH2   (INT257) -->| in[129] -->| INT257                               =
 |           |                                       |  |     | psp-group-i=
n[1] --> psp-group-out[1] |--> GIC 193=0A=
+   ETH3   (INT258) -->| in[130] -->| INT258                               =
 |           | bit 0  --+                            |  |     | psp-group-i=
n[2] --> psp-group-out[2] |--> GIC 194=0A=
+                      | in[131] -->| INT259                               =
 | route 0   | bit 1  --+                            |  |     | psp-group-i=
n[3] --> psp-group-out[3] |--> GIC 195=0A=
+                      | in[132] -->| INT260                               =
 |=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>|  ...     +--> OR --> psp-group-out[4] |-=
-|---->| psp-group-in[4] --> psp-group-out[4] |--> GIC 196=0A=
+                      | in[133] -->| INT261                               =
 |           | bit 30 --+                            |  |     | psp-group-i=
n[5] --> psp-group-out[5] |--> GIC 197=0A=
+                      | in[134] -->| INT262                               =
 |           | bit 31 --+                            |  |     | psp-group-i=
n[6] --> psp-group-out[6] |--> GIC 198=0A=
+   UART0  (INT263) -->| in[135] -->| INT263                               =
 |           +---------------------------------------+  |     | psp-group-i=
n[7] --> psp-group-out[7] |--> GIC 199=0A=
+   UART1  (INT264) -->| in[136] -->| INT264                               =
 |                                                      |     | psp-group-i=
n[8] --> psp-group-out[8] |--> GIC 200=0A=
+   UART2  (INT265) -->| in[137] -->| INT265                               =
 |                                                      |     | psp-group-i=
n[9] --> psp-group-out[9] |--> GIC 201=0A=
+   UART3  (INT266) -->| in[138] -->| INT266                               =
 |                                                      |     |            =
                          |=0A=
+   UART5  (INT267) -->| in[139] -->| INT267                               =
 |           +---------------------------------------+  |     | SSP: enable=
 0x2B00, status 0x2B04    |    SSP NVIC=0A=
+   UART6  (INT268) -->| in[140] -->| INT268                               =
 |           | SSP: enable 0x1C0, status 0x1C4       |  |     | ssp-group-i=
n[0] --> ssp-group-out[0] |--> NVIC 160=0A=
+   UART7  (INT269) -->| in[141] -->| INT269                               =
 |           |                                       |  |     | ssp-group-i=
n[1] --> ssp-group-out[1] |--> NVIC 161=0A=
+   UART8  (INT270) -->| in[142] -->| INT270                               =
 |           | bit 0  --+                            |  |     | ssp-group-i=
n[2] --> ssp-group-out[2] |--> NVIC 162=0A=
+   UART9  (INT271) -->| in[143] -->| INT271                               =
 | route 2   | bit 1  --+                            |  |     | ssp-group-i=
n[3] --> ssp-group-out[3] |--> NVIC 163=0A=
+   UART10 (INT272) -->| in[144] -->| INT272                               =
 |=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>|  ...     +--> OR --> ssp-group-out[4] |-=
-|---->| ssp-group-in[4] --> ssp-group-out[4] |--> NVIC 164=0A=
+   UART11 (INT273) -->| in[145] -->| INT273                               =
 |           | bit 30 --+                            |  |     | ssp-group-i=
n[5] --> ssp-group-out[5] |--> NVIC 165=0A=
+   UART12 (INT274) -->| in[146] -->| INT274                               =
 |           | bit 31 --+                            |  |     | ssp-group-i=
n[6] --> ssp-group-out[6] |--> NVIC 166=0A=
+                      | in[147] -->| INT275                               =
 |           +---------------------------------------+  |     | ssp-group-i=
n[7] --> ssp-group-out[7] |--> NVIC 167=0A=
+                      | in[148] -->| INT276                               =
 |                                                      |     | ssp-group-i=
n[8] --> ssp-group-out[8] |--> NVIC 168=0A=
+                      | in[149] -->| INT277                               =
 |                                                      |     | ssp-group-i=
n[9] --> ssp-group-out[9] |--> NVIC 169=0A=
+                      | in[150] -->| INT278                               =
 |                                                      |     |            =
                          |=0A=
+                      | in[151] -->| INT279                               =
 |           +---------------------------------------+  |     | TSP: enable=
 0x3B00, status 0x3B04    |    TSP NVIC=0A=
+                      | in[152] -->| INT280                               =
 |           | TSP: enable 0x240, status 0x244       |  |     | tsp-group-i=
n[0] --> tsp-group-out[0] |--> NVIC 160=0A=
+                      | in[153] -->| INT281                               =
 |           |                                       |  |     | tsp-group-i=
n[1] --> tsp-group-out[1] |--> NVIC 161=0A=
+                      | in[154] -->| INT282                               =
 |           | bit 0  --+                            |  |     | tsp-group-i=
n[2] --> tsp-group-out[2] |--> NVIC 162=0A=
+                      | in[155] -->| INT283                               =
 | route 3   | bit 1  --+                            |  |     | tsp-group-i=
n[3] --> tsp-group-out[3] |--> NVIC 163=0A=
+   EHCI3  (INT284) -->| in[156] -->| INT284                               =
 |=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>|  ...     +--> OR --> tsp-group-out[4] |-=
-|---->| tsp-group-in[4] --> tsp-group-out[4] |--> NVIC 164=0A=
+   EHCI4  (INT285) -->| in[157] -->| INT285                               =
 |           | bit 30 --+                            |  |     | tsp-group-i=
n[5] --> tsp-group-out[5] |--> NVIC 165=0A=
+                      | in[158] -->| INT286                               =
 |           | bit 31 --+                            |  |     | tsp-group-i=
n[6] --> tsp-group-out[6] |--> NVIC 166=0A=
+   PCIE2  (INT287) -->| in[159] -->| INT287                               =
 |           +---------------------------------------+  |     | tsp-group-i=
n[7] --> tsp-group-out[7] |--> NVIC 167=0A=
+                      |            +--------------------------------------=
-+                                                      |     | tsp-group-i=
n[8] --> tsp-group-out[8] |--> NVIC 168=0A=
+                      |                                                   =
                                                        |     | tsp-group-i=
n[9] --> tsp-group-out[9] |--> NVIC 169=0A=
+                      |                                                   =
                                                        |     |            =
                          |=0A=
+                      +---------------------------------------------------=
--------------------------------------------------------+     +------------=
--------------------------+=0A=
-- =0A=
2.43.0=0A=

