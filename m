Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF27606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=AnJiBxYg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcJ-00088G-1L; Wed, 30 Dec 2026 00:52:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZU-0004xG-6l; Wed, 30 Dec 2026 00:50:00 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZQ-0004yR-Tk; Wed, 30 Dec 2026 00:49:59 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=skfIoFJ2zpcH5jfvx3hREQy1HQ2MSjyjMJH1sF86lEK+F/bclw4dWs7PVd9qGZ37CnwEGc2r9ZZgH44aYXjmAWdwAaQxG7/XDfQCaD/AvsKKgkZ6g6pXzeNP361C7cd8h4SeEe8NB62Rk8LcZ6eSFNpmrIDDAMXvid9rI77z/qsez6m7C6rt6WgrLIx+fd3wHfHFf/y2GYJEZSDpYy9yvR7VauyXeJ72joiduCjtr33Q4fy96+06z+RFWNT5uqJMVnZ3L1UqQuT1bRYp7Oiml6l6TBTnDUbVyukcNZnskh7emy83PF3d4lFKRjJZ6ayyAgOcehs0PgUb7mfbHTnm2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bQCaaWvQI/NAiFVlhfC41H58Nq7bp/Gsq68JYgixzDs=;
 b=uUVPfv6IkT5xjwQckVb0zOI5QZF9Jtdc+ERDegz1iY3mrcEMkk63jJ+lRtV1VKktxKVAXOmBryUN+5/nqNcHE3O6hKmNM+qr7cbCMAKQEHxf2jq2xJkmsOw5Jd5e7fTnhwFgp9BWhxyB9964UBz/yYWusEM/lTNw1i4wpyyyuQ5/RVtPK8B5nTwwa4ikSNPiM0NjjZKzNWIbEBPTDosuhqT8Bckw5yW3Dx6Ze7etcj1mx0Q6RecA7ZHfNGaPz861k8BnY6EKr5KWayEywCuSJbTgWBiSt6vwkyVzynTJculFSKS/2Wux+Qk5Hji4r+v7JeVJpoCwGEwtbNUKhSrrqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bQCaaWvQI/NAiFVlhfC41H58Nq7bp/Gsq68JYgixzDs=;
 b=AnJiBxYgFepOW65F3iPiEf6Xj+4fIIAwjVQr81gV8YzOM1EzXlai/HO64dowkh6hx4mPu7LkGQRz/iGNNG30Tnw1xl2R3THBOmNQdC6yZAkBnVIVCsxZi5lE6BxJLOAzUmLD/T0apu3Tx2XN4P5vodO4fiVuRX1O7Xef3F41B5mEdJzufVwm6It7BhDeQCEkJvF3C13C1mq+tA6ncoJdDYVDXIAn8ydrofgm7dnnp3xZirrRbiGrBDhR6fp33FOJ0Po5BCvMtcs3o5ZG34iYqmW0dmzCHqs4P/ZnpcEm9eJRi7QDXun/PSyHIxREcIRiMP/SBRaAl44WZ7k56q4XDw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TY0PR06MB5380.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:51 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:51 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 09/27] hw/intc/aspeed_intc: Add routing to the AST2700
 INTCIO
Thread-Topic: [PATCH v1 09/27] hw/intc/aspeed_intc: Add routing to the AST2700
 INTCIO
