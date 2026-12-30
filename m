Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBF7606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=PyEa5Ji7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximZV-0004xq-Pz; Wed, 30 Dec 2026 00:50:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZQ-0004uz-Qa; Wed, 30 Dec 2026 00:49:56 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZK-0003AZ-Kj; Wed, 30 Dec 2026 00:49:56 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q4PAdk4dFYQmA9fi4HvQbarqjFSWr80CsdzPaXkXUEcgaJ+j37DzxBwC4PPLCW4/fLu/4UoOmSEV9LEqhWmy7hIebvWA/wKyXrgzEer3l8SZICuseHnEQTX1BMgJihf3PJEa7/64wNQQPKshVhNHq2A1OZFUdedxon3icfdZT7+5udpecRvLuADFLz111v4Qzqf0URK5GUnr+Y4pNnUFTiQGRXjRttK9SALTcZ1K8J5mVRRUBqEUghFKBCLou+VDZoMCkmxlvN+VzqrrJcFBWB2KCOBRlMppMeTEAau39XM7BgnrhGy/LCl3k38h5pcvSWsiOBXkSKP7Fi+ZiG6QQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BTTB9UA3lablnP/ZPQIqePFHBQfMmrou9r4XHXqhrRg=;
 b=RPmyES/BP4JFhOXLSlrGyEjC7bP2vjDa9/vA+2nSC+voyNruXGtNotA2eFbdKk0pDh+99knuimQFE4JHyDLOnMer3c+aKQQRUzvRIp24Q0tO0nbazhdc7NUEnIVEwvnzKUp1wm++rxKYJJE2xTScwPF12jsIfwDCyoH6CpBDwpaLy2X2HJjlxUG8dKit1SYyNQHhprXEtXkHIIVa8ZX2ikZFoNJrlS1V3ByQoEP940wR6giuLx3nn7pw8dhvr/Vatz1z9oszJKB3NEeV1AIYuJ5xojBsew79wnMcfdR473rxNflDXoYYjC4xI/3rUilmxY8BreUJBT5CD2MrL4UxAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BTTB9UA3lablnP/ZPQIqePFHBQfMmrou9r4XHXqhrRg=;
 b=PyEa5Ji7InjwtYUUcwgi3TcZvZlnsDEGaY5sQH2qpUa1N2h4M+eeQYS+vBTSTsETa/gtW8F49tsBJPKX+d77sR74IkkYClRtCg3b6oD92MLIbibEdtKfAXhIaa62/vgnHED2iiU8ko9Kf9hahwQ5L35YQEyQkpgDqyNbEznlVkmfgJBgOEIWJY5N2QiDYNEemhabaHjKYgKLGMU70LKucAvQQREbjdTOa4quoaJKOHnkSVo1v59ZslMh8cCO7Bvj+n2JuOZzJKPopXLbBXlvAri0d972528OkKAbMD4ilj6DT2JxxrsqwFyW4yJtUhLw12KpS5hiZFXsqTNdw8fiMg==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TYNPR06MB8450.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:41 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:41 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 01/27] hw/intc/aspeed_intc: Start the AST2700 registers at
 offset 0
Thread-Topic: [PATCH v1 01/27] hw/intc/aspeed_intc: Start the AST2700
 registers at offset 0
