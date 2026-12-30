Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD937606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=WnLWb1SP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximIo-0001lv-AA; Wed, 30 Dec 2026 00:32:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximIl-0001kb-N8; Wed, 30 Dec 2026 00:32:43 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1ximIj-000824-3B; Wed, 30 Dec 2026 00:32:43 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=swUbHsBufLtbkLvkf7FiHT18aIo9SUf6RiO+pIOL88WteOPCkRxZsnXAxIaNUaJd5TX8Am8FifxTUE9bEGJwX6AeHmGs3A+ZK8G0POZCR2WNYFKjGLwEJep21R7Jg/BtdLPZ/bCu8e78as2rQDD0L/Q0HKSzLS5HqbspbSVbUB4DLeXqkiTbDrK4qEFlyhCFyXynA0UEmGMKXEOsGMBecfBTOgsxYxUliu242di4KK/bfEs3eFN9awJtFCR6oQPwSWaiz/Q2b49q6UIze4obB082BApu+aORUCjZOh5lJuGDdvCeLSJKs2DjOyLuQFS/pb9f9wcVnzb85d+5vSKmXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=omsMhemzlMHUVCU3Kqhmff+LQN4f+cjKDO2iObMwzUE=;
 b=EfKcTSGCDyujdRUGYDHCsM60O4Ay1HZOoT86zYDP4D0JC106MJiM8DSrgiXnH95HRiBT4X5c9v8wx6ynRGmNgVVsYlL0zlA7hGvONZOdcxjG6fjO6T+HIHHp+WQ8YP+quPfeWeIJ8Kx3YSo6wQtz4igM84CHaiXVJSYOn+YqWOCH8xqDfRrQXZWUXUFAiYKW18C1lAsZab3BBdJgYogFnGJf1zti49H16euNigt2crcYpt/9GooctjRu8zr0NY2qryMGZ94i/YlqgRb385Aka40t+iQEeRfSoiYuADsk+smI1T0kwxAtBrc+lZAsbCb8a3aT4Zanb3DSP5Ws6YlTSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=omsMhemzlMHUVCU3Kqhmff+LQN4f+cjKDO2iObMwzUE=;
 b=WnLWb1SP+bJl+GIobQYJieeFG7fjEXbkBJUdenThtn+WqYobakIAVECy/cJsiZY+q9A9q7KgnueJTWr2Ep8kpISBv0ITnP2KSNdwcflxzu4BSFX2YKll869F/1fZia6u9dfNAz1lNjhVe7NSSPACjKDLVHBrrgPqcBjBz1XYFJbfY4DTM8IvDgIVPfqYCeOmzpsd8RAZ/odEGJM2uNliMFGPtAInSdOpxrsGjNDUaj98XG4kNAYaf71xNR8BPpTHyDZF7pa9PyB7uc/x3tsEjJ3kfQtFnisBPglr51pXem2oougUKZ6zele8VBw4TurppcQZaislIg4Fky3IZF+Icw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by TY0PR02MB7106.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:32:32 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:32:32 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH 3/4] tcg: introduce signed and unsigned vector-scalar max
 operations in gvec