Thread-Index: AQHdmCGWItLhnE/1xkmsxMNgw7+sfg==
Date: Wed, 30 Dec 2026 05:49:51 +0000
Message-ID: <20261230054939.2760302-10-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TY0PR06MB5380:EE_
x-ms-publictraffictype: Email
client-request-id: 6d84b2ce-661a-4ea1-8c95-5dc1e04ecae6
request-id: f572c2bb-2eb2-4f93-0bcc-08df6638b8c1
x-ms-office365-filtering-correlation-id: f572c2bb-2eb2-4f93-0bcc-08df6638b8c1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|56012099006|38070700021|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: tQUW2MANvCuZHXzItRI/Iyhd8cIWpGt66sd5S4wA1zBc1YWlQEuYDh1JwRXQtbm6ln7g2nacAU33IfXezkFfxe/pKdirztLlyoAZSVxP8uVQ+04EXqey0IOkmY/Hdlww9i6DkwdtGXk4UGub+7l1J5m5rdZ9VDbj52KYPVFPa11j9UYUbVL6hwe0Gh91w3VfQaAfQmn9ACItq0Fl2Eb7QDNLh6MtzU/bcKA/8cd5IJYJabhSOb8m2jDiuBcimQWvZq2sJkKtvr+zASgsn21kY5UjnPoVNUStpt9/1fbUmKih+1OGEmv4z7qMopaaXd4n92mZL0y+AcJc5+MDg5UB9KaBh464bqwVsBbollosgfWmdlhTW3Jay2gFppPSDkVTVL2xemC1wxi5eCX+uI/zm93DWu0SNLq+jklZE1Gk1oqIfivrKQ78ai2en2FiV86YiscJohtMPjRAsQzB0fSF/kwgrTEVUzCnfHtEGZHLuL9Z5FEsbk7gLb3+c+tUHYw4SpfF6GSe15SAUHFV+p5bTBJ63nnXrSNAMEVckNeJn9nSbNQmWQlZUVWJ0Ez3nnZySytgqPGc7G2kQdvG/T6YvymFKga6RZ5lQGXqpyFnsUm57mLE5RCZvRCjTbG49cjzICNTPGaeTV7djPTFT28/0lC4mNsoLs6pgCeLS1VbetJfIUwA4VEHqxiP8UgbqnaHID7u+qb6JEUjvWLp7ipMeg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(56012099006)(38070700021)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?Mms3xWStbNzmH1SLiUdQcTpc/FIKAWGevAigRplaenHEQB3SBbgKwM+DFM?=
 =?iso-8859-1?Q?x/BsmWhNfz69dZrdrF8/wd8DWeZiwv+/L8LG6pyO3OsYoExCLJDmKjyJho?=
 =?iso-8859-1?Q?w01DYdlFwr/y+o687sGDtkMRYr5hSAowCaC24MBwi7P5jh6qEO7sj1GVtZ?=
 =?iso-8859-1?Q?Ke9QijB7rRXGLFGhh8Bx5SDcI9iER/wC8UjG/Palv9cyRQpeP+rCr0Jway?=
 =?iso-8859-1?Q?Hn4TcEnmVz5pbvs48b7hAxs30YaJioXk+BgfJem+GwW6WUNfEzsoSEOrpl?=
 =?iso-8859-1?Q?n+mnhdBMN65zhDxmF2n/sNjF/x6suaqRRNqcKu+vB2ljyvPCSvNUvz1T8P?=
 =?iso-8859-1?Q?WJzgnuTs4ywDXk/FGiDrHNOo7W/aqXa/05ti1WswDtymG9CKfxjcoT+By9?=
 =?iso-8859-1?Q?hj3QUczZjESc4XhQSm8juIxWLrqeCEpR8Ugbm3yOKZF/JV1irte1bJu0Xq?=
 =?iso-8859-1?Q?mdaxdGYMT0VJvv91RowU1CUS0WpQUD5aPKQiQ9XSo9996FwmHmecvk0cs0?=
 =?iso-8859-1?Q?MujaldG4W1qsn294TEFeHmqZta94+GWai/LJlwmckpmbuMyIRhb1l2pBnd?=
 =?iso-8859-1?Q?9anjxgwkAxZQYPYEkHrOXCnIbCipppN3MgXwPDAuvM0Uo4NHl4rkQBLOPB?=
 =?iso-8859-1?Q?uPORouw61sds6hwe2isGLoQwrpw8oxQDGs5eFQnzqP05xjudNi8u9dUJJs?=
 =?iso-8859-1?Q?1/CRVBqE9mcvG7dialWHIqnnRkzfH/HV/ryz3YQJiNehCo6bT9j9dQV0Rb?=
 =?iso-8859-1?Q?uh3Er5C9hwqXISUdqlCbCdkP3pwJSttITiLsY+2yfU/V6SsLswXZOmdPRR?=
 =?iso-8859-1?Q?5xddhijQcFqWIgJEyKoARt9k30LvNsYnrRviWhpQzlPRQfVf67rEE95Qet?=
 =?iso-8859-1?Q?KYAs9kzVoliVbezjPj19zXQ9qn9eeDbN2pfC24IaWxMOTZY2gnJ5Yg1cfh?=
 =?iso-8859-1?Q?BMVaXRfny8mtQBroGU8/I9+hiidvR0Ds5JDWsDOLllrOATY87v5MXuyWDe?=
 =?iso-8859-1?Q?wkvo9+VIsFdd5Q5BA4hqLvXr/vBUugkYmeGLvx4v0iY6ZJ1CyeoaFLxxnG?=
 =?iso-8859-1?Q?BJW+Dtc2RyYWu4hxMM+uDBL9q7yYEQnT2MJt4qbOl3bhaxaRLap/quZiAe?=
 =?iso-8859-1?Q?Dpu5m7dODLpHT/9Cwylz1PO9iLHtLoIwKYXeK76tqbdey5tzosbon+i+MH?=
 =?iso-8859-1?Q?dJ69aeQTlSgH8SCScx/gQ2MuVYZGuacajynE3g1ftfQzVz+KH2a6xFnk3t?=
 =?iso-8859-1?Q?7iV0AcfJrVy7AN71LU52u7N5/6Jzon9FotSe5FjoQrb+q0Rvcjl5amuLEm?=
 =?iso-8859-1?Q?PoTJbHBxpkFZ5Iqj9L38tpZh1j4C5uuo9AUOjwIE0wQ8XPQLfPQ32E62Sv?=
 =?iso-8859-1?Q?8EiEfF6GucQUfHfuCF2VT3KvzfVtZpmFwdpnJL9BwYcEmYN4E4rqZclbml?=
 =?iso-8859-1?Q?APTNX7JdF4g7mOjL5An2QGJP5SuzpwDgbDt7QQkpURmy0WoX2tSLV7pgmy?=
 =?iso-8859-1?Q?0gRULSWIg6mYQ1FUBn4X6NlcVvswR70OK9RD91USSQCq3Kz432qjfedtFV?=
 =?iso-8859-1?Q?9xZb2lr9uCHJ9gUGFnNBgVh94lv8VNeyip96bipFAQMOafXW/mIDtQnS2U?=
 =?iso-8859-1?Q?mX/OAzN3Qiu08BvFtWSaSIuatfqo9lHo7m+AjFdH5EdC3urAligS++XQWm?=
 =?iso-8859-1?Q?/HoPcgPX5p77sw+LHjfRswkcCNlAV3tu0qppADJl+D6nIJrB/JwtC+dggS?=
 =?iso-8859-1?Q?nbwyfAk+lL92vUivQukBocUQ7xUsnaHTQ4gsTVeDDyX0hHEa7qgoGep7Lq?=
 =?iso-8859-1?Q?n7CL4YZ6Zw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f572c2bb-2eb2-4f93-0bcc-08df6638b8c1
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:51.3411 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: l3CdXBxJh3VBLtk9CuB1mwkLeEj4P7TejR5WwAerikoWRxPldXQUKUTY5vsYysMg+JP6xq0g1x1E6TjvipQkVaB9aU/2GnqEMCt8XHyb98Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR06MB5380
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

