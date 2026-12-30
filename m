Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A64606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=cBjPSCYX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximMA-00039G-Pa; Wed, 30 Dec 2026 00:36:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximM8-00038S-GR; Wed, 30 Dec 2026 00:36:12 -0500
Received: from mail-japaneastazon11023118.outbound.protection.outlook.com
 ([52.101.127.118] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximM6-0000JJ-AY; Wed, 30 Dec 2026 00:36:12 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N/WL8oQH3s2EPqXbGkkvcR0khztzmT8MfVlBQ0ztgOetdBgFdPSJjW9aOqQe6ppyhOvGVfV7Yb5n/zdESOBhGlndq1Gef/iU/OS+mmE+NbuKFNOO2J/FINnUbhGpufCT0X4x0nmP4hHz/4/tLdchbMJ7ID3p+oFsRVa0xN9+mW1oqWkmTKZBaVx1PaDxD2thL+NODyh2yht9eO5Sm5W7xqxs816E5dtgNE/sDq+HRvvm0QNnD1oNte7P6rpqkxlNZka1Kpa/GTaJ/2nANg8FjBjhvVpDcgYg2gvhktYgGfUG2lBiNX7uxZlQ79IKkq+ktH6ypJO4+RIwj0/AOt0N+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XnwUY1kVCsaxyRlzJJAaItF1bYT8vCpWNMTT7+Pi1yw=;
 b=jvGtzcecoE4+tCsy/NwgwoYJuyfROi7wWpRjYeAGvPBdKFiw4WUKfLvOcKKsWfLla4wMwbuS9lyMtDmwKEiegK8qdgtlaxcQLJM8muCZ1LqurYQiuiv+VaoN+p857WD+dS8Jwdc1VRHpM85jekJE9lOer5fvV9BYT+8n+QKS8t+eM2zwJlHGGM6ATxcILOMZo9v3AFElVZqrlC1k3LYJpEWFv4WkEszvNJaxphb2WJh2xnj/U/LyxiaWCrVTOBNaAv6Axc7qDS+AxZc4kvm7kuJJ9msbs8sGufL01yKU6YwaohLtTRViB7MU1ofC9N25hqriA4MHDXqYrH+TNezReA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XnwUY1kVCsaxyRlzJJAaItF1bYT8vCpWNMTT7+Pi1yw=;
 b=cBjPSCYXjreLac2HhmBKJ0RnDv9D6qOv9UrWFZbldE8gRRT47FWd003xtE+N/pO2b+4kGCKtHcF7Gef5ICVA4Rif3EC5U/T2gSLGT9Cv4SEnWTxL7NwVm8CU41j1kGhqVojbU0wBsaMXzlLE1W7gXcva0ZGt7EDhWRk1hnpaoBSWyBnqYyfj/AeikYlhSjbWuBLpI3wlP8W21WRmyMbK9qKv4AhlFXPEtJCAzNremd+qWqbBzapFzycuuCC2wx7v3wS4iNt+J1JyDOy3bjZNT/HrPl5is9bW++sx+coxrO7AlD183yNIEtmsY4Qg01+b75tuWswD311PhGH/jQo67A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SE3PR02MB346697.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:31:00 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:31:00 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH 1/4] tcg: move gvec min/max opcode lists to file scope
Date: Wed, 30 Dec 2026 13:30:39 +0800
Message-ID: <20261230053040.25093-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-1-55a147ed3dd2@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0001.namprd05.prod.outlook.com
 (2603:10b6:a03:74::41) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SE3PR02MB346697:EE_
