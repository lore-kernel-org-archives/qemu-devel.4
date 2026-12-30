Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D76606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=oGhCPhSs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximZU-0004xA-CU; Wed, 30 Dec 2026 00:50:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZQ-0004up-J7; Wed, 30 Dec 2026 00:49:56 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZK-0003dS-Dr; Wed, 30 Dec 2026 00:49:55 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Is8C0Dp6o1MQbexPhv0YPGONV9qeW3ICvW8h6zVzlPoTphqL0EOfWOUO/BETGrpXbmqA2nOVDf2TuXdPBGc7hPrVmqeRupeBc67kOEaAtCEz1FYuA2WktySJ0Eru872+JmckyU3piLsFXAUFJ3dT6liSJ/S7/Y+RPV2vxC/0h+xu7Quo2llCgQiNM5mUrHLmtGwOpDziflwVQ/1UREvcu+nFFN0xh9jpiPNcx6qeQeMZpLDQ8PwB1mPVicuYY40v2fnJXbkWfijLf5Ta7sVuwxU/bUvqFlh5QgK03f6DpaJ6JFoe4SPszYklfWZlUMUJx4EEWW35vGvxAxwj0JWV/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PVNRgsG7OGTEMVerF7eNACVCQ6dfPnp2WEYguGumH5w=;
 b=hRa3v6O3ydRv30OfwDHnKfomJW+HCJtZBD9pBnZ9Nu4e18leHgWddkgSHHpUyKYBJwL+OJD6uDDm6eUAqTpFCrbtNJmTxVf7KuOqK6vNeuqpMeJArNR9zl9uCNg4wY4ePJGWV9ZTqgNan57qbhQZlcx0EC29DL7WeYgc8uzTs48z5IY6It9AyTQakOxt079JnFJdQbhbbQSjHxVikRKv+nPMg/ITmJlz9PHuRM4Q/n4YSZZWoJKRi0r8Ue7rraohwdCuv0s6kAshDWU2Ns+1Q+pbnbHv0/ydZ9uarqXpSlXPEUlLdzSxDtCWsEIUy10jYfRbkCzOX4PIFJhks/7n3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PVNRgsG7OGTEMVerF7eNACVCQ6dfPnp2WEYguGumH5w=;
 b=oGhCPhSsxEgE+1q1q/cpxOlExraVcQIyOuf6cMt3VQAnM/VRYTcZyJUP0nfvme4UG1Ghdy8JPJL2eIcm78X1GQxMUHL09WgukDTweEkezCI1eGfo/o01Oz8DeL8sshpVL5Y30rxPrPtD1yOhuQ7Y4Rci9wvKEOeGPCBx3iovr4WarJ/Nuh8OcWicFLS6jb8I5BRxECIbHZn89bX9kkX+1NWX7G29tjUElacMi8RHY/uWt4Wx74cZcZCjYq5i6/+nioRdvuBSHTAI5mzskKesv/5ozuI1Ad0yasv6DLJqExPV5iWZjN6J4tXuNuLZcY5X9YI3tfTVlq2Ge1TqMVqO0A==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SEYPR06MB120772.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:43 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:43 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 03/27] hw/intc/aspeed_intc: Give names to the output pins
Thread-Topic: [PATCH v1 03/27] hw/intc/aspeed_intc: Give names to the output
 pins