Thread-Index: AQHdmCGQ3NPl6TcQsEajmWu4W7prtw==
Date: Wed, 30 Dec 2026 05:49:41 +0000
Message-ID: <20261230054939.2760302-2-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TYNPR06MB8450:EE_
x-ms-publictraffictype: Email
client-request-id: 1b04d5f1-1f2e-4b80-adc3-d3bf0fce4996
request-id: 61a735f3-d5b1-4197-2201-08df6638b2af
x-ms-office365-filtering-correlation-id: 61a735f3-d5b1-4197-2201-08df6638b2af
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|56012099006;
x-microsoft-antispam-message-info: 3oFFCCVJyoC1NzwPBk2ARTgzvYmWO7fO0Hxi91dXZ5p1qSB01di5CksHcQD0lLHqhD66qWtCSWwLleoZWwt4Q9o10FF7+YSfGJ/NN9liyYDCFHI73hJLzpMH7IfBEDQNNKumAVFB68STadpUGpPK+3M6t8RkLKWY0A3hpVLGBDIrAu6HhWXoNoX3rDj/1CfW0tTNyxCrOv6h3p7MqpyGWsLQhq1LPhUdamtYdSXwzS9CmM5/UYkpoLE6Dg4yBrAN94XzMCWXCKDBDrnCXFnHwu3KJKcVWNaa2lb2fyc1om8dEh+pGOqaExW+d985PNnt5BOPqnlsZlzbdfXMtfpL4PW72paynaPtnl+e3eV54vwyA/gRHe0BptvxDUV9J7sxFXggTuTSb0YattaecfsDu9Z7GZg8JKuChoVo54ZtI6kQv6SBX1FK1o30hrFvXQr4TNDDbR4IpJ8rlh3yXmtk2JF7pRhrCc5eP1+LwUogx4thcgVb1pV4W8MLl2tDuaA0u5futshX5xNVQD2OvZjO3YvHyZYwHftB9Kd5nUwFUFLbXsOuK9lz0oocnpYfTxJQmW/lArcYnj3ylV5o5ZjgQtwtApeFwURxioNQ77e7/AN5VaPnBTaMdGOeJCZs44r5m/2Av3STvACXhO5bNa0JqfI+ewKGsXcY7EkeJhC0xhWBREtUkAygLGzIbOoLCDlD/59chbI6ApJB2E5zBg/FVDsjTupE3VolSM5swAbfq7Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?tPR3jdrnH1YGM3VZBbkT4Kmooe5ex1x2sfOH65bH2RbcQGYgbldIGJ/M+h?=
 =?iso-8859-1?Q?GKhzx3GVW8f3TblCz6RczV98nILYzbDPRleSptfMCgpcZc/Gn8d1QK/e4Z?=
 =?iso-8859-1?Q?NcSVFWzjKmystHNi9xM48qVO1B+mLywhEnNL9UugLSJ1Wos7JhrxG83OF/?=
 =?iso-8859-1?Q?NbVrV6sXd+zTKsxeR3njQO8Vsrfm8b47s7l7g1ARKKD97vkSY8UYjuA8vO?=
 =?iso-8859-1?Q?oZTE8wp58nb6O1z0OZRY7zDl0DCyiN0l3eAYtOc0r+BR24OeDAOG8n74qh?=
 =?iso-8859-1?Q?VWZrYne0ceSHaJSfYggssXNNQQ8MR8nSvXRzXJyJ0MZmFhUKDx7kIbtdGl?=
 =?iso-8859-1?Q?4AoQDUp4797w6xIfUwmdg0Qk6COfNlj8DQ9e7n9C5HDAS+oD48XzZq1Ivs?=
 =?iso-8859-1?Q?HgClzOPIj32sg3K7z7Uh3x3xgKY8O6An4TcZ9DdMsOVGM/NRos7fKOWrKT?=
 =?iso-8859-1?Q?yzZ/JdD+ru2b9eh75gE8i/kc4zdHQQXt0ZcwZRDs1r+Hu3G6fPII3k2dSr?=
 =?iso-8859-1?Q?HzOEohcaDIplesDogvBeL9VVLwCWDJLK0gKy/pNgswiCIHUj8I8biDGYrS?=
 =?iso-8859-1?Q?nYZoYH/dgCzF0oN+Yighsy31Z/C+ZHLABnsSJJtjX3yt61gznQKmdt/pVc?=
 =?iso-8859-1?Q?Dja4DZeO9CNxl4DZeJVb+eSEUk6Nn/yxkS9EBM1asoKQs/6impJFAUpYja?=
 =?iso-8859-1?Q?fG9YtZbIfEj23dFAydq+9Thdzet5IdxKtEmu+sHt2M1/xm3WJAwdFImEuN?=
 =?iso-8859-1?Q?3pWSUeupXvge2wRwk05jyEw/MI2AtF68G3QfjlLm96Wi4Ui2aoWXNShpsu?=
 =?iso-8859-1?Q?pRDuXEudX+4TXZlb+z3wNi8Qw7KB/ljalbxtr6DEkG2vOAnK3InQB6WQez?=
 =?iso-8859-1?Q?U6t3dLwh+0mA6mx+JYxhn4phsfVei+azVvWaCQqZUGYELY0FtUj0+UDQJl?=
 =?iso-8859-1?Q?y427hYvlMH+xbJYLXH4jxjjeOmJ5u+bgi1GnzKi0sj/r0vgRbYBoaznIn7?=
 =?iso-8859-1?Q?LJwpp8gzbLh6b4K+Bkj8bNzalBFU/+3qaL+fpDwhYGpxtMiew7U9IX66Bl?=
 =?iso-8859-1?Q?LskR+pma9j+2oAj3/qe8IXY1HS5ZLwSo5KNRhynJHbSxUKWhlfffRtGQDC?=
 =?iso-8859-1?Q?O/CKR8zKfvShh5aYPzxljEPJk+XOy0OBcZlQVktcCBawDhknxNOzksMoCD?=
 =?iso-8859-1?Q?mMXn09CgUnvZyy0pE+e5wR4ulIRRBHXwHUpefFbA7KYJ9AzD1Lg6oA8lCJ?=
 =?iso-8859-1?Q?U7IaWjH99rdgSU1JQ4xpXhiy0nI4RlrEFkSA0i+eVZWo4dmmWHMthFVkbX?=
 =?iso-8859-1?Q?E9NsWYQFadzmhMnEvBMjf5hR0r59uaBrb/N+aoSLXmHCeMyh2ts/CeC161?=
 =?iso-8859-1?Q?qCi966jjz5wT9quA1E4xw3hV9tND0dCKmsjaCvOxHnUa9tt3ckl2UXNBCM?=
 =?iso-8859-1?Q?hPOZFd0q5W/bmeCNkOvXT30TSidTsSsYWy50y2M4DMg881d6KzAwtd0q7t?=
 =?iso-8859-1?Q?jYVuqMU9CVAWE8+HPEsp4WqspKPHcSevBFLIbXS0yyFpTaRVc4gPuL7OGq?=
 =?iso-8859-1?Q?UVGD6syswv33xJjHe0PizVQpfAm7mBw7in4ydD/rWqzzy/MdhNWTicNV1U?=
 =?iso-8859-1?Q?1/ox/yVBJIflcSWXvlFeWd80Dlp6IJ67nyLSD6aVy8Dv7YPqJpye5YFkHT?=
 =?iso-8859-1?Q?vz7osQmTEdpQsEBrhPQCcv3ZFnRSH89PeDDEoSwQC6qySw9OQu5lEW0eWS?=
 =?iso-8859-1?Q?jPJl4lMStpfCjtz3Aa/fuqSCR6mYmKc9tm/9gTA2erkVe97scLpbDfPz1k?=
 =?iso-8859-1?Q?pGpOdsfFqg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61a735f3-d5b1-4197-2201-08df6638b2af
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:41.1722 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: krVbuzSULRXXUQBf1wY0r0kOWSo/ju6jHBrFgnjFlst+l7cBlfZrufxiLYj43Kast1lseiRRFtYVHUZPMxig5PDSyHSsKSJufjIDVmJLC2E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR06MB8450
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