In the hardware, each interrupt has a route. The route selects the one=0A=
processor that gets this interrupt:=0A=
=0A=
  0: PSP (default)=0A=
  2: SSP=0A=
  3: TSP=0A=
=0A=
The firmware sets it in the route registers of INTCIO. But QEMU does not=0A=
check these registers, so all the interrupts go to the PSP.=0A=
=0A=
Check the route when an interrupt comes in. For example, the firmware sends=
=0A=
UART0 to the PSP and UART1 to the SSP:=0A=
=0A=
  UART0 --> route is 0 --> PSP enable and status --> PSP=0A=
  UART1 --> route is 2 --> SSP enable and status --> SSP=0A=
=0A=
The firmware can also change the route when an interrupt is already on. The=
n=0A=
the model sends this interrupt again with the new route.=0A=
=0A=
The other route values are not supported. An interrupt with one of these=0A=
values goes to no processor.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |   1 +=0A=
 hw/intc/aspeed_intc.c         | 165 ++++++++++++++++++++++++++++++++--=0A=
 hw/intc/trace-events          |   1 +=0A=
 3 files changed, 161 insertions(+), 6 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index 09382ef92f..08785ffd91 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -77,6 +77,7 @@ struct AspeedINTCClass {=0A=
     int irq_table_count;=0A=
     const char * const *inpin_group_names;=0A=
     const char * const *outpin_group_names;=0A=
+    bool has_group_route_regs;=0A=
 };=0A=
 =0A=
 #endif /* ASPEED_INTC_H */=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index a0bdb59ea7..253af6bdc3 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -31,6 +31,24 @@ REG32(TSPINT160_169_STATUS,     0x3B04)=0A=
  * INTCIO Registers=0A=
  */=0A=
 REG32(INTCIO_RESET_STATUS,  0x014)=0A=