Thread-Index: AQHdmCGRtI8wltBSkUO2L3SsYesRqg==
Date: Wed, 30 Dec 2026 05:49:43 +0000
Message-ID: <20261230054939.2760302-4-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SEYPR06MB120772:EE_
x-ms-publictraffictype: Email
client-request-id: 8d4fb559-5372-45dc-91b2-1e2dd1095749
request-id: 24655b43-4446-43ca-8532-08df6638b432
x-ms-office365-filtering-correlation-id: 24655b43-4446-43ca-8532-08df6638b432
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|56012099006|3023799007|38070700021|18002099003|22082099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261022105027099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: 4PdgSkx2utBbEsBV7+mb5Y/jU01jMAvYtbTo2wiiCieFL19/VvDVUsMuK7bCsct2TaKjepAzOwrF7wBueWD04ddUWyDPYS4QjDmIWGBHPxF2q+o7N/ZSSB1tsuqNvuJGAPF8zNNrRUsv9pxK380lXT3gkfscLnyieDgqmInBxGos/A9s86x4p2/szLSIm3Q5t5kGrpILb0wSZP/lYyoqlRK1j0yD+n7vbYhb+b3H/ZALvR9NCo1Uzz9o2ahLrIZ9QdQhpWPOtUXwa+1GvTHyu8PRXKLDBkBFXyICi8hSIw93419Y+Lxzo/XLrGQtllHe27GTh2fwuWGWhKVxai0pLdo+3Vc0pj8CEVFwrQvqmITgk60OSVUpFX0gulvCy5DsSHNMCp6qCj9d/2XLDXxWJ1Ewr1m6eJ7MZOlCDMyNHgnOa0+i7QJW+nMYY7o4DvTj6nCuIN0erLzpQOY4GHkGxd5FY6FNG4WxO++OMVQJ386R3T2uisrmoaadXXbUE+b4/sfE01SuRlpL08k0ujuX8DjQnjOGTOeZEvEiXjEP/3iCJz5UMRM8bvAJqrRYf7sgKdGwVxz+WuLUU5LtDEvQlsmGdpV6gzXxX3JXH6o7clAUpUwKGwUvkb8a5+cnUbtmSbs5vJQ5fOyJCc0YGE3wult9Rj8eMumc1Soa6jhtoKeoEUOBiElRlms45QcavPjWqzEgcnx1kfTchRJyXpzpm7hXuVj2P3Jgm1RcTqDM2dw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(56012099006)(3023799007)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?OtlwkgpLCVZp+Cl+UHJia67tIa4oXaoMrrsH99e1rI9YTe0EkYuqPD8pPN?=
 =?iso-8859-1?Q?HRrw/elBzB5WG8YHITcOQGTWoUAX43vyu+XuvvioYRMZnsI4w6Q1XVe45h?=
 =?iso-8859-1?Q?eMut+IwHQJ7mNGl50vH/AIOySXMKE1Nb8ykJeQw4rB+TB+rj68MUKsbrLc?=
 =?iso-8859-1?Q?xnJF3/5uIDKA2XaAJStZ1UmDXF16gv5pTYf0WGF+OsOQf8FYgT0k2VbeF/?=
 =?iso-8859-1?Q?KgzPhl3gBZ2XNL2PIJcAcsfE9IVEks3bH/fiV0MES6Se9AIpYU+j2WPJCK?=
 =?iso-8859-1?Q?hAT1aKpiUH0UlWQ9hs/uh02IlfGSLQmY2bLSj4sAZvI3ToQP+ZgR421K0/?=
 =?iso-8859-1?Q?owrxLoLuAoMso/GcnOe0g5oc3I24nMj7JFTSeaWWKorviby2xwL+RIwm8g?=
 =?iso-8859-1?Q?rPL8+KOvGvTY9SeKNQSVsW1RLwojbKp5RPeOFmst4QzBifkH+cqplDj0GV?=
 =?iso-8859-1?Q?Bh+lqID5EkjsXJoP8DY77+kqudwEzchMpPWKKcauLGLyQiXBlwEWQiD8fy?=
 =?iso-8859-1?Q?V5o7AwzQKhejLxbTntJvSMvxIQAFxgbk1pwDpP2k88TCbWa7bPL6Kdb0rS?=
 =?iso-8859-1?Q?cM5jo5IlqeSFB/GhqAw0WZIEs0+mQ8uua6bYyv7zat6xSg28Jarv5kElbf?=
 =?iso-8859-1?Q?/hnTJ3jH0pO+8BP4JTqB2rHBzKbRouX+sksHIXAi8ftL2D3+6XIqM5t74o?=
 =?iso-8859-1?Q?+N96ePmvh7+juKsQZgClrs0vIovYUw5UfdAHBQbIf94r75IS6inV5Ry1um?=
 =?iso-8859-1?Q?DYZoaxMeJkwCmwMINixF7hkTkbnCQdlQy8u+vKTVweJoFd6bnQuE8vNx7Q?=
 =?iso-8859-1?Q?gwnaLS3EPONT72eWjRixVoS33zTZP+ofGI9x1eUDB1Ge4dOIcDp9Vm6PZV?=
 =?iso-8859-1?Q?gXUTUuZc2XfBIjYLH2RvUYuDq7VdBrvt338Ef9m2KFGOtFSZVbsadBf6u2?=
 =?iso-8859-1?Q?gLnDWMY/0AKBIIgthhfM+3wKu8aYhJ5ZJb30yyg0/MJQgZqE6cR6cE6To+?=
 =?iso-8859-1?Q?7Z+AGozI0/Z52eHcuzcdoh7DlvxRu6BsyBucwJT27rghO0ymwC3CtBIW/i?=
 =?iso-8859-1?Q?Wvjv63SkD7yxyFfzCreJAWsadQ9NN3z1ZtM2T10cqgomTulCdHcXC6lU7V?=
 =?iso-8859-1?Q?fZXgM1PquXTI9mMmzf2uK3+VPZa2b43ltg0FU3rxmz7aIEWcq+8TuwibWO?=
 =?iso-8859-1?Q?wgPSwBIy1AOeURpzM95monaZXQ67kt0bXRBa468mQIZ0jIh35gnnv5Xpro?=
 =?iso-8859-1?Q?A5k7LktACZZzYVpHXi67hD9RJMcfMd3TNdXdVIqaM0XL/46MyZZcp/lNwg?=
 =?iso-8859-1?Q?tUdvMUkavO88qenil8qd0pmvmGUK1JI//81yrHK+XP4q9Z6WY0+/R+rmW7?=
 =?iso-8859-1?Q?7MZRJpt9CERxq0GBTKiOWRIircwUeK0mG03YDNCohEN4ySvLiYSFyAINJQ?=
 =?iso-8859-1?Q?7qeJ/CiaDwQsFlsBf/SLlX2kqcdbTOvvlQIAqTsGZUfw4tknkTz9WFOMrD?=
 =?iso-8859-1?Q?GrTQx+o5OctLTcZyvBQN3kXPQDhSt6h/kgGORMDwbUqSQq7V4OZIiSq87U?=
 =?iso-8859-1?Q?y6cSF3i17CF/tm3B8+7zxKQQL9X0QrKEfF4BsTL1ePCNMtoS/Xgf+w7PuD?=
 =?iso-8859-1?Q?K+tD6JKqtIDMP8hIAI9RahqIeVHGYkzlAEG/SpyBUKRNV4xlVjHKr3N+3a?=
 =?iso-8859-1?Q?h7qehFugGUZRSxrZvqdJW7b8mrwnv+uHnvj12+27Qf8Fl14gAqFp6D1aDr?=
 =?iso-8859-1?Q?JnHNDN66zIJdYxF4zbs0zpDniUyZLR6P++dHeWr3M/76yznxVGh+/n9omc?=
 =?iso-8859-1?Q?gOCivPyF5Q=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24655b43-4446-43ca-8532-08df6638b432
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:43.6678 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VWH/K1N5aiCO6TYg+8dUVG9/goGE3ihq3/eqyPZ95L2O86WmKhbz63Ta9wHVQxDC7aDRD1rqnw2ib95GfcqvOWXFTlOty16QndGa3sTiKXk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB120772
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SoC code connects the output pins of the INTC by index. When one INTC=
=0A=
has the output pins of the PSP, SSP and TSP, the index is a problem:=0A=
=0A=
- The SSP code must know the index of its first output pin.=0A=
- If we add new output pins, the index of the other output pins can change.=
=0A=
  Then we must also change the existing code that uses the index. This is=