The PSP INTC model starts at offset 0x1000, not 0. Commit 7ffee511fc=0A=
("hw/intc/aspeed: Reduce regs array size by adding a register sub-region")=
=0A=
did this to save space, because the registers before 0x1000 were not used.=
=0A=
The INTCIO model starts at 0x100 in the same way.=0A=
=0A=
This is a problem for two reasons:=0A=
=0A=
1. Routing: a route register selects which processor gets an interrupt. The=
=0A=
   route registers start at 0x200 in INTC and at 0x80 in INTCIO. They are=
=0A=
   before the start of the model, so we cannot add them.=0A=
=0A=
2. Too many instances: the AST2700 has only one INTC and one INTCIO, and=0A=
   the PSP, SSP and TSP share them. But the PSP model only has the register=
s=0A=
   of the PSP, so the SSP and TSP need their own models. QEMU then creates=
=0A=
   three INTC instances and three INTCIO instances. This is different from=
=0A=
   the hardware, and it is hard to maintain.=0A=
=0A=
   It also does not save space, because the three models together are bigge=
r=0A=
   than one model with all the registers.=0A=
=0A=
   Size of the registers in bytes:=0A=
=0A=
                   INTC      INTCIO=0A=
     PSP model     0xB08     0x58=0A=
     SSP model     0x2B08    0x1D8=0A=
     TSP model     0x3B08    0x258=0A=
     Total         0x7118    0x488=0A=