+REG32(INTCIO_ROUTE_SEL0_0,  0x080)=0A=
+REG32(INTCIO_ROUTE_SEL0_1,  0x084)=0A=
+REG32(INTCIO_ROUTE_SEL0_2,  0x088)=0A=
+REG32(INTCIO_ROUTE_SEL0_3,  0x08C)=0A=
+REG32(INTCIO_ROUTE_SEL0_4,  0x090)=0A=
+REG32(INTCIO_ROUTE_SEL0_5,  0x094)=0A=
+REG32(INTCIO_ROUTE_SEL1_0,  0x0A0)=0A=
+REG32(INTCIO_ROUTE_SEL1_1,  0x0A4)=0A=
+REG32(INTCIO_ROUTE_SEL1_2,  0x0A8)=0A=
+REG32(INTCIO_ROUTE_SEL1_3,  0x0AC)=0A=
+REG32(INTCIO_ROUTE_SEL1_4,  0x0B0)=0A=
+REG32(INTCIO_ROUTE_SEL1_5,  0x0B4)=0A=
+REG32(INTCIO_ROUTE_SEL2_0,  0x0C0)=0A=
+REG32(INTCIO_ROUTE_SEL2_1,  0x0C4)=0A=
+REG32(INTCIO_ROUTE_SEL2_2,  0x0C8)=0A=
+REG32(INTCIO_ROUTE_SEL2_3,  0x0CC)=0A=
+REG32(INTCIO_ROUTE_SEL2_4,  0x0D0)=0A=
+REG32(INTCIO_ROUTE_SEL2_5,  0x0D4)=0A=
 REG32(GICINT192_EN,         0x100)=0A=
 REG32(GICINT192_STATUS,     0x104)=0A=
 REG32(GICINT193_EN,         0x110)=0A=
@@ -102,14 +120,94 @@ static const AspeedINTCIRQ *aspeed_intc_get_irq(Aspee=
dINTCClass *aic,=0A=
     g_assert_not_reached();=0A=
 }=0A=
 =0A=
+static const AspeedINTCIRQ *aspeed_intc_get_irq_by_route(AspeedINTCClass *=
aic,=0A=
+                                                         int inpin_group_i=
dx,=0A=
+                                                         int route)=0A=
+{=0A=
+    int i;=0A=
+=0A=
+    for (i =3D 0; i < aic->irq_table_count; i++) {=0A=
+        if (aic->irq_table[i].inpin_group_idx =3D=3D inpin_group_idx &&=0A=
+            aic->irq_table[i].route =3D=3D route) {=0A=
+            return &aic->irq_table[i];=0A=
+        }=0A=
+    }=0A=
+=0A=
+    g_assert_not_reached();=0A=
+}=0A=
+=0A=
+static int aspeed_intc_get_route(AspeedINTCState *s, int inpin_group_idx,=
=0A=
+                                 int line_idx)=0A=
+{=0A=
+    AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
+    uint32_t sel0;=0A=
+    uint32_t sel1;=0A=
+    uint32_t sel2;=0A=
+    uint32_t sel;=0A=
+=0A=
+    /* The route of this group is fixed in irq_table */=0A=
+    if (!aic->has_group_route_regs) {=0A=
+        return aic->irq_table[inpin_group_idx].route;=0A=
+    }=0A=
+=0A=
+    /*=0A=
+     * The route (sel) has 3 bits, one bit in each register. For example,=
=0A=
+     * UART0 (INT263) is line 7 of group 4:=0A=
+     *=0A=
+     *   sel0: bit 7 of INTCIO_ROUTE_SEL0_4=0A=
+     *   sel1: bit 7 of INTCIO_ROUTE_SEL1_4=0A=
+     *   sel2: bit 7 of INTCIO_ROUTE_SEL2_4=0A=
+     */=0A=
+    sel0 =3D extract32(s->regs[R_INTCIO_ROUTE_SEL0_0 + inpin_group_idx],=
=0A=
+                     line_idx, 1);=0A=
+    sel1 =3D extract32(s->regs[R_INTCIO_ROUTE_SEL1_0 + inpin_group_idx],=
=0A=
+                     line_idx, 1);=0A=
+    sel2 =3D extract32(s->regs[R_INTCIO_ROUTE_SEL2_0 + inpin_group_idx],=
=0A=
+                     line_idx, 1);=0A=
+    sel =3D sel2 << 2 | sel1 << 1 | sel0;=0A=
+=0A=
+    switch (sel) {=0A=
+    case 0:=0A=
+        return ASPEED_INTC_ROUTE_PSP;=0A=
+    case 2:=0A=
+        return ASPEED_INTC_ROUTE_SSP;=0A=
+    case 3:=0A=
+        return ASPEED_INTC_ROUTE_TSP;=0A=
+    default:=0A=
+        /*=0A=
+         * Not supported:=0A=
+         * 1: no enable and status registers=0A=
+         * 4, 5: PSP with a different privilege=0A=
+         */=0A=
+        return -1;=0A=
+    }=0A=
+}=0A=
+=0A=
+static uint32_t aspeed_intc_get_levels(AspeedINTCState *s,=0A=
+                                       const AspeedINTCIRQ *intc_irq)=0A=
+{=0A=
+    AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
+    int inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
+    int route =3D intc_irq->route;=0A=
+    uint32_t levels =3D 0;=0A=
+    int i;=0A=
+=0A=
+    for (i =3D 0; i < aic->num_lines; i++) {=0A=
+        if (aspeed_intc_get_route(s, inpin_group_idx, i) =3D=3D route) {=
=0A=
+            levels |=3D s->inpin_groups[inpin_group_idx].levels & BIT(i);=
=0A=
+        }=0A=
+    }=0A=
+=0A=
+    return levels;=0A=
+}=0A=
+=0A=
 static void aspeed_intc_drop_stale_pending(AspeedINTCState *s,=0A=
                                            const AspeedINTCIRQ *intc_irq)=
