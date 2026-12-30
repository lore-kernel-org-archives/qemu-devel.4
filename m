Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161FF606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=LKH+EbNv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximtV-0001F3-08; Wed, 30 Dec 2026 01:10:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximtR-0001Ei-UL; Wed, 30 Dec 2026 01:10:38 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximtM-0003UM-5y; Wed, 30 Dec 2026 01:10:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iEN6ZQzy9VNtvKb88sYGZaqELWeBERsXE/hGv19c62xjtOyjffyG6ZoRpJTz33Ny7amyoH8yDy44DxjoFPq/Uww8ZCrRsHUk5tlkCdKPWTYA3/vcfEts0DtQM+3kFam2zzi4QUA9s8Oh8yTHnAzVrEuHWF3jKIJDMUxMNtjqwQyf6Jt3FODBLgqHyFuSd0ZMRYNu9bvwBJncJ0Gr8A9dANbMajfs+mLe5vJOA2VR6xKmiKQki+Qw5ebgRLPIR04V+dNgpJ2htYjXqjk+OZ5wp0dNvlQ8uPCwvwOMgKPNanJZysU38fpFIkFl1OKJG3iV/deGErbXcKSfNs68KzC+dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VgOWBpMa7Qu84fQoCPUtRIL/vpzyzq6osU14XoL2lbs=;
 b=J4qNYnm+dC6UbFfNmXnYFTc+n5MX9AYXfoCAs2j9U+Y3kRG5vKC+hSZgL2vlJqqbsRhiTthbEwyq1m1/wDjaEdgnCBtMKn7AlaFNLyFgQO917eCmt+1pQx3DJhTw6euxuON0H1g3KdG2qklxsLFdJrn3fSc2LKrznpUIoTz/+N3Qd3mcLfEuelGDlcw+97+XrwAJkvdzWmew95eEn0PnXoMVBgS8mwlWMxWL6WV4gIfYZOk0dsrT2T22ZUAfVF/2esVt32L+YMcxeCD1VEQiV0LF3caj1w0SkKA4uTBa2BlOEWG0uW4vLbr59YkFyQcpilXG9NOdZ/I7mButs2QlzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VgOWBpMa7Qu84fQoCPUtRIL/vpzyzq6osU14XoL2lbs=;
 b=LKH+EbNvGNFXq/KilGhVjSgHY0X4hElEGY131p338BLj+5mXUcV02/7VvJ0/3dZn4qwN74rLAYMA1JIrbPVj8RV/YBPFKEiTfpX/m5vxjjD56JKG8vwhaS3GVKAMBPnw+tZYGNV1Wpa8O7sZcs9vaEslpiETCZ6RXq8t1ViOlqLGlq6fmFLPmPwYyzWFLhLuhuTDZ8hyPs+kIFM6weVsV8O3g5CFqLLWfgdGd6OKg+I8b7wYJDHV1s28vFFlZbVQ4Y0/smwugVN51eMal4vj23eJwG75RMNSq1sYCofYV0zFzzojU2+DDrr1EofZZGDwD5kJptwScRjsinJcZ4LEGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SEZPR02MB6539.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 06:10:25 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 06:10:25 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Mahmoud Abumandour <ma.mandourr@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH v2] target/riscv/tcg: check PMP only for the bytes in the
 current page
Date: Wed, 30 Dec 2026 14:10:06 +0800
Message-ID: <20261230061007.81326-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229064907.686400-1-ma.mandourr@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR21CA0027.namprd21.prod.outlook.com
 (2603:10b6:a03:114::37) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SEZPR02MB6539:EE_