=0A=
  hard to maintain.=0A=
=0A=
Use names to fix this problem:=0A=
=0A=
  PSP: "psp-group-out"=0A=
  SSP: "ssp-group-out"=0A=
  TSP: "tsp-group-out"=0A=
=0A=
A group is 32 interrupts merged into one line. The datasheet calls it INTM.=
=0A=
=0A=
The SoC code uses "route" to select the name.=0A=
=0A=
Add "num_routes" to the class, because another SoC can have a different=0A=
number of processors.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |  2 ++=0A=
 hw/arm/aspeed_ast27x0-ssp.c   | 16 +++++++++++-----=0A=
 hw/arm/aspeed_ast27x0-tsp.c   | 16 +++++++++++-----=0A=
 hw/arm/aspeed_ast27x0.c       | 19 ++++++++++++-------=0A=
 hw/intc/aspeed_intc.c         | 16 ++++++++++++++--=0A=
 5 files changed, 50 insertions(+), 19 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index ad17d1e3dc..189b23ead9 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -63,10 +63,12 @@ struct AspeedINTCClass {=0A=
     uint32_t num_lines;=0A=
     uint32_t num_inpins;=0A=
     uint32_t num_outpins;=0A=
+    uint32_t num_routes;=0A=
     uint64_t nr_regs;=0A=
     const MemoryRegionOps *reg_ops;=0A=
     const AspeedINTCIRQ *irq_table;=0A=
     int irq_table_count;=0A=
+    const char * const *outpin_group_names;=0A=
 };=0A=
 =0A=
 #endif /* ASPEED_INTC_H */=0A=
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c=0A=
index db296ad9dc..30626ea6a6 100644=0A=
--- a/hw/arm/aspeed_ast27x0-ssp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-ssp.c=0A=
@@ -153,9 +153,12 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0SSP_COPROCESSOR(dev_soc);=
=0A=
     AspeedCoprocessorState *s =3D ASPEED_COPROCESSOR(dev_soc);=0A=
     AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