=0A=
 {=0A=
     int inpin_group_idx =3D intc_irq->inpin_group_idx;=0A=
     int route =3D intc_irq->route;=0A=
-    uint32_t levels =3D s->inpin_groups[inpin_group_idx].levels;=0A=
 =0A=
-    s->pending[route][inpin_group_idx] &=3D levels &=0A=
+    s->pending[route][inpin_group_idx] &=3D aspeed_intc_get_levels(s, intc=
_irq) &=0A=
                                           s->enable[route][inpin_group_idx=
];=0A=
 }=0A=
 =0A=
@@ -239,19 +337,24 @@ static void aspeed_intc_set_irq(void *opaque, int irq=
, int level)=0A=
     uint32_t select;=0A=
     int route;=0A=
 =0A=
-    intc_irq =3D &aic->irq_table[inpin_group_idx];=0A=
-    route =3D intc_irq->route;=0A=
     trace_aspeed_intc_set_irq(name, inpin_group_idx, level);=0A=
-=0A=
     if (level) {=0A=
         inpin_group->levels |=3D BIT(line_idx);=0A=
     } else {=0A=
         inpin_group->levels &=3D ~BIT(line_idx);=0A=
     }=0A=
 =0A=
+    route =3D aspeed_intc_get_route(s, inpin_group_idx, line_idx);=0A=
+    trace_aspeed_intc_route_irq(name, inpin_group_idx, line_idx, route);=
=0A=
+    if (route < 0) {=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    intc_irq =3D aspeed_intc_get_irq_by_route(aic, inpin_group_idx, route)=
;=0A=
     aspeed_intc_drop_stale_pending(s, intc_irq);=0A=
 =0A=
-    select =3D inpin_group->levels & s->enable[route][inpin_group_idx];=0A=
+    select =3D aspeed_intc_get_levels(s, intc_irq) &=0A=
+             s->enable[route][inpin_group_idx];=0A=
     if (!select) {=0A=
         return;=0A=
     }=0A=
@@ -444,6 +547,19 @@ static void aspeed_intc_status_handler_multi_outpins(A=
speedINTCState *s,=0A=
     }=0A=
 }=0A=
 =0A=
