Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A678606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=IhPSwgFt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximI3-0001dA-QZ; Wed, 30 Dec 2026 00:31:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximI2-0001cd-A3; Wed, 30 Dec 2026 00:31:58 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximHz-0004HD-LE; Wed, 30 Dec 2026 00:31:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GkEZxPHwaQfxxktcCTAnJoUve0W3TbEexPrSGGkUm8DieFTIr2sy4MT2L0r/cqUI9DcXhg1MyKWMAu7eL7QpPQwbwfZVb5h4Xd+RTg6nkCDoxNN9BEPjl0v5tNJy9u+rjr/WhiOgi9ycu876eOq3Nh8sSTCFtoG8w/CFalRYV5GUrMTA34WtjJxRVdfTIdC0Ft1d32I80LwZwnjDSzo34/NdA1tTYe7DEFKFR7ooPy4pvCxzFgCNzpPpWShrmhq55thUKbuZQt1/YAuSSUahUNFAikI3N2pDoNXGEgOsfaq2hUGVP8VmlAtZhzfg4gFU+mjl1lDDhJ/c/p5kAJV8yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fjHYe70Ve4ZFzmSfSQfVJ4WFAvIg+RDbDUHu6F8M9/c=;
 b=jEjtEj35hPAKpX22kxmisc4zDzexNGcwkOHHbm3I2z+YcfM6+mleDlIORgvkxuwsJBMKTbUUt0G1DBA3e7mrpp4txGQUZuMrEzaftFTpO04Yh4sUFs/jK4KJX66gYDzFHkr9r216c8ABH2lqv4NC4cGQ1qvVl/U8CUWaBNl+NwkEYdtggmS0SR0HK6sYx4Ewb+iEJ6JVqTYc00NpWCmjgy/Rm9YXm/FLC5Ar9+Cp1DoaTjF/TSSM2Rpv2+xJv3e9VrNEu+9q3ckGHP1UTrZlymQJ9G4tr0XK44Y4dLIoDatOZkR1+vjmbFG3RJhk5cGdmpWVvn5yryS3WrQCEgCNoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fjHYe70Ve4ZFzmSfSQfVJ4WFAvIg+RDbDUHu6F8M9/c=;
 b=IhPSwgFtyHTEpxeND9DefHUx7idV3yuhkSj9RsGZX9Q0I+MxltnHof47dMo+BrX/SOrZOibDC/yp8ENe34ocdBCDP3mgjQFz/KntsnOGWcEwQau3lQc35x3gEy7m4rLkw2gzqCAbvMfGwGAPYHT3K0qWwvAsba9O14ofdDLtsWqJQAi+85qlzwL8DuMjdYfW1oWDHtid/MCYLRXTU2GWxmDLAp5n/UK8bKsVSIZ82ikLHhy03p8NaPBRXpuPfJNYMbbbvmyAQK4jKDaVCfvXihM7Ueg0zqBNFXiqTgowZ7/zYPwm9c6Yf2iYwhMLPcW46G0iazuCvm7fsFeftCwFfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SE3PR02MB9322.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:31:49 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:31:49 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH 2/4] tcg: introduce signed and unsigned vector-scalar min
 operations in gvec
Date: Wed, 30 Dec 2026 13:31:30 +0800
Message-ID: <20261230053131.26294-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-2-55a147ed3dd2@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR08CA0036.namprd08.prod.outlook.com
 (2603:10b6:a03:117::24) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SE3PR02MB9322:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5275ba59-f067-4ec3-9d57-04a57361377d