+    AspeedINTCClass *intc =3D ASPEED_INTC_GET_CLASS(&a->intc[0]);=0A=
+    AspeedINTCClass *intcio =3D ASPEED_INTC_GET_CLASS(&a->intc[1]);=0A=
     DeviceState *armv7m;=0A=
     MemoryRegion *mr;=0A=
     g_autofree char *sdram_name =3D NULL;=0A=
+    qemu_irq irq;=0A=
     int i;=0A=
 =0A=
     if (!clock_has_source(s->sysclk)) {=0A=
@@ -274,9 +277,10 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     }=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpins; i++=
) {=0A=
         assert(i < ARRAY_SIZE(ast2700_ssp_intcmap));=0A=
-        sysbus_connect_irq(SYS_BUS_DEVICE(&a->intc[0]), i,=0A=
-                           qdev_get_gpio_in(DEVICE(&a->armv7m),=0A=
-                                            ast2700_ssp_intcmap[i].irq));=
=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&a->armv7m), ast2700_ssp_intcmap[i=
].irq);=0A=
+        qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
+                        intc->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
+                        i, irq);=0A=
     }=0A=
     /* irq source orgates -> INTCIO */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpins; i++)=
 {=0A=
@@ -285,8 +289,10 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     }=0A=
     /* INTCIO -> INTC */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpins; i++=
) {=0A=
-        sysbus_connect_irq(SYS_BUS_DEVICE(&a->intc[1]), i,=0A=
-                        qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i=
));=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
+        qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
+                        intcio->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
+                        i, irq);=0A=
     }=0A=
 =0A=
     /* UART */=0A=