X-MS-PublicTrafficType: Email
client-request-id: ae6a4625-c4e3-4a81-b34e-53fa98fd2715
request-id: 7201a28d-7c3a-4831-3194-08df663616ac
X-MS-Office365-Filtering-Correlation-Id: 7201a28d-7c3a-4831-3194-08df663616ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|366016|1800799024|23010399003|56012099006|22082099003|18002099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: n0OCNjJBl/QotdWfXTUNnGhz5eDwHflJLXWN2D3yQWQQMFfX0PAyCQedbiYQsnAs0Ls+txYdXDb0mp6f5aAamfSSBScswUFTRhrVaelbNIfMObDczEBg+NZ9FhT9GNSttUuqwJMtuNKQr1rSenfLk3skVzoPGL3BO4HBlBXkuTMWXLx9SjirREoNxgE4fAFY7aglntSoYoTj5JSE0NC6e3PytQ4cTu0Rw0ZDkDy0RrTQv2VE/z499yAypQU8lo+GEBQGWW2l/0ppSJIs/1IUKzTPZ3P7K4StZD1tq8SL7XmIpTr2oiU7++fBMdoxXysEuphliqg0kVatG6l1jVmW0oubxdLg8f4zpROtPKFEJngR7kxbXZ+dZzIj36boKJ0IH+72/T9xU1qLRzzBPaDA96rL4vfA2xz+1MCwBDWi+kSBUpKF6s/maYBxE+YH4zoyeyw8P1dpWCLmFLirv5UkSjODjvTCChnnIUhNs3fuXgCQlfLCfQs2oy0Zw5hB/KaJy1ebBf2ch3/khFRTA5319de+OOLOopYj2nn8bx5IDA40g0q2Fo9TN6yjZOorcyMfU4uqDp5jiurkFEwxZvZAK143ehToBdkByrvWXNe0o/nQ0PnSWk9/yrLNugx9nOnwHJHdD9M+yaSnTLVOMsJLXuuJZVXmV0st1LDtoduhRLE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(366016)(1800799024)(23010399003)(56012099006)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZKlBHhVQZKeHFWRxjYk3mBLAp6odbjbRTP0F26P/ptoLGf6C/BdggnHR+CAz?=
 =?us-ascii?Q?3fLcWxlkiznqJaS0D5gEkm1hH94tZfB3gO5tz0fI09GY+cSfbzvcDu58DQUf?=
 =?us-ascii?Q?xuCLWk1Ve+6tanj9MtYGpjHxPO6gdnAr9YrLiWRI8ZKXmjJjuORfO1T+RNq9?=
 =?us-ascii?Q?dCREpiSKrI78GP2d0LN3e1DtPb59KP27BQc2GV9C0mrooiLjLF39aM7gks7Q?=
 =?us-ascii?Q?lmgkApiTfToIwcLh+8hCFai1AC3iGfjE52oi5Opp0phbV7IbxmLTmgBWD5vj?=
 =?us-ascii?Q?5Jra1k6H+tZ3DaHFCt/1uJPX9nBKL+klBNWt4ZP1/FajckRS3vEMAkqGM8sE?=
 =?us-ascii?Q?sM0Ej/nCkQM5zLRmEkc6I1e9PWdjZqT/NxgqIO1GZyOCioQ8ob14Ob4Gllxe?=
 =?us-ascii?Q?UGyF6/aQ2n/v6RxIBhYvXFyKwXLL0UIdkvcKamBCw5kNFKhCLagigaT5oeR4?=
 =?us-ascii?Q?UBgz5tHNr41+2YHo2ifWHHB/Jeuk6AygoHL+1UKmCy+TBjlf03nBaly7JY63?=
 =?us-ascii?Q?CCe/L3IuVvS3lXRf0E7nOWYrl0hkND/i+fvQEvUmeEJcf6c+g5ihRtJ6sx25?=
 =?us-ascii?Q?v0o4bIjiYrLBEU+ZLN7X+2KEMYsglAA6xenM+d0Mxlx8EoNSclIZrTt4PGoN?=
 =?us-ascii?Q?vQKHReC7/oTlDmFlqOtlEiJfj4W8cyhvhTQtROyIqJ7+jvWA5hDE30yoCIM7?=
 =?us-ascii?Q?igtND0CKaWBYfKJC/ppqvmxGgN5M2EPXdhMOlBm9XDhkYKBxJSmbimIFZzYb?=
 =?us-ascii?Q?Kl/Xwx14u7N9M950C/ohNbIQFwCbw9rFrccggdwXmyqiDlEJg7qheK+qr8wX?=
 =?us-ascii?Q?te+IM092TfNv2NYneI5U4IY331nDifehMwriJL58fDICxXQqupXXXKplCsNA?=
 =?us-ascii?Q?LsM2KCTOS0jtH58lOIrshBITuEcg5KA8PlOk/7tYToCCziPwkxZyOQaj9Mx2?=
 =?us-ascii?Q?IuzskU0l9canTL9jv4v0T+nq5Q9wbfPPRhxvLklywNFz9WfDtbMxDFyFS2OS?=
 =?us-ascii?Q?WWSSMLbia+zDQdvUM8xajmzof57uwC2wXecmJYMY9nScRti9ZGPBUnV7rwcn?=
 =?us-ascii?Q?mplgRYBrQVZdc2q7ADBOMQUJPRevR6MGIgrvd8nQdLZhQpA9i07qF9SBVVWs?=
 =?us-ascii?Q?Lzrxslf1Wk6OLWgx0mPdQ0DgT8AogvgWZ1E0Zm87aNSLa3DlWpOgT52W7uRn?=
 =?us-ascii?Q?R2Br4YPhgC1z4F5WPRnEyIowQVA5UYtO4I+H5lbDAyBB2cRo49cq4MzcCiaR?=
 =?us-ascii?Q?Y0/uD5rT1rgNxazEc2isTvyfmW9o3oaNy+km1c0JFFBwpBGVlCqjKj9KHUQ4?=
 =?us-ascii?Q?shLdJpXwgWt2PtijUSvyZJZ7EQ/vSNT6wgBUbFTkiSzgDtybWo8TyPpA1LNN?=
 =?us-ascii?Q?MFm1xs3iG1psprWDiaAK8sIVyb4szA5YIlv5A6/o1LdbRT6oJ6/LHcjc2mI0?=
 =?us-ascii?Q?6QcemoACPoYUbKTZd6n1YIIzqR7mbVjJkPrJDr+1d5UjUo0nSi6+vamGcKN8?=
 =?us-ascii?Q?s/zGTIlvDQtWM2DDN5ZPqaNfV69dqcCL97YYDv7kuhq1CvCl8wEHDA6JyM5j?=
 =?us-ascii?Q?1PWOFdlgXvb6NuwgDfRWfGB0Pt5NtWDFIQDC7vrbu9n7ZshwnQTwRLnQhrHx?=
 =?us-ascii?Q?S57/MZyCcHBNskYzu+39KtLogIzdHIGrsPG8Jn/nFySiR56vZnBeR9Q6kal8?=
 =?us-ascii?Q?Xo7wrJOFlqHyN89TQdI04L7d3wsXnvyqcgBKAHkGybBkLXqT4otj8CWF35MD?=
 =?us-ascii?Q?3PNz48QI8uxmgyVNALoD2xoudQMiX5o=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7201a28d-7c3a-4831-3194-08df663616ac
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:31:00.6421 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ol2YBpSJ+MqUpOeCouSH7azPwL6lnYgtg3ucs5JTDTWINnPM50elZqr1t5wRVDCe6u+S2cXjwrj4TOYBnyrS2h3/qMrqIQlaVd0Gtj+OxZY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR02MB346697
Received-SPF: pass client-ip=52.101.127.118;
 envelope-from=chao.liu@processmission.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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