+static void aspeed_intc_route_handler(AspeedINTCState *s,=0A=
+                                      AspeedINTCInpinGroup *inpin_group)=
=0A=
+{=0A=
+    AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
+    int i;=0A=
+=0A=
+    for (i =3D 0; i < aic->num_lines; i++) {=0A=
+        if (inpin_group->levels & BIT(i)) {=0A=
+            aspeed_intc_set_irq(inpin_group, i, 1);=0A=
+        }=0A=
+    }=0A=
+}=0A=
+=0A=
 static uint64_t aspeed_intc_read(void *opaque, hwaddr offset, unsigned int=
 size)=0A=
 {=0A=
     AspeedINTCState *s =3D ASPEED_INTC(opaque);=0A=
@@ -559,6 +675,42 @@ static void aspeed_intcio_write(void *opaque, hwaddr o=
ffset, uint64_t data,=0A=
     case R_INTCIO_RESET_STATUS:=0A=
         s->regs[reg] &=3D ~data;=0A=
         break;=0A=
+    case R_INTCIO_ROUTE_SEL0_0:=0A=
+    case R_INTCIO_ROUTE_SEL1_0:=0A=
+    case R_INTCIO_ROUTE_SEL2_0:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler(s, &s->inpin_groups[0]);=0A=
+        break;=0A=
+    case R_INTCIO_ROUTE_SEL0_1:=0A=
+    case R_INTCIO_ROUTE_SEL1_1:=0A=
+    case R_INTCIO_ROUTE_SEL2_1:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler(s, &s->inpin_groups[1]);=0A=
+        break;=0A=
+    case R_INTCIO_ROUTE_SEL0_2:=0A=
+    case R_INTCIO_ROUTE_SEL1_2:=0A=
+    case R_INTCIO_ROUTE_SEL2_2:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler(s, &s->inpin_groups[2]);=0A=
+        break;=0A=
+    case R_INTCIO_ROUTE_SEL0_3:=0A=
+    case R_INTCIO_ROUTE_SEL1_3:=0A=
+    case R_INTCIO_ROUTE_SEL2_3:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler(s, &s->inpin_groups[3]);=0A=
+        break;=0A=
+    case R_INTCIO_ROUTE_SEL0_4:=0A=
+    case R_INTCIO_ROUTE_SEL1_4:=0A=
+    case R_INTCIO_ROUTE_SEL2_4:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler(s, &s->inpin_groups[4]);=0A=
+        break;=0A=
+    case R_INTCIO_ROUTE_SEL0_5:=0A=
+    case R_INTCIO_ROUTE_SEL1_5:=0A=
+    case R_INTCIO_ROUTE_SEL2_5:=0A=
+        s->regs[reg] =3D data;=0A=
+        aspeed_intc_route_handler(s, &s->inpin_groups[5]);=0A=
+        break;=0A=
     case R_GICINT192_EN:=0A=
     case R_GICINT193_EN:=0A=
     case R_GICINT194_EN:=0A=
@@ -905,6 +1057,7 @@ static void aspeed_2700_intcio_class_init(ObjectClass =
*klass, const void *data)=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcio_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcio_irqs);=0A=
+    aic->has_group_route_regs =3D true;=0A=
 }=0A=
 =0A=
 static AspeedINTCIRQ aspeed_2700ssp_intc_irqs[ASPEED_INTC_MAX_INPIN_GROUPS=
] =3D {=0A=
diff --git a/hw/intc/trace-events b/hw/intc/trace-events=0A=
index ab3442d050..46c1a825ac 100644=0A=
--- a/hw/intc/trace-events=0A=
+++ b/hw/intc/trace-events=0A=
@@ -83,6 +83,7 @@ aspeed_vic_write(uint64_t offset, unsigned size, uint32_t=
 data) "To 0x%" PRIx64=0A=
 aspeed_intc_read(const char *s, uint64_t offset, unsigned size, uint32_t v=
alue) "%s: From 0x%" PRIx64 " of size %u: 0x%" PRIx32=0A=
 aspeed_intc_write(const char *s, uint64_t offset, unsigned size, uint32_t =
data) "%s: To 0x%" PRIx64 " of size %u: 0x%" PRIx32=0A=
 aspeed_intc_set_irq(const char *s, int inpin_group_idx, int level) "%s: Se=
t IRQ %d: %d"=0A=
+aspeed_intc_route_irq(const char *s, int inpin_group_idx, int line_idx, in=
t route) "%s: Route IRQ %d-%d: %d"=0A=
 aspeed_intc_clear_irq(const char *s, int inpin_group_idx, int outpin_group=
_idx, int level) "%s: Clear IRQ %d-%d: %d"=0A=
 aspeed_intc_update_irq(const char *s, int inpin_group_idx, int outpin_grou=
p_idx, int level) "%s: Update IRQ: %d-%d: %d"=0A=
 aspeed_intc_pending_irq(const char *s, int inpin_group_idx, uint32_t value=
) "%s: Pending IRQ: %d: 0x%x"=0A=
-- =0A=
2.43.0=0A=