diff --git a/hw/arm/aspeed_ast27x0-tsp.c b/hw/arm/aspeed_ast27x0-tsp.c=0A=
index a67823fc47..ca0c4ef0a7 100644=0A=
--- a/hw/arm/aspeed_ast27x0-tsp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-tsp.c=0A=
@@ -153,9 +153,12 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0TSP_COPROCESSOR(dev_soc);=
=0A=
     AspeedCoprocessorState *s =3D ASPEED_COPROCESSOR(dev_soc);=0A=
     AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
+    AspeedINTCClass *intc =3D ASPEED_INTC_GET_CLASS(&a->intc[0]);=0A=
+    AspeedINTCClass *intcio =3D ASPEED_INTC_GET_CLASS(&a->intc[1]);=0A=
     DeviceState *armv7m;=0A=
     MemoryRegion *mr;=0A=
     g_autofree char *sdram_name =3D NULL;=0A=
+    qemu_irq irq;=0A=
     int i;=0A=
 =0A=
     if (!clock_has_source(s->sysclk)) {=0A=
@@ -267,9 +270,10 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     }=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[0])->num_outpins; i++=
) {=0A=
         assert(i < ARRAY_SIZE(ast2700_tsp_intcmap));=0A=
-        sysbus_connect_irq(SYS_BUS_DEVICE(&a->intc[0]), i,=0A=
-                           qdev_get_gpio_in(DEVICE(&a->armv7m),=0A=
-                                            ast2700_tsp_intcmap[i].irq));=
=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&a->armv7m), ast2700_tsp_intcmap[i=
].irq);=0A=
+        qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
+                        intc->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
+                        i, irq);=0A=
     }=0A=
     /* irq source orgates -> INTC */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_inpins; i++)=
 {=0A=
@@ -278,8 +282,10 @@ static void aspeed_soc_ast27x0tsp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
     }=0A=
     /* INTCIO -> INTC */=0A=
     for (i =3D 0; i < ASPEED_INTC_GET_CLASS(&a->intc[1])->num_outpins; i++=
) {=0A=
-        sysbus_connect_irq(SYS_BUS_DEVICE(&a->intc[1]), i,=0A=
-                        qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i=
));=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
+        qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
+                        intcio->outpin_group_names[ASPEED_INTC_ROUTE_TSP],=
=0A=
+                        i, irq);=0A=
     }=0A=
 =0A=
     /* UART */=0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index 2ef29e31e9..843e0af904 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -695,6 +695,7 @@ static void aspeed_soc_ast2700_realize(DeviceState *dev=
, Error **errp)=0A=
     AspeedINTCClass *ic =3D ASPEED_INTC_GET_CLASS(&a->intc[0]);=0A=
     AspeedINTCClass *icio =3D ASPEED_INTC_GET_CLASS(&a->intc[1]);=0A=
     g_autofree char *name =3D NULL;=0A=
+    const char *outpin_name;=0A=
     qemu_irq irq;=0A=
     int uart;=0A=
 =0A=
@@ -768,9 +769,10 @@ static void aspeed_soc_ast2700_realize(DeviceState *de=
v, Error **errp)=0A=
 =0A=
     /* INTC -> GIC192 - GIC201 */=0A=
     for (i =3D 0; i < ic->num_outpins; i++) {=0A=
-        sysbus_connect_irq(SYS_BUS_DEVICE(&a->intc[0]), i,=0A=
-                           qdev_get_gpio_in(DEVICE(&a->gic),=0A=
-                                            ast2700_gic_intcmap[i].irq));=
=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&a->gic), ast2700_gic_intcmap[i].i=
rq);=0A=
+        qdev_connect_gpio_out_named(DEVICE(&a->intc[0]),=0A=
+                        ic->outpin_group_names[ASPEED_INTC_ROUTE_PSP],=0A=
+                        i, irq);=0A=
     }=0A=
 =0A=
     /* irq source -> orgates -> INTCIO */=0A=