request-id: 527483b5-5ea7-4ce7-73e9-08df66363393
X-MS-Office365-Filtering-Correlation-Id: 527483b5-5ea7-4ce7-73e9-08df66363393
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261009221227099003|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: pev6mYkAydzYymF3yyNXh5zLSS20mkbkSfJAFG5vfoCGa0XLAmmYUsHvP43CesFZeyHKiAtvHTY/DoUbRd/DZwSu+Jjq4LymCpAN/vwwzGpSvnfBDTGNfhJd0Op7uIxtRuB5yMc6vFtXAQimZc+75OP0vw40ytaDrDwbGLUUA3DvTquK17V6apxwqO9o1p1/8CsN41TqDJC4T8h+BX12sG80vuJzLrJFW6BmiBBejB8qHQqH2NVWsDLUna4HEK7jOq0hBACJ/67upqlHtVcYhaQZf1zgtthPQqPrmlDcRYRQFTgvBZXIK8wDoylMeLShXg3vcNXXCZaTvC1BZcF0ustf/3+1SSi16hagQm/rQ6f7q+ARrdtl7ryUwUEKARafK/ClVDNisXjim6uZdZkB24aFJGQ/gMvdXMSiDdIoJZfUdMxUUjdgzZQvbxmFGGhUb7aV8KBC4ra6+Ye7eAvdl4UkT1tojfWGIdaWJOmEVtbN3GJ2qYdygxEIX7cypl1s9gtcVswq2Now3jzppyBaK0Zf8jtyMODXP9cHFJ2wut8jRn6QdDcTVddR5kZr/U/Wc3aOGYaFIKpX6umTs2GWWQklk+vXkLargANuryvO9cw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261009221227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SapuVk3GTZKBZQflXaLNfwUjAZjgYfU3QflLrQIcL7rG27dHoH6XaYIgz6v8?=
 =?us-ascii?Q?IRBBgZpfqe5vbgjQqIwEV90XrVx1np5IFCBK6duavJfm8eB6uE1osI7fy8lt?=
 =?us-ascii?Q?4Ka/Q4f3CRatIdpQ6l5EQNMO3Ln0RuUUQCr9dBdF+OOGTxMyws0RRjT8oHYa?=
 =?us-ascii?Q?+H8jS3tk3H48dWUeeahSgjYFzLmAF4vrILpqrZWj+Z0I6YThPRDAmGCC5JYb?=
 =?us-ascii?Q?SwAuWXy4inrsmfh1Wkujqmu7Oj0EnsYlZrOda7DzbP8uVLDMqe978X+bqIB8?=
 =?us-ascii?Q?/GNeLncU3aoEzvGoXq5ioUdLKf2+QD8HebkKkBVqg4G1CzIKLMesABbw/yaM?=
 =?us-ascii?Q?lXoEiwlRLTAVS+JHioySp+gJyiLHDLMSw90NbQCMIXXO57DtJlAGPT411r5E?=
 =?us-ascii?Q?pESpEXNK3J3JCfSyDXdJLHi+YbTHaRe/LTdCQ1QBujJzotQzqXSPMqkcPXjU?=
 =?us-ascii?Q?4tIQzts3M/K5WLoPU1X2IeIVUrqZaDFK4vk8KnU/gU5cUMCxh+khjMPxSecG?=
 =?us-ascii?Q?UBy+dgAXVL1I61275vRFjFhQf+siJB8piIsQm546NcSfmhRTJByrDzxz8gzk?=
 =?us-ascii?Q?tNfS6mN3j14YLpSiDwTkHpOGeQubJZzK9mmWd1YNLp16GE0wXEJtD9jAgp7D?=
 =?us-ascii?Q?LMM7tPE/dWT/fBQmHdxVdyMvHRaLYfpszZMju0F4RrkNRHNmib6Xd/BPlta5?=
 =?us-ascii?Q?cG9ZJKES6ZMPCWmIN8OFfZwNNiKR6wMGrfylh+yWSvwiNniXCYzOM4KjPX0r?=
 =?us-ascii?Q?lfV/nhSRr5qqq7giIEZuDR/ugSx8+wCZO7SKZbJTdVAqhZgPtrd5ixMEUGux?=
 =?us-ascii?Q?bOetyHRLLcqGp05O5YpPyXHkiiG6TKH/7ZVyfCM/1rCjE44D0y4/zpasOOdI?=
 =?us-ascii?Q?05nWJ/Dqsx7+gn19ONjF2BReIb7l1zIYX87SNXJHgSb424d3xcHU3cfcQjNj?=
 =?us-ascii?Q?A6u0zYmeeL1xH5P7+625rxvMwZTR+pqrV9WuLnWtcJevkVDSALWpvZOhl7sL?=
 =?us-ascii?Q?SLWZxj0x2j3XCbV0PujG3neCAqdYOcNrmytr/FP1ZYT5SlU9A7706YmF6gb1?=
 =?us-ascii?Q?RTlXoOxtorUmBaFVN/7XA0yxMCoIOfr24oH1bGCY0/8UNj1GHBZYfX+chk9D?=
 =?us-ascii?Q?y2arHfLc6JLpXzhAcJCo1h8Enps5hTe/2DX8h4NYZgImac5UBAq7bNPrr9+c?=
 =?us-ascii?Q?+yBPDikVMbMOZeXA+nzEWahTyiPzHQgz5wE12FXHZHzDPvtOOM6xbuiatf3k?=
 =?us-ascii?Q?BlmljezHJN5NOLczGygZtwz6LCME4gGAaIekbEvehdAf07xqGSGr3p0HuKio?=
 =?us-ascii?Q?05qMuCM/b/Au/vHSYXzaLclBiClgQYaYIzD7//+tzG/Mi71xtr5JLymR9TxP?=
 =?us-ascii?Q?/w1XdGZBVQIxNuZbFo8V0bZ/G5SrsPc3QSX94X9hxaoPmkXXvEfYzkaPj3yQ?=
 =?us-ascii?Q?S3fYNrXDL6ltX8YCc7+LG6CmN5Bum/RJ7JNNxktJg11cLZDwiGT2Zm6g9T19?=
 =?us-ascii?Q?R3GjCZAD7T4S2j6ZEAdvNsp1jrFuFEjtebEgVuWwzTgO6XtxwBRCwS1JW/fT?=
 =?us-ascii?Q?KxWFYjPe9p69Rr7ecGDhiz4n0vvfL5siJzyYx4G/+aN+9DyjtIcCGHa8IAUa?=
 =?us-ascii?Q?WghAL5HwRje/1WSTNaJZB5hypzgmjFJMN5NhvMj+oTuxL5C8Cao6QJkujPPe?=
 =?us-ascii?Q?/eCDIN7tgTCnbHXRMwF5uUacNVm470APqS5CXOVY33lqU4Njg5I9iKeZL/Xs?=
 =?us-ascii?Q?Qe+NDPWZoVmavfo8nxDX+QgWinIuUOs=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 527483b5-5ea7-4ce7-73e9-08df66363393
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:31:49.1090 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wVg4xqOXmb8Fxbgf2TyiHssIHjQXkHt7z4rP0XNcE4tZ+3kH/f/qCZlxMIero1mD6DvoO0JEB1W8q0aLM3uNSXzZ8ay0O/IiBHWW6uqptA8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR02MB9322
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026 17:04:16 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> Introduce signed and unsigned vector-scalar min operations in the
> common gvec layer.
> 
> Other targets could reuse these operations for instructions with
> immediate operands, such as Arm SVE SMIN and UMIN or LoongArch LSX
> VMINI and LASX XVMINI. As in tcg_gen_gvec_addi(), a wrapper could
> pass tcg_constant_i64(imm) as the scalar operand.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  accel/tcg/tcg-runtime-gvec.c     | 24 +++++++++++++
>  accel/tcg/tcg-runtime.h          | 10 ++++++
>  include/tcg/tcg-op-gvec-common.h |  5 +++
>  tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 113 insertions(+)
> 
> diff --git a/accel/tcg/tcg-runtime-gvec.c b/accel/tcg/tcg-runtime-gvec.c
> index 67a741e45e1ffff2a51c344841bdffb50a92a1f4..3857707e7c9f592971a4fa58413e48d4b2b225e0 100644
> --- a/accel/tcg/tcg-runtime-gvec.c
> +++ b/accel/tcg/tcg-runtime-gvec.c
> @@ -1543,6 +1543,30 @@ void HELPER(gvec_umax64)(void *d, void *a, void *b, uint32_t desc)
>      clear_high(d, oprsz, desc);
>  }
>  
> +#define DO_MINMAXS(NAME, TYPE, OP)                                         \
> +void HELPER(NAME)(void *d, void *a, uint64_t b64, uint32_t desc)           \
> +{                                                                          \
> +    intptr_t oprsz = simd_oprsz(desc);                                     \
> +    TYPE b = b64;                                                          \
> +    for (intptr_t i = 0; i < oprsz; i += sizeof(TYPE)) {                   \
> +        TYPE val = *(TYPE *)(a + i);                                       \
> +        *(TYPE *)(d + i) = OP(val, b);                                     \
> +    }                                                                      \
> +    clear_high(d, oprsz, desc);                                            \
> +}
> +
> +DO_MINMAXS(gvec_smins8,  int8_t,   MIN)
> +DO_MINMAXS(gvec_smins16, int16_t,  MIN)
> +DO_MINMAXS(gvec_smins32, int32_t,  MIN)
> +DO_MINMAXS(gvec_smins64, int64_t,  MIN)
> +
> +DO_MINMAXS(gvec_umins8,  uint8_t,  MIN)
> +DO_MINMAXS(gvec_umins16, uint16_t, MIN)
> +DO_MINMAXS(gvec_umins32, uint32_t, MIN)
> +DO_MINMAXS(gvec_umins64, uint64_t, MIN)
> +
> +#undef DO_MINMAXS
> +
>  void HELPER(gvec_bitsel)(void *d, void *a, void *b, void *c, uint32_t desc)
>  {
>      intptr_t oprsz = simd_oprsz(desc);
> diff --git a/accel/tcg/tcg-runtime.h b/accel/tcg/tcg-runtime.h
> index 003c963bc7d7ad329802dbdbe537d493543a6713..f4e248eb7097c926ac6944649569ca92ffffcd61 100644
> --- a/accel/tcg/tcg-runtime.h
> +++ b/accel/tcg/tcg-runtime.h
> @@ -176,6 +176,16 @@ DEF_HELPER_FLAGS_4(gvec_umax16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>  DEF_HELPER_FLAGS_4(gvec_umax32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>  DEF_HELPER_FLAGS_4(gvec_umax64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>  
> +DEF_HELPER_FLAGS_4(gvec_smins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_smins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_smins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_smins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +
> +DEF_HELPER_FLAGS_4(gvec_umins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_umins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_umins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_umins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +
>  DEF_HELPER_FLAGS_3(gvec_neg8, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
>  DEF_HELPER_FLAGS_3(gvec_neg16, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
>  DEF_HELPER_FLAGS_3(gvec_neg32, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
> diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
> index 6d3c2bae57a84ce4b955fb8fc705bb66030cf5a0..901ad439eb1d8a8d227eb92fd6f0eacb504c974c 100644
> --- a/include/tcg/tcg-op-gvec-common.h
> +++ b/include/tcg/tcg-op-gvec-common.h
> @@ -397,6 +397,11 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
>  void tcg_gen_gvec_umax(unsigned vece, uint32_t dofs, uint32_t aofs,
>                         uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
>  
> +void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
> +void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
> +
>  void tcg_gen_gvec_and_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
>                            TCGv_ptr abase, uint32_t aofs,
>                            TCGv_ptr bbase, uint32_t bofs,
> diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
> index 51f92d10074c2a58a4e97460e67a56d060ba4d09..3a9c43c1b2d26a113aa3cd6e5f9fd83c7bd5f159 100644
> --- a/tcg/tcg-op-gvec.c
> +++ b/tcg/tcg-op-gvec.c
> @@ -2527,6 +2527,43 @@ void tcg_gen_gvec_smin(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const GVecGen2s op[4] = {
> +        {
> +            .fniv = tcg_gen_smin_vec,
> +            .fno = gen_helper_gvec_smins8,
> +            .opt_opc = vecop_list_smin,
> +            .vece = MO_8,
> +        },
> +        {
> +            .fniv = tcg_gen_smin_vec,
> +            .fno = gen_helper_gvec_smins16,
> +            .opt_opc = vecop_list_smin,
> +            .vece = MO_16,
> +        },
> +        {
> +            .fni4 = tcg_gen_smin_i32,
> +            .fniv = tcg_gen_smin_vec,
> +            .fno = gen_helper_gvec_smins32,
> +            .opt_opc = vecop_list_smin,
> +            .vece = MO_32,
> +        },
> +        {
> +            .fni8 = tcg_gen_smin_i64,
> +            .fniv = tcg_gen_smin_vec,
> +            .fno = gen_helper_gvec_smins64,
> +            .opt_opc = vecop_list_smin,
> +            .prefer_i64 = true,
> +            .vece = MO_64,
> +        },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
> +}
> +
>  static const TCGOpcode vecop_list_umin[] = { INDEX_op_umin_vec, 0 };
>  
>  void tcg_gen_gvec_umin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
> @@ -2566,6 +2603,43 @@ void tcg_gen_gvec_umin(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const GVecGen2s op[4] = {
> +        {
> +            .fniv = tcg_gen_umin_vec,
> +            .fno = gen_helper_gvec_umins8,
> +            .opt_opc = vecop_list_umin,
> +            .vece = MO_8,
> +        },
> +        {
> +            .fniv = tcg_gen_umin_vec,
> +            .fno = gen_helper_gvec_umins16,
> +            .opt_opc = vecop_list_umin,
> +            .vece = MO_16,
> +        },
> +        {
> +            .fni4 = tcg_gen_umin_i32,
> +            .fniv = tcg_gen_umin_vec,
> +            .fno = gen_helper_gvec_umins32,
> +            .opt_opc = vecop_list_umin,
> +            .vece = MO_32,
> +        },
> +        {
> +            .fni8 = tcg_gen_umin_i64,
> +            .fniv = tcg_gen_umin_vec,
> +            .fno = gen_helper_gvec_umins64,
> +            .opt_opc = vecop_list_umin,
> +            .prefer_i64 = true,
> +            .vece = MO_64,
> +        },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
> +}
> +
>  static const TCGOpcode vecop_list_smax[] = { INDEX_op_smax_vec, 0 };
>  
>  void tcg_gen_gvec_smax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
> 
> -- 
> 2.48.1
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