X-MS-PublicTrafficType: Email
client-request-id: c5a9f4b1-76b2-4cce-9db0-22646b89c7af
request-id: 850e0fd7-6e7b-4281-11b8-08df663b986b
X-MS-Office365-Filtering-Correlation-Id: 850e0fd7-6e7b-4281-11b8-08df663b986b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|56012099006|6133799003|18002099003|22082099003|261009223027099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: tSUmNeaSR5UGGzXjurN9trK/kBVcyJw03SWlnqjJKpxuvxH5nKNgkDwuxWpxIScjP55ihead5PyejOnSVJBt5W6M58SrklHQOA+OvMElHTdnbVt4/eTOyE4bFN6pllydLwURHewJSPefqlja5yStP3WrnWR+8kTFq9vqnXkAXa7LFe2Wwi1nx/BzfNDqLiSwaopXH5gYwevxXeOIjmFBA7+fyxMU8R4jqHvCNKbZeK2QQQKoXYvBPgQ2XWazmMX0dtj64jIC/JuMnfls7Ok7QuIAWJ2+2sJCQpy8kifs1nZ8jxLPphwaDL7Nk1d3mFGeSq/q2JvOwlncsrSgF8tiag3cTVX+qsOO1I8vAF2+cdAR04cfQbx2SOc9+usjjagPsB9/0rtkuoJqEIVMMm+P0u6b5qFA5FBgtmcsTbqkJWslhy3Gb7wYNHcautZr8SDb+57NC5LCxYXFeRcRebw3ApS+p2fVay+2yvnOVZ/GiBekFph2UxIhMLvzflxjY4ZIrUMMgnle3d5KpBKG76gdyWKDIV2nH6pUp2pQRE7uoGF4zf4s1JwoHh2UtyFALK8QY6TrK7tvpWGXTG+Wzt9tr7+g5QW66nHjemEw6tpCPxikXBRLpq951DbTzTqXON3nPqWhHhTy9xbeJH3s5YelMw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(56012099006)(6133799003)(18002099003)(22082099003)(261009223027099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OGWlp559Mlk1f3F0tpXgNyqUkroDVeM6pO1ZIJy/SBi/W/sKCpJU4pf+gqn5?=
 =?us-ascii?Q?xJKS9pmCFIf94UMVs4HOQMf8emBwhjMYtO8jo2zk3l6+UMO564okniayclS5?=
 =?us-ascii?Q?ZORzW2hB0lAkb9zCFmDpKttzgz3zm1uok3OLqt+VLTOGNoFBwADINWOYi87Y?=
 =?us-ascii?Q?I39S7W9ZpcT+rWJZCq/6o6IbAutDaZoAIf72eLIu6vGO9D/ZalDawdPvFFk3?=
 =?us-ascii?Q?UEeDIkTw5VGJ1IYg4RR2DcQPpqgx9YmL0O9OPaCzhSK0V9Fr6t7WfGnUg61e?=
 =?us-ascii?Q?KUNI/rlebTXkwWLMxM9T0KHOpazHacr6ro/omp+RNMiR2VB3yfM2waKR4A1M?=
 =?us-ascii?Q?I7hclccIHx3TzkM2Snl/aDUK+p9TZ6D5X0sErQmJhgKGYt9Jq+JN+Fa/u7Vi?=
 =?us-ascii?Q?sgoxcp4QX1qLX8KYMxV2x99zTs+zeU94u7jZV7N1IArzMtaJRGYKzX+aKggJ?=
 =?us-ascii?Q?3N+L7Y48zEA8oCmV59ztVrrviCppVRFqQRIT4eLG8UlZ8aerMRiBiTihDQf/?=
 =?us-ascii?Q?uduSoiFRAO+TGf3IFPynj+dgK65MSiFsHtwrGX8WrDcCrfzhjelzamzbSSQM?=
 =?us-ascii?Q?zEmvdE3VGvg8EL2X5EgSfBP/aSTZldaWyqj0PyVwIbK/Rhf9/5zm6+IYI4kJ?=
 =?us-ascii?Q?ncbbZSD3fZvZt/umCdeav2En8MVt0tUJ8dcJDVRmvkFDlb+cA5fXOaX2xsDc?=
 =?us-ascii?Q?Zugyby+vcoCnJnRznukScFery5ekJ8fl4DXFyo47vScqlnV+m7LIhUhr9LST?=
 =?us-ascii?Q?HGqAtDdLBTeH+4UfsnxATV9A3wQgTL2zA8yChyfxkJAhYbbHpRckP0pGWPc3?=
 =?us-ascii?Q?EGjnjB7hGKxQGkTPaQw7ncGmenBNlMl4rOZPSJyItRRZOWd+TZdT0eESbfXC?=
 =?us-ascii?Q?SCurzu+4TeFH2+rTNvNL0gkqC4fICl+5+e730T8CdPW4+ZsL6tHm4B2Je4K1?=
 =?us-ascii?Q?YG4pOexqlNqnldhvjO1k4PLBKKdOHmeol67u6VqzFrxc8r/wAgSdFEhDNWLV?=
 =?us-ascii?Q?04Y024b7UUDZdUuoqySCbtFt6tNtzy4ZBbXBMNKjH4Q/HP5NLZu7DiYZ3IDh?=
 =?us-ascii?Q?I8T6cLLR4NFXvlicMFnY8XQbdE9CM3yoTecv3p4cEcjc/1NB0Fst+Vl+Ayhn?=
 =?us-ascii?Q?ThS/DK99+0i6dg/1jUHTKbM7q2GYND6kz3duG9jcFWMyJ8MW5wi73x5wSKVC?=
 =?us-ascii?Q?aE7y2F1si+37e2BDfqg1HFXohxEX3961li7hXLj7xhXzkKoiowjJ3Vy2Cmkm?=
 =?us-ascii?Q?jQPPHK96FheBt/96iJEYxQA42PGqMCcrrgT/KXBcSrjR2GtqjcHPAXmBdtlb?=
 =?us-ascii?Q?BZhaUhlvz24B/RK2Ud1Mnr0JIPmy5/SaU/ChcrbqxrOq3I2cpJYnvUzlFjg7?=
 =?us-ascii?Q?lcIwlYsGMKCVk3bBhzrAuzf/aJKNJyAUggBT7b2Ns4VlmqAijUVvBbDZts0f?=
 =?us-ascii?Q?rzKmM6IUeQ0sKrRKo4uIWiZu8srQCaN3mMzfoJpJrO7chz/cF0Z1iBhJKhik?=
 =?us-ascii?Q?CHTefhemkFEiav77XRIEjZTcFg4Hi/Res1HwJhIvyWWzmSMOECRxNvFk+DYH?=
 =?us-ascii?Q?LuP8KaqGkntXqUQZ8+6PnCwwnDl9LJ8tNJhC8UriKcs3SiUEJVidIK3a/qtV?=
 =?us-ascii?Q?RONbcEt0/8dDfrYMzPJsURGBn/IHH61dRJ5nwLMWHqydaVyVh+I4iD2uWKZg?=
 =?us-ascii?Q?6HcEebywmSafKGwMh2MvKwyz9NfR7sHLORkqPZyiQRw17nvchlC/wQqfwZjf?=
 =?us-ascii?Q?XIv7fmcOFYF2GX1Z47ZuqxKpjuIr++Y=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 850e0fd7-6e7b-4281-11b8-08df663b986b
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 06:10:25.7668 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GI0WPB/sOyAmg+Jkc4gGt8gfjn0cJ2ssqRwk5EXUmTbKQSpT1UJ7HVhulQZ5lTCGCKt1wdTEW/sOfwkyNet8HA/2tXhgiufeq/+bet8CkGE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR02MB6539
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=chao.liu@processmission.com;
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 22:48:34 -0800 Mahmoud Abumandour <ma.mandourr@gmail.com> wrote:

> Restrict PMP checks to the current page. Accesses that cross the page
> can require two translations to non-contiguous frames. A check for a
> single contiguous access can cause a spurious access fault
> 
> Fixes: db21e6f72721 ("RISC-V: Fix a PMP check with the correct access size")
> Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  target/riscv/tcg/cpu_helper.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 27e9f2e179..c966e4a9e2 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1788,6 +1788,10 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>      privilege_mode_t mode = mmuidx_priv(mmu_idx);
>      /* default TLB page size */
>      hwaddr tlb_size = TARGET_PAGE_SIZE;
> +    int page_offset = address & ~TARGET_PAGE_MASK;
> +    int pmp_left = TARGET_PAGE_SIZE - page_offset;
> +    /* check only within the current page if it crosses page boundary */
> +    int pmp_size = size > pmp_left ? pmp_left : size;
>  
>      env->guest_phys_fault_addr = 0;
>  
> @@ -1833,7 +1837,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>  
>              if (ret == TRANSLATE_SUCCESS) {
>                  ret = get_physical_address_pmp(env, &prot_pmp, pa,
> -                                               size, access_type, mode);
> +                                               pmp_size, access_type, mode);
>                  tlb_size = pmp_get_tlb_size(env, pa);
>  
>                  qemu_log_mask(CPU_LOG_MMU,
> @@ -1868,7 +1872,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>  
>          if (ret == TRANSLATE_SUCCESS) {
>              ret = get_physical_address_pmp(env, &prot_pmp, pa,
> -                                           size, access_type, mode);
> +                                           pmp_size, access_type, mode);
>              tlb_size = pmp_get_tlb_size(env, pa);
>  
>              qemu_log_mask(CPU_LOG_MMU,
> -- 
> 2.50.1
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