@@ -781,8 +783,10 @@ static void aspeed_soc_ast2700_realize(DeviceState *de=
v, Error **errp)=0A=
 =0A=
     /* INTCIO -> INTC */=0A=
     for (i =3D 0; i < icio->num_outpins; i++) {=0A=
-        sysbus_connect_irq(SYS_BUS_DEVICE(&a->intc[1]), i,=0A=
-                           qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0])=
, i));=0A=
+        irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), i);=0A=
+        qdev_connect_gpio_out_named(DEVICE(&a->intc[1]),=0A=
+                        icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP],=
=0A=
+                        i, irq);=0A=
     }=0A=
 =0A=
     /* SRAM */=0A=
@@ -1096,10 +1100,11 @@ static void aspeed_soc_ast2700_realize(DeviceState =
*dev, Error **errp)=0A=
         }=0A=
 =0A=
         /* INTC_IOEXP output[i] -> INTC0.orgate[0].input[i] */=0A=
+        outpin_name =3D icio->outpin_group_names[ASPEED_INTC_ROUTE_PSP];=
=0A=
         for (int j =3D 0; j < icio->num_outpins; j++) {=0A=
             irq =3D qdev_get_gpio_in(DEVICE(&a->intc[0].orgates[0]), j);=
=0A=
-            sysbus_connect_irq(SYS_BUS_DEVICE(&a->intcioexp[i]), j,=0A=
-                               irq);=0A=
+            qdev_connect_gpio_out_named(DEVICE(&a->intcioexp[i]), outpin_n=
ame,=0A=
+                                        j, irq);=0A=
         }=0A=
 =0A=
         /* ADC */=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index 014e4c0021..ec65e42b36 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -81,6 +81,14 @@ REG32(TSPINT164_STATUS,     0x244)=0A=
 REG32(TSPINT165_EN,         0x250)=0A=
 REG32(TSPINT165_STATUS,     0x254)=0A=
 =0A=
+static const char * const aspeed_intc_outpin_group_names[] =3D {=0A=
+    [ASPEED_INTC_ROUTE_PSP] =3D "psp-group-out",=0A=
+    [ASPEED_INTC_ROUTE_SSP] =3D "ssp-group-out",=0A=
+    [ASPEED_INTC_ROUTE_TSP] =3D "tsp-group-out",=0A=
+};=0A=
+QEMU_BUILD_BUG_ON(ARRAY_SIZE(aspeed_intc_outpin_group_names) !=3D=0A=
+                  ASPEED_INTC_ROUTE_NUM);=0A=
+=0A=
 static const AspeedINTCIRQ *aspeed_intc_get_irq(AspeedINTCClass *aic,=0A=
                                                 uint32_t reg)=0A=
 {=0A=
@@ -748,8 +756,10 @@ static void aspeed_intc_realize(DeviceState *dev, Erro=
r **errp)=0A=
         }=0A=
     }=0A=
 =0A=
-    for (i =3D 0; i < aic->num_outpins; i++) {=0A=
-        sysbus_init_irq(sbd, &s->output_pins[aic->irq_table[0].route][i]);=
=0A=
+    for (i =3D 0; i < aic->num_routes; i++) {=0A=
+        qdev_init_gpio_out_named(dev, s->output_pins[i],=0A=
+                                 aic->outpin_group_names[i],=0A=
+                                 aic->num_outpins);=0A=
     }=0A=
 }=0A=
 =0A=
@@ -774,6 +784,8 @@ static void aspeed_intc_class_init(ObjectClass *klass, =
const void *data)=0A=
     dc->vmsd =3D NULL;=0A=
 =0A=
     aic->reg_ops =3D &aspeed_intc_ops;=0A=
+    aic->outpin_group_names =3D aspeed_intc_outpin_group_names;=0A=
+    aic->num_routes =3D ARRAY_SIZE(aspeed_intc_outpin_group_names);=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700_intc_irqs[ASPEED_INTC_MAX_INPINS] =3D {=
=0A=
-- =0A=
2.43.0=0A=