On Fri, 25 Dec 2026 17:04:15 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> Move the opcode lists for vector-vector min/max operations to file
> scope for reuse by the vector-scalar forms.
> 
> AI-used-for: code
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  tcg/tcg-op-gvec.c | 44 ++++++++++++++++++++++++--------------------
>  1 file changed, 24 insertions(+), 20 deletions(-)
> 
> diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
> index 72abb0a08ecd32b40b7a9150a526ec7213fafee2..51f92d10074c2a58a4e97460e67a56d060ba4d09 100644
> --- a/tcg/tcg-op-gvec.c
> +++ b/tcg/tcg-op-gvec.c
> @@ -2488,30 +2488,31 @@ void tcg_gen_gvec_ussub(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +static const TCGOpcode vecop_list_smin[] = { INDEX_op_smin_vec, 0 };
> +
>  void tcg_gen_gvec_smin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
>                             TCGv_ptr abase, uint32_t aofs,
>                             TCGv_ptr bbase, uint32_t bofs,
>                             uint32_t oprsz, uint32_t maxsz)
>  {
> -    static const TCGOpcode vecop_list[] = { INDEX_op_smin_vec, 0 };
>      static const GVecGen3 g[4] = {
>          { .fniv = tcg_gen_smin_vec,
>            .fno = gen_helper_gvec_smin8,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smin,
>            .vece = MO_8 },
>          { .fniv = tcg_gen_smin_vec,
>            .fno = gen_helper_gvec_smin16,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smin,
>            .vece = MO_16 },
>          { .fni4 = tcg_gen_smin_i32,
>            .fniv = tcg_gen_smin_vec,
>            .fno = gen_helper_gvec_smin32,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smin,
>            .vece = MO_32 },
>          { .fni8 = tcg_gen_smin_i64,
>            .fniv = tcg_gen_smin_vec,
>            .fno = gen_helper_gvec_smin64,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smin,
>            .vece = MO_64 }
>      };
>      tcg_debug_assert(vece <= MO_64);
> @@ -2526,30 +2527,31 @@ void tcg_gen_gvec_smin(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +static const TCGOpcode vecop_list_umin[] = { INDEX_op_umin_vec, 0 };
> +
>  void tcg_gen_gvec_umin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
>                             TCGv_ptr abase, uint32_t aofs,
>                             TCGv_ptr bbase, uint32_t bofs,
>                             uint32_t oprsz, uint32_t maxsz)
>  {
> -    static const TCGOpcode vecop_list[] = { INDEX_op_umin_vec, 0 };
>      static const GVecGen3 g[4] = {
>          { .fniv = tcg_gen_umin_vec,
>            .fno = gen_helper_gvec_umin8,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umin,
>            .vece = MO_8 },
>          { .fniv = tcg_gen_umin_vec,
>            .fno = gen_helper_gvec_umin16,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umin,
>            .vece = MO_16 },
>          { .fni4 = tcg_gen_umin_i32,
>            .fniv = tcg_gen_umin_vec,
>            .fno = gen_helper_gvec_umin32,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umin,
>            .vece = MO_32 },
>          { .fni8 = tcg_gen_umin_i64,
>            .fniv = tcg_gen_umin_vec,
>            .fno = gen_helper_gvec_umin64,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umin,
>            .vece = MO_64 }
>      };
>      tcg_debug_assert(vece <= MO_64);
> @@ -2564,30 +2566,31 @@ void tcg_gen_gvec_umin(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +static const TCGOpcode vecop_list_smax[] = { INDEX_op_smax_vec, 0 };
> +
>  void tcg_gen_gvec_smax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
>                             TCGv_ptr abase, uint32_t aofs,
>                             TCGv_ptr bbase, uint32_t bofs,
>                             uint32_t oprsz, uint32_t maxsz)
>  {
> -    static const TCGOpcode vecop_list[] = { INDEX_op_smax_vec, 0 };
>      static const GVecGen3 g[4] = {
>          { .fniv = tcg_gen_smax_vec,
>            .fno = gen_helper_gvec_smax8,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smax,
>            .vece = MO_8 },
>          { .fniv = tcg_gen_smax_vec,
>            .fno = gen_helper_gvec_smax16,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smax,
>            .vece = MO_16 },
>          { .fni4 = tcg_gen_smax_i32,
>            .fniv = tcg_gen_smax_vec,
>            .fno = gen_helper_gvec_smax32,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smax,
>            .vece = MO_32 },
>          { .fni8 = tcg_gen_smax_i64,
>            .fniv = tcg_gen_smax_vec,
>            .fno = gen_helper_gvec_smax64,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_smax,
>            .vece = MO_64 }
>      };
>      tcg_debug_assert(vece <= MO_64);
> @@ -2602,30 +2605,31 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +static const TCGOpcode vecop_list_umax[] = { INDEX_op_umax_vec, 0 };
> +
>  void tcg_gen_gvec_umax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
>                             TCGv_ptr abase, uint32_t aofs,
>                             TCGv_ptr bbase, uint32_t bofs,
>                             uint32_t oprsz, uint32_t maxsz)
>  {
> -    static const TCGOpcode vecop_list[] = { INDEX_op_umax_vec, 0 };
>      static const GVecGen3 g[4] = {
>          { .fniv = tcg_gen_umax_vec,
>            .fno = gen_helper_gvec_umax8,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umax,
>            .vece = MO_8 },
>          { .fniv = tcg_gen_umax_vec,
>            .fno = gen_helper_gvec_umax16,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umax,
>            .vece = MO_16 },
>          { .fni4 = tcg_gen_umax_i32,
>            .fniv = tcg_gen_umax_vec,
>            .fno = gen_helper_gvec_umax32,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umax,
>            .vece = MO_32 },
>          { .fni8 = tcg_gen_umax_i64,
>            .fniv = tcg_gen_umax_vec,
>            .fno = gen_helper_gvec_umax64,
> -          .opt_opc = vecop_list,
> +          .opt_opc = vecop_list_umax,
>            .vece = MO_64 }
>      };
>      tcg_debug_assert(vece <= MO_64);
> 
> -- 
> 2.48.1
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

