Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A98606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=XLoKEKNG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximJT-0002SY-GX; Wed, 30 Dec 2026 00:33:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximJQ-0002Pv-CT; Wed, 30 Dec 2026 00:33:24 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximJO-0002xw-Lk; Wed, 30 Dec 2026 00:33:24 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G8ZNAR57GoXCB1SPP0aQRyq/IS4TNnyEu8UvmQTw61MDIGqUJbmISaI8FM0Ybmvp961LPG5e/YuZy1BzwJ3JooBnpSxdwwur7tIu/N+PuReYR1EAAqzDw2ojGO9F/Y6/daKcoMKmrgwBZA4WJQ6H3tGXeLxfOLoHYz2Lom6pHDsPE2GJoparn0jUgS1uBUpJVlDYB3TLvrlfnBtV4LXAoXQ8j+DZ1dJxUVRz3PcmQAljlESJayCc9JMspUzXlceZtQHuTtc9ELapU5pWpywlj/9uLyz3Hi9Ci9lYRQ6Fh3KDwLTatHdT0uTH4R54GWPeegx+a3j7Mg8cUpKdbiszTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sv1Bf2tC3fR5xvxAA4Hl+5NucXVdXJtyMJJ0F4JQPQQ=;
 b=G0TiB4JZxaHARy1fw7JqGy29lWd860m/8U+2K3o22D9SFFfgnpePs06P0Qqa//r26VtOP5G1Na2qcH8u7WeDOIPiaFQKkFuni8fMaM0kfzqh8LUZHbjr36OjPsEgS+Hm0GqXtNVZ6L9nTYEyw8hXkasiSfgxnF3NZr2omLIvgUOkUBGhEgqeGV/ltmUrKGnY1e5Jh6AwNVWHkb5UJpoKUmECXESpNEmWMbjEbWObKjOKgKQ50J+5ZMX8rsUVaAJA/zT+OpxIr3Ztku3Y0OTiK5MlnBxBm/T43v2ri9q+H1qeS2030WKMlm+MZSqRpiFUb/4/nqDziZU+YAga8eyE2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sv1Bf2tC3fR5xvxAA4Hl+5NucXVdXJtyMJJ0F4JQPQQ=;
 b=XLoKEKNG52/Ub89sVYOTpYfKJPZFxw05odypMTXvQW1qiLG6Trbui+jtNuGLsPhu5qtyLfnTmgG+XwrTTqFxm6HQdjrjUC+p71JSVCytGyDvFZbjgu4jvalsuXHZx4Prlansz/WTzP3i6yqQV873tMZXwpou3IkBEB9LNUy/dy4AJTRoE7LxeI7fPqfJAxbQGsno0g3kTIHE1pMKt+c0fdkJ761j8Hz/Xr8DXgY5P9i1vLlHLm6dC/YrUaqgC58DWI8XDD6ihxDbAl+hr1oxilyYFO2SqHfc2nSmt+VxaV538bGx4qnWP7MrKjMxiwAYB86ZDiP5pii1KNr5sLVjJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SEYPR02MB8946.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:33:17 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:33:17 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH 4/4] target/riscv: use gvec for RVV vmin.vx, vminu.vx,
 vmax.vx and vmaxu.vx