=0A=
     One model     0x3B08    0x258=0A=
=0A=
Start the model at offset 0, and use the same offsets as the=0A=
datasheet. The PSP model gets bigger in this patch. But the total gets=0A=
smaller when the SSP and TSP models are removed.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 include/hw/intc/aspeed_intc.h |  5 ---=0A=
 hw/intc/aspeed_intc.c         | 69 ++++++++++-------------------------=0A=
 2 files changed, 19 insertions(+), 55 deletions(-)=0A=
=0A=
diff --git a/include/hw/intc/aspeed_intc.h b/include/hw/intc/aspeed_intc.h=
=0A=
index b25ef4a464..5356aec79c 100644=0A=
--- a/include/hw/intc/aspeed_intc.h=0A=
+++ b/include/hw/intc/aspeed_intc.h=0A=
@@ -36,12 +36,9 @@ typedef struct AspeedINTCIRQ {=0A=
 } AspeedINTCIRQ;=0A=
 =0A=
 struct AspeedINTCState {=0A=
-    /*< private >*/=0A=
     SysBusDevice parent_obj;=0A=
 =0A=
-    /*< public >*/=0A=
     MemoryRegion iomem;=0A=
-    MemoryRegion iomem_container;=0A=
 =0A=
     uint32_t *regs;=0A=
     OrIRQState orgates[ASPEED_INTC_MAX_INPINS];=0A=
@@ -58,9 +55,7 @@ struct AspeedINTCClass {=0A=
     uint32_t num_lines;=0A=
     uint32_t num_inpins;=0A=
     uint32_t num_outpins;=0A=
-    uint64_t mem_size;=0A=
     uint64_t nr_regs;=0A=
-    uint64_t reg_offset;=0A=
     const MemoryRegionOps *reg_ops;=0A=
     const AspeedINTCIRQ *irq_table;=0A=
     int irq_table_count;=0A=
diff --git a/hw/intc/aspeed_intc.c b/hw/intc/aspeed_intc.c=0A=
index ab80c239bc..96b86334ec 100644=0A=
--- a/hw/intc/aspeed_intc.c=0A=
+++ b/hw/intc/aspeed_intc.c=0A=
@@ -16,33 +16,25 @@=0A=
 =0A=
 /*=0A=
  * INTC Registers=0A=
- *=0A=
- * values below are offset by - 0x1000 from datasheet=0A=
- * because its memory region is start at 0x1000=0A=
- *=0A=
  */=0A=
-REG32(GICINT192_201_EN,         0xB00)=0A=
-REG32(GICINT192_201_STATUS,     0xB04)=0A=
+REG32(GICINT192_201_EN,         0x1B00)=0A=
+REG32(GICINT192_201_STATUS,     0x1B04)=0A=
 =0A=
 /*=0A=
  * INTCIO Registers=0A=
- *=0A=
- * values below are offset by - 0x100 from datasheet=0A=
- * because its memory region is start at 0x100=0A=
- *=0A=
  */=0A=
-REG32(GICINT192_EN,         0x00)=0A=
-REG32(GICINT192_STATUS,     0x04)=0A=
-REG32(GICINT193_EN,         0x10)=0A=
-REG32(GICINT193_STATUS,     0x14)=0A=
-REG32(GICINT194_EN,         0x20)=0A=
-REG32(GICINT194_STATUS,     0x24)=0A=
-REG32(GICINT195_EN,         0x30)=0A=
-REG32(GICINT195_STATUS,     0x34)=0A=
-REG32(GICINT196_EN,         0x40)=0A=
-REG32(GICINT196_STATUS,     0x44)=0A=
-REG32(GICINT197_EN,         0x50)=0A=
-REG32(GICINT197_STATUS,     0x54)=0A=
+REG32(GICINT192_EN,         0x100)=0A=
+REG32(GICINT192_STATUS,     0x104)=0A=
+REG32(GICINT193_EN,         0x110)=0A=
+REG32(GICINT193_STATUS,     0x114)=0A=
+REG32(GICINT194_EN,         0x120)=0A=
+REG32(GICINT194_STATUS,     0x124)=0A=
+REG32(GICINT195_EN,         0x130)=0A=
+REG32(GICINT195_STATUS,     0x134)=0A=
+REG32(GICINT196_EN,         0x140)=0A=
+REG32(GICINT196_STATUS,     0x144)=0A=
+REG32(GICINT197_EN,         0x150)=0A=
+REG32(GICINT197_STATUS,     0x154)=0A=
 =0A=
 /*=0A=
  * SSP INTC Registers=0A=
@@ -735,17 +727,10 @@ static void aspeed_intc_realize(DeviceState *dev, Err=
or **errp)=0A=
     AspeedINTCClass *aic =3D ASPEED_INTC_GET_CLASS(s);=0A=
     int i;=0A=
 =0A=
-    memory_region_init(&s->iomem_container, OBJECT(s),=0A=
-            TYPE_ASPEED_INTC ".container", aic->mem_size);=0A=
-=0A=
-    sysbus_init_mmio(sbd, &s->iomem_container);=0A=
-=0A=
     s->regs =3D g_new(uint32_t, aic->nr_regs);=0A=
     memory_region_init_io(&s->iomem, OBJECT(s), aic->reg_ops, s,=0A=
                           TYPE_ASPEED_INTC ".regs", aic->nr_regs << 2);=0A=
-=0A=
-    memory_region_add_subregion(&s->iomem_container, aic->reg_offset,=0A=
-                                &s->iomem);=0A=
+    sysbus_init_mmio(sbd, &s->iomem);=0A=
 =0A=
     qdev_init_gpio_in(dev, aspeed_intc_set_irq, aic->num_inpins);=0A=
 =0A=
@@ -796,9 +781,7 @@ static void aspeed_2700_intc_class_init(ObjectClass *kl=
ass, const void *data)=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 1;=0A=
     aic->num_outpins =3D 10;=0A=
-    aic->mem_size =3D 0x4000;=0A=
-    aic->nr_regs =3D 0xB08 >> 2;=0A=
-    aic->reg_offset =3D 0x1000;=0A=
+    aic->nr_regs =3D 0x1B08 >> 2;=0A=
     aic->irq_table =3D aspeed_2700_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intc_irqs);=0A=
 }=0A=
@@ -818,9 +801,7 @@ static void aspeed_2700_intcioexp2_class_init(ObjectCla=
ss *klass,=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 2;=0A=
     aic->num_outpins =3D 10;=0A=
-    aic->mem_size =3D 0x400;=0A=
-    aic->nr_regs =3D 0x58 >> 2;=0A=
-    aic->reg_offset =3D 0x100;=0A=
+    aic->nr_regs =3D 0x158 >> 2;=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcioexp2_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcioexp2_irqs);=0A=
@@ -841,9 +822,7 @@ static void aspeed_2700_intcioexp1_class_init(ObjectCla=
ss *klass,=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 2;=0A=
     aic->num_outpins =3D 10;=0A=
-    aic->mem_size =3D 0x400;=0A=
-    aic->nr_regs =3D 0x58 >> 2;=0A=
-    aic->reg_offset =3D 0x100;=0A=
+    aic->nr_regs =3D 0x158 >> 2;=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcioexp1_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcioexp1_irqs);=0A=
@@ -867,9 +846,7 @@ static void aspeed_2700_intcio_class_init(ObjectClass *=
klass, const void *data)=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 6;=0A=
     aic->num_outpins =3D 6;=0A=
-    aic->mem_size =3D 0x400;=0A=
-    aic->nr_regs =3D 0x58 >> 2;=0A=
-    aic->reg_offset =3D 0x100;=0A=
+    aic->nr_regs =3D 0x158 >> 2;=0A=
     aic->reg_ops =3D &aspeed_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700_intcio_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700_intcio_irqs);=0A=
@@ -888,9 +865,7 @@ static void aspeed_2700ssp_intc_class_init(ObjectClass =
*klass, const void *data)=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 1;=0A=
     aic->num_outpins =3D 10;=0A=
-    aic->mem_size =3D 0x4000;=0A=
     aic->nr_regs =3D 0x2B08 >> 2;=0A=
-    aic->reg_offset =3D 0x0;=0A=
     aic->reg_ops =3D &aspeed_ssp_intc_ops;=0A=
     aic->irq_table =3D aspeed_2700ssp_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700ssp_intc_irqs);=0A=
@@ -915,9 +890,7 @@ static void aspeed_2700ssp_intcio_class_init(ObjectClas=
s *klass,=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 6;=0A=
     aic->num_outpins =3D 6;=0A=
-    aic->mem_size =3D 0x400;=0A=
     aic->nr_regs =3D 0x1d8 >> 2;=0A=
-    aic->reg_offset =3D 0;=0A=
     aic->reg_ops =3D &aspeed_ssp_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700ssp_intcio_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700ssp_intcio_irqs);=0A=
@@ -936,9 +909,7 @@ static void aspeed_2700tsp_intc_class_init(ObjectClass =
*klass, const void *data)=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 1;=0A=
     aic->num_outpins =3D 10;=0A=
-    aic->mem_size =3D 0x4000;=0A=
     aic->nr_regs =3D 0x3B08 >> 2;=0A=
-    aic->reg_offset =3D 0;=0A=
     aic->reg_ops =3D &aspeed_tsp_intc_ops;=0A=
     aic->irq_table =3D aspeed_2700tsp_intc_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700tsp_intc_irqs);=0A=
@@ -963,9 +934,7 @@ static void aspeed_2700tsp_intcio_class_init(ObjectClas=
s *klass,=0A=
     aic->num_lines =3D 32;=0A=
     aic->num_inpins =3D 6;=0A=
     aic->num_outpins =3D 6;=0A=
-    aic->mem_size =3D 0x400;=0A=
     aic->nr_regs =3D 0x258 >> 2;=0A=
-    aic->reg_offset =3D 0x0;=0A=
     aic->reg_ops =3D &aspeed_tsp_intcio_ops;=0A=
     aic->irq_table =3D aspeed_2700tsp_intcio_irqs;=0A=
     aic->irq_table_count =3D ARRAY_SIZE(aspeed_2700tsp_intcio_irqs);=0A=
-- =0A=
2.43.0=0A=