Date: Wed, 30 Dec 2026 13:32:14 +0800
Message-ID: <20261230053215.30952-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-3-55a147ed3dd2@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0271.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::6) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|TY0PR02MB7106:EE_
X-MS-PublicTrafficType: Email
client-request-id: 72914c31-8aeb-4807-9928-37e9391a0e43
request-id: 2f5fa360-2227-40a8-b740-08df66364d0e
X-MS-Office365-Filtering-Correlation-Id: 2f5fa360-2227-40a8-b740-08df66364d0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|7416014|366016|23010399003|1800799024|56012099006|261009223027099003|261009221227099003|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 20goUk4puGAB6tg9DGG8K58H3YnsCcdTgl6oUiGepFR2PG3kwxPwtLwHfyPAgVZK6qNNjzQ077YW35gigKfGAOw8dEkc5wazzl46Y/5kN3qGkpoMrjolKs9qLHWEAh2iHkU8Mw7nfMfoIhj4NJ6HOOv6BNLyOqIho7jj8Vxlwyw5WNrTJrX7mDNWEIUJqAYsXN2lxc+tvYENU3tS+qXfstsdWKgs2mzO2owMKK7XYSg+f8gsBLqFMDejHkd68kmMufaeU5VwSMOYQ35zb1vKDH3sVXii+c76UdOcPBRrcD3WSv06iZV2EbHNpunD+MFBWKOAE0TPnYsRnIcwnHMbNcXnA2Y8qJgm8FEyPHA1VOIEXdBGOkuOzmPW5Gr9YewpzJx2uqzVzP0upLHAyKha4iARlbxaPIyX3otFizmL4SOarOfXPMnAPNEH10SrjIWrtxpyfQ5M4x3LmEUJI9awYka1M9Dm3MWKbZ7/FhnXj0QDe588VOkau2eGNB682aueul141XxgcdmTk1uCWO9YV21zF3m2YXQx3awIegX57VqKr62IhXxkLFymy0WaU7tbKE7OPjRvOMBE5EU492twraUlMcbeVqETPzafd63ohfasMV8ABibdogbPd17ZW5UCBTH5vBqcggwY3mzhztdL3GUcL2Do+2PejgrIWJOI8Ps=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ygNImovuRlUUHkgAXclxkPeDKQ1OwAJ/4Woy1PVId3SNxboH4D6G+wuHYdUN?=
 =?us-ascii?Q?FdLAOITDmzJ1HdMCqKr6eRlEahLL7bsNVK9EMq3jtOGKP16lY+J2nmvjBUFw?=
 =?us-ascii?Q?SBVQ7ullibYzFuXwLjuyLSM+qk5Q3wdDf7bSrErs1HdUkq5Yp/DtnrdxiUVC?=
 =?us-ascii?Q?ZzQQOnJNwbxfDhsO9AYgkrLDQxr9sgwFw+p5FgYADYLsaM9Trv53yQow/idx?=
 =?us-ascii?Q?f2jBITzeDq7MsLLPJS7aPHT8ob7h0bw1HwHfdDAw2BkhxR31UzL1Xa34Q7V0?=
 =?us-ascii?Q?hYlJQfOqcaJGqZx0gS0kgXgUWLq8QiCn6hFCT//n9jO4B6SOs4ZHJuedL73P?=
 =?us-ascii?Q?AwzjGj3eGm8qydJc3lEMCg8eI4CvMaMwjZLpa4ibOHRo6pxDo8q1GtDl0WS+?=
 =?us-ascii?Q?0b/eGa25jLkQvYdSgGpgrdOQNpPItLaRKsTXHRtxZRY5af6Ue8IuDXgCyc0F?=
 =?us-ascii?Q?YhUgj4Vwoglt+i3/A3gNSICqHftGxWEUMZoiudrNCXgi3qBrFSP9z2LhOAxd?=
 =?us-ascii?Q?DWQk88PaMcgxeUzbVeZfnUhRVn3k8LvulKZLsMtdcPehToEjG4jmT/SlfFUU?=
 =?us-ascii?Q?aXxrqwZT+lpEy0b35zfaJ5n1UG6jF+3wPUwaAcucsDrtIj5dO/678ohg9xzF?=
 =?us-ascii?Q?QoXDFU6T2F35ZXXf3jxQ2x4StSrE5dx/varsi6B3M///imRlW41CvWqtNNaa?=
 =?us-ascii?Q?H6LvjrabKsZkcF0wFSdX9ZVh/HV1xsgRLdZmwTZjKlQDEYkI+9glYJxTg/aK?=
 =?us-ascii?Q?+Zb0YmlbIBdlmW25c5aD4jaIx1MYBC6JFRe0myc8CShMr3ZmHb6F7UJgFoWw?=
 =?us-ascii?Q?noV4tkiA9Ba7MCkU6JpAZHUw5jlHzZr2r07FDp3ZBt78ZR1YjRfoNQ5kJxth?=
 =?us-ascii?Q?TAD6ZBSKwhB31crprRJYoKHUd7rGC+ws2m8YrxmQRpR42vNVdkTIUB+b4gKI?=
 =?us-ascii?Q?+9QrE+iy88AkRndWns0d+t8TE4FQol/BYNVwZsTUk+IR+J0p0HdN96TbsEKj?=
 =?us-ascii?Q?pO55XXHrFJ7+2p0fxuEPsGkzoO+RZYFWnFu2WMK5owR6fz1OFwBVmi9rzFNY?=
 =?us-ascii?Q?mn3gJ2sNOgpemOzhwwP1XTomniCq0AyiT8i7lmGfms9RVpVtk/eqbTQHQQeH?=
 =?us-ascii?Q?E+rZ1A42Xddn7TJrlsi+a5aPnzV6dqxAl6EZ1UWPrGA0DSOLteE4VpYkas53?=
 =?us-ascii?Q?QGmXB0fZgcuYDsHLMOyLwRLSWvJY5dVKgJ2GtNAlqw1oV8yjVim9/BbQ3Fgk?=
 =?us-ascii?Q?5BHW+UWNgu6rM1A33d3p5DpqGM0HrCqLZ68Y9/U57yfWpBWeO3sdxz/GuRF4?=
 =?us-ascii?Q?3mNK0KB/LYFgzMm1AdvCYksLAddgRykrHJ/P37L8D/waZxdr+YpX0IyCga1t?=
 =?us-ascii?Q?ThTYN0+0sDAqVcGy00BKGwcVu9OPPEni3ioc2fX+B/LIRmgGA1EagGkiLxVy?=
 =?us-ascii?Q?4TreS7ComEykapS/rOXoVfIMVDR/AomY1+d6tw7oX2h/vH0aNfaBFF1ztMz7?=
 =?us-ascii?Q?5jZaSuMvoXIYxynSpHE/RAHq3uECnoKNwB3FB3hG87dG8JCQHJFf5xbi7WKV?=
 =?us-ascii?Q?kq7GlrOvehVUq7i1t5BJpQ8ghYIL02azCvqSUK51voQle0/i1PcZWvqdJf6h?=
 =?us-ascii?Q?lCnRZtaRmW7VfL/UZOi/2FQo4dtt2WFBYt6ABBAyJ65BB5SROJydKy+AW1mC?=
 =?us-ascii?Q?w2qjo3BbhF52WMwG0HwdGWahD27A35zVsqyoZsU1J++JcCMu2B9reqnKWMuF?=
 =?us-ascii?Q?olUDujPUa8tywHNqU9uOkt3yyYAiT6g=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f5fa360-2227-40a8-b740-08df66364d0e
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:32:31.8940 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m/XjSbpXjfY9Wg07BDOmIdwDUvh/YsOQ9qCn2mhUcZDaa/nQ4wiE8YcT46ea1pbwYy0AmWkXamizLO1wKhDtJF52b+/Iy9xTs6t2bcvjZyA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR02MB7106
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=chao.liu@processmission.com;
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026 17:04:17 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> Introduce signed and unsigned vector-scalar max operations in the
> common gvec layer.
> 
> Other targets could reuse these operations for instructions with
> immediate operands, such as Arm SVE SMAX and UMAX or LoongArch LSX
> VMAXI and LASX XVMAXI. As in tcg_gen_gvec_addi(), a wrapper could
> pass tcg_constant_i64(imm) as the scalar operand.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  accel/tcg/tcg-runtime-gvec.c     | 10 ++++++
>  accel/tcg/tcg-runtime.h          | 10 ++++++
>  include/tcg/tcg-op-gvec-common.h |  4 +++
>  tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 98 insertions(+)
> 
> diff --git a/accel/tcg/tcg-runtime-gvec.c b/accel/tcg/tcg-runtime-gvec.c
> index 3857707e7c9f592971a4fa58413e48d4b2b225e0..45446bf977661a0f4c217189457e4b11134200a8 100644
> --- a/accel/tcg/tcg-runtime-gvec.c
> +++ b/accel/tcg/tcg-runtime-gvec.c
> @@ -1565,6 +1565,16 @@ DO_MINMAXS(gvec_umins16, uint16_t, MIN)
>  DO_MINMAXS(gvec_umins32, uint32_t, MIN)
>  DO_MINMAXS(gvec_umins64, uint64_t, MIN)
>  
> +DO_MINMAXS(gvec_smaxs8,  int8_t,   MAX)
> +DO_MINMAXS(gvec_smaxs16, int16_t,  MAX)
> +DO_MINMAXS(gvec_smaxs32, int32_t,  MAX)
> +DO_MINMAXS(gvec_smaxs64, int64_t,  MAX)
> +
> +DO_MINMAXS(gvec_umaxs8,  uint8_t,  MAX)
> +DO_MINMAXS(gvec_umaxs16, uint16_t, MAX)
> +DO_MINMAXS(gvec_umaxs32, uint32_t, MAX)
> +DO_MINMAXS(gvec_umaxs64, uint64_t, MAX)
> +
>  #undef DO_MINMAXS
>  
>  void HELPER(gvec_bitsel)(void *d, void *a, void *b, void *c, uint32_t desc)
> diff --git a/accel/tcg/tcg-runtime.h b/accel/tcg/tcg-runtime.h
> index f4e248eb7097c926ac6944649569ca92ffffcd61..04de0096d2a7c55ebcdce2578c0ef2e6bad4f7a2 100644
> --- a/accel/tcg/tcg-runtime.h
> +++ b/accel/tcg/tcg-runtime.h
> @@ -181,11 +181,21 @@ DEF_HELPER_FLAGS_4(gvec_smins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
>  DEF_HELPER_FLAGS_4(gvec_smins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
>  DEF_HELPER_FLAGS_4(gvec_smins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
>  
> +DEF_HELPER_FLAGS_4(gvec_smaxs8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_smaxs16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_smaxs32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_smaxs64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +
>  DEF_HELPER_FLAGS_4(gvec_umins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
>  DEF_HELPER_FLAGS_4(gvec_umins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
>  DEF_HELPER_FLAGS_4(gvec_umins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
>  DEF_HELPER_FLAGS_4(gvec_umins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
>  
> +DEF_HELPER_FLAGS_4(gvec_umaxs8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_umaxs16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_umaxs32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +DEF_HELPER_FLAGS_4(gvec_umaxs64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
> +
>  DEF_HELPER_FLAGS_3(gvec_neg8, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
>  DEF_HELPER_FLAGS_3(gvec_neg16, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
>  DEF_HELPER_FLAGS_3(gvec_neg32, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
> diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
> index 901ad439eb1d8a8d227eb92fd6f0eacb504c974c..c0b7bf30669ac6e2d2283f9dfdf8ce7adb21972c 100644
> --- a/include/tcg/tcg-op-gvec-common.h
> +++ b/include/tcg/tcg-op-gvec-common.h
> @@ -401,6 +401,10 @@ void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
>                          TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
>  void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
>                          TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
> +void tcg_gen_gvec_smaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
> +void tcg_gen_gvec_umaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
>  
>  void tcg_gen_gvec_and_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
>                            TCGv_ptr abase, uint32_t aofs,
> diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
> index 3a9c43c1b2d26a113aa3cd6e5f9fd83c7bd5f159..f1d796608b761c870e482ace74549ce6d9420271 100644
> --- a/tcg/tcg-op-gvec.c
> +++ b/tcg/tcg-op-gvec.c
> @@ -2679,6 +2679,43 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +void tcg_gen_gvec_smaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const GVecGen2s op[4] = {
> +        {
> +            .fniv = tcg_gen_smax_vec,
> +            .fno = gen_helper_gvec_smaxs8,
> +            .opt_opc = vecop_list_smax,
> +            .vece = MO_8,
> +        },
> +        {
> +            .fniv = tcg_gen_smax_vec,
> +            .fno = gen_helper_gvec_smaxs16,
> +            .opt_opc = vecop_list_smax,
> +            .vece = MO_16,
> +        },
> +        {
> +            .fni4 = tcg_gen_smax_i32,
> +            .fniv = tcg_gen_smax_vec,
> +            .fno = gen_helper_gvec_smaxs32,
> +            .opt_opc = vecop_list_smax,
> +            .vece = MO_32,
> +        },
> +        {
> +            .fni8 = tcg_gen_smax_i64,
> +            .fniv = tcg_gen_smax_vec,
> +            .fno = gen_helper_gvec_smaxs64,
> +            .opt_opc = vecop_list_smax,
> +            .prefer_i64 = true,
> +            .vece = MO_64,
> +        },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
> +}
> +
>  static const TCGOpcode vecop_list_umax[] = { INDEX_op_umax_vec, 0 };
>  
>  void tcg_gen_gvec_umax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
> @@ -2718,6 +2755,43 @@ void tcg_gen_gvec_umax(unsigned vece, uint32_t dofs, uint32_t aofs,
>                            tcg_env, bofs, oprsz, maxsz);
>  }
>  
> +void tcg_gen_gvec_umaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
> +                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const GVecGen2s op[4] = {
> +        {
> +            .fniv = tcg_gen_umax_vec,
> +            .fno = gen_helper_gvec_umaxs8,
> +            .opt_opc = vecop_list_umax,
> +            .vece = MO_8,
> +        },
> +        {
> +            .fniv = tcg_gen_umax_vec,
> +            .fno = gen_helper_gvec_umaxs16,
> +            .opt_opc = vecop_list_umax,
> +            .vece = MO_16,
> +        },
> +        {
> +            .fni4 = tcg_gen_umax_i32,
> +            .fniv = tcg_gen_umax_vec,
> +            .fno = gen_helper_gvec_umaxs32,
> +            .opt_opc = vecop_list_umax,
> +            .vece = MO_32,
> +        },
> +        {
> +            .fni8 = tcg_gen_umax_i64,
> +            .fniv = tcg_gen_umax_vec,
> +            .fno = gen_helper_gvec_umaxs64,
> +            .opt_opc = vecop_list_umax,
> +            .prefer_i64 = true,
> +            .vece = MO_64,
> +        },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
> +}
> +
>  /* Perform a vector negation using normal negation and a mask.
>     Compare gen_subv_mask above.  */
>  static void gen_negv_mask(TCGv_i64 d, TCGv_i64 b, TCGv_i64 m)
> 
> -- 
> 2.48.1
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