Date: Wed, 30 Dec 2026 13:32:56 +0800
Message-ID: <20261230053257.31004-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-4-55a147ed3dd2@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0046.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::21) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SEYPR02MB8946:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a611c00-399f-4185-a9d3-c2a559325284
request-id: 40811fc2-d18e-4939-63ff-08df6636681e
X-MS-Office365-Filtering-Correlation-Id: 40811fc2-d18e-4939-63ff-08df6636681e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|7416014|366016|23010399003|1800799024|56012099006|3023799007|22082099003|18002099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: h2YkVuDGuygD+13AX+s1ZgFqIGYeuX9/bC6faLlGHuSblAEPmNyN4XZ5YKPP88cJmm345wFogdJsYSfeMFUb+j4IEoCI2bLHJzZ3VeUQ9tLgu/9Kfi9VeZ8n953lUIFLZPDJvTEuY+ZGg/ANFTBF68UmF9Rbyon6MuPxqdaEt08r22hz/d2TyflTw+h/JmZ3OrhEjNFWFJBSKWuoJMut9DR5ErUYJ4WWT7Re3d4oCiRMApNlrwG6/TLHiQdZeUBG9IwJWjV+eeoAgFZYfeferdWalZvef20g3fgXGKnu7SqRsguVyGhf9L7pWGzHjEsAMnzH0tq0IM+0a/daDx4u1moYC5XEwLI67l2L/ghKX+QWUGbAKORZ9RHN3Up2cNR0yGDQMmdpP7jrm06F4qfIkjChDcNIxyKyI6cMY2uP74KW0D28mnSjfu9opgzeSKa9SIdxVp/S9PJCfN0h5Kc55E/cNt6CsavfDw2Xo8kr23HPIGhVvLZFJWYAWvLUcC6qfkIjora6rf75SN4RaYzzBFfy2KqPa/e729bxYzipMqRNh6F6Yn0p2yXTWvxvVOgJDchtN8HIDAmMFz8RHHapzSCPhMQu5w4PNJCKMhrhwYlMqHtLUVRdY3TlUGfLQoWIc83B0fDww5Oqp7ZtDW8jqb7n70+aQjvp6+o6rta4il4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(3023799007)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AkiLks6/tvsK0nSX+gABwM4mSCJd6BnW0GmfBd4bvq0wa5XaAB4Q0LaNTsFf?=
 =?us-ascii?Q?02JtlOBqqMXqEQEl4Rpj2ggj7s1JqTvDNGeDhRul4UwFMrCveTmiK1y24lE0?=
 =?us-ascii?Q?3ehRIPe4syNM0bPkQ4jOuZ2Y9B5pTYjaDC4PjSLK6JqMri4ZAJDncdBFnbkC?=
 =?us-ascii?Q?VfqPJ7xZuftjOnvKyYIg0beRyscJT2DAVIcLqdm1mL438Gp2ZVTouLeZwleD?=
 =?us-ascii?Q?zvnzl3ohT4TmDcuWbqbl3yInRwEQRmvqXp3dIgYujdY5p3dVMbS/xi39Odf0?=
 =?us-ascii?Q?IEY8WcoRWbaCBqhYmXh2EZWhMcn65MvctI8gS+MkTAYWHH1RTeHyK5Bio2HT?=
 =?us-ascii?Q?lw9Bzw0Ih6xsC+JGPO+qBq1QGfTFmPE7tPXki/y3ONAYr/Clvi5cS3cH0lA8?=
 =?us-ascii?Q?wiJVPK5ezGHUHGi6E6Tj5DAgYJHxfs1ffRIMdcQwC/kFSCWROMuhbcW2FN/3?=
 =?us-ascii?Q?YVYocjlkRCdd0fc468nrAYi59k/xnoA08XWPGUw1tENOzJwKpJOIX0i42KEJ?=
 =?us-ascii?Q?so7FA9iyXUMkbvLe+CQ0xIPAwPUwVGuxHtiFpsYvNE4S59OdCDHPxP5U52hw?=
 =?us-ascii?Q?Cjzw1E8DHC/6+SqJ3H1IqFvFi45aC27fA6kMZ5j1CGH0tA1Mbs9ywiRaOXGK?=
 =?us-ascii?Q?XHN9IyTZIRdQsLBxMNjLAfXUYiKWBMZTCxowKRk/3LF3IXF5rweHlnJlwz7Z?=
 =?us-ascii?Q?gSc//d/6EKmxwHB6246zDkxu8TQnmiQz6TFOY5OUsYtfEdLa7Mrpt941+1Co?=
 =?us-ascii?Q?mzqzjhQIJSYHA351Gyj2XnseJ+j55Fh0XJ9me7k8JViPfqV/hBovIdX15pzW?=
 =?us-ascii?Q?+p1iFsqGovq0lvTXz+PGV0FbEAZfs2SuMLVy+OFOuKlO8hy+2AE4bftPwDsu?=
 =?us-ascii?Q?4zom2EcQW9+lfIiXAbXixdPu27OSACFNo5wqk1dsXJEfJg0MfG8GF68Ziwn7?=
 =?us-ascii?Q?vcs97vwm7nciSKG2xMgSEJPbl8wdV7r8/0J54fX60OLPMOaDWILksUPY81e2?=
 =?us-ascii?Q?/jV1z5WpoKF91F5o3Fs4oTZut7hsPFjDT5MrSo2vMX6MYxg4mxvANaji1mGo?=
 =?us-ascii?Q?dRH6iVEUYl9GgdSXWNO4BjTYooCrOEZx1AEPOyNbMkOm+PyeQKbhmNjGcR6Z?=
 =?us-ascii?Q?Zj3XhwKEguNU9lqUfN92yV1CkIeXvATuPxC/dSpSBQbR+toiBUwInRUDg2IU?=
 =?us-ascii?Q?0E+T7J9lkrFv/IOQUjfn6lfPE3UKOLpJY06Q6xhpiG1AdMB37kSwI0frWb/B?=
 =?us-ascii?Q?kfSW41j+mF8LuXnOGsCiKdO9htfmPrGW6ZGRZ+AZ3GzMNoStahZXYDj3klZn?=
 =?us-ascii?Q?jrMYEKMgTCAHR2QsdcBOEHbufdAd3rZi/nOGzXdK4fkCrrrMulq/dQ+f/hY9?=
 =?us-ascii?Q?ZEset3IKzBqmsqLo7WJ1NGEh5RhmEavuzC7TpC2ts5CtW+XB8a3KNp6OhNmF?=
 =?us-ascii?Q?VXi/QJPazTJQWfC0UUIorH9Yc0Y1C1QhHvkgvENDrndxfyfjVz/i4w9Rfdqp?=
 =?us-ascii?Q?MxEkRdYL+9BdF0TnDZld4rohGm7yNY2PIxROvxCj4KaMzHAbMof7Mo+zpoLX?=
 =?us-ascii?Q?ZW7npb/mn0U/dPPZ6ZUHrMzv2ArLxJa6RO401OVHX6bLscsCmX4ZjGEOMtdS?=
 =?us-ascii?Q?qRbj8CARR4jB6ZpAm+PR3RmUpLy1eczCu4CJ8ANszRHpIZrFfPYf+LYUeDE7?=
 =?us-ascii?Q?g0M2cf6VGX9RuCR/Jr0qqnhzq0gGeu6TNW9IC1mKFoYYBZP7Tf2modSy++rz?=
 =?us-ascii?Q?htRhQNcRLZZKV79MKwMl2DfvdPaSCpY=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40811fc2-d18e-4939-63ff-08df6636681e
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:33:17.2581 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BcVvyF0Bx7GL5rKzztI/rYj0+BENSZI2mGjzDqgNNUcoBeTDXYTNry2C/0hK9c6497lrxA3jL8iAR8Svd2p0tDfh34N7YI32bQmYncDttY8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB8946
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=chao.liu@processmission.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026 17:04:18 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> Introduce gvec path for RVV vmin.vx, vminu.vx, vmax.vx, vmaxu.vx.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  target/riscv/tcg/insn_trans/trans_rvv.c.inc | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 985734926c4290819ce052d5368dc31e88b0968e..1a9b758f7ea88fac85b0b55d02c715e0bd928f1f 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -2083,10 +2083,11 @@ GEN_OPIVV_GVEC_TRANS(vminu_vv, umin)
>  GEN_OPIVV_GVEC_TRANS(vmin_vv,  smin)
>  GEN_OPIVV_GVEC_TRANS(vmaxu_vv, umax)
>  GEN_OPIVV_GVEC_TRANS(vmax_vv,  smax)
> -GEN_OPIVX_TRANS(vminu_vx, opivx_check)
> -GEN_OPIVX_TRANS(vmin_vx,  opivx_check)
> -GEN_OPIVX_TRANS(vmaxu_vx, opivx_check)
> -GEN_OPIVX_TRANS(vmax_vx,  opivx_check)
> +
> +GEN_OPIVX_GVEC_TRANS(vminu_vx, umins)
> +GEN_OPIVX_GVEC_TRANS(vmin_vx,  smins)
> +GEN_OPIVX_GVEC_TRANS(vmaxu_vx, umaxs)
> +GEN_OPIVX_GVEC_TRANS(vmax_vx,  smaxs)
>  
>  /* Vector Single-Width Integer Multiply Instructions */
>  
> 
> -- 
> 2.48.1
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

