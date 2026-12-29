Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC56606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYElSUQ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hSr8bdzy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidNE-0007oL-1K; Tue, 29 Dec 2026 15:00:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xidN7-0007mF-GN
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:00:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xidN4-0005e6-MI
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:00:37 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTJakW62583986
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 20:00:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mdxtcarNfDmVwFTNLGx9hR7KxuUjMu74CKNNqNrC85s=; b=hYElSUQ7qxfGF9JN
 153zws57Xj6weDUpBlT3SN8Q27zhJM0VlH81Klplp0PACw5nLA9CfsVqGPxFXWV/
 Gf4Bo+fW3J9lqQW0q7PsZ8+Hvrmjjggb0hfYjwfXBW+UKqASehY9VsdzP9IooPE+
 QBl9PnRjZlfbcf0fQlAkhZ+4FxXE76FiA2SA8wfvCglyu1jx42Yr52c0xb9CGa6r
 XiEi6hfSnJp8kUuc9KsmLHYPHbg3q8oY7J43kTAPilW2HYUww1OHP9zFOWkLrbDX
 PUccW+K3tDsyKLBztXttbm2igRmqyqAslxqYd7UbfJ6V/a/90Zq3Y3RP4jh7iAsZ
 tH3zzg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstv0fp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 20:00:32 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9264e1e1959so99571376d6.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 12:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798574432; x=1799179232; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mdxtcarNfDmVwFTNLGx9hR7KxuUjMu74CKNNqNrC85s=;
 b=hSr8bdzyX2p4OSjfnsOq9iWIUV/3h7351gAHtZrpTKyG0VPN2zvy7xqjM5BXTzfbL0
 R4yAnII9dPZ7B+az6AJ9CsknExmSEGqCPqPwI8x1VcXF51BIs88jQV0lKp8NVwTws04E
 V8I9DBWInpThy33FX6JxAQwQeeVC/eawCqgsOkXWWo0Iih0k6C5S7oKF9I0frrEiE5Kk
 PDuEhtUzSu2jiA1Ob9dbWXO90WjtH47B0nekyc+ytfsL0YvpWr6nwG1stzqlMGrYgtPQ
 hbzUtXtTRD/W3gtmNoQvMdk3znsBVO8dG2Sg8iSYK8S5lAXFj8sfqBK9Iat/R01e/eTz
 5GYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574432; x=1799179232;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mdxtcarNfDmVwFTNLGx9hR7KxuUjMu74CKNNqNrC85s=;
 b=pM8bwFWwOZVuki4UayQwCDH5l5HAJz7o01ECTh6lV2qN3md4HxZ7/LGD0t5Z15tgGr
 l3BccMeOdRwVzqNrNuBUPmQ+kc9cko8jqedb2zOn+JjLhJi5orFaiyybKrrZM19UQ0WS
 Mra/17qhCk5P2V23usZdokuOmFyrZI7HuB/FjttQpX6EXmZ9cWWBpErOYyFNYGJyb1Is
 A3sGHMgpp6CQZvVpnCkXX6r+y7O9PN5r9B1OxJT2VbzGaq4lf39bTuDyF3MzdWkIaBAt
 zcBVsauwamgpV+Z/ddMHPql+CmyVs8yWeKtNdYL0NVsL2s5VdgPebZrsIUi2qSPJJ3gL
 X5AA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOmiq0zq95rNO/k+xJHZta4DI7x0/tDu3H9MGH7djZVV4AgukIjPP3O681oQ6OmHs4vrHlt4Vu+rQc@nongnu.org
X-Gm-Message-State: AB4q+uEeGI4CsVz/mxEdLMsJErBk3kTBPb/E0YEOdnv9kAA7umC+wNQJ
 UeVMvn7xZOs+XsMyWi+jYzphUzDHKyWxeY0kQ2KsRtq5XtQTUcIOUBjCuO6LQLFQ4pPq6rQc1gw
 1swx/VZXxZ0SyzI+Tid7TvxZVZr34vhwslRqkEY9wnTkSAoDpm6m71NApIQ==
X-Gm-Gg: AZFdTZdkZIGZ2iEmhrx+FTNs4wbeHkO5I/XlX5Ozu+6hq0x3fGlWiTW5FDdzAai3ooA
 dUS2Dn7DFJpneFQCe2muUSeKJ1k0osaP24AQVi3iIPKo63xAb0W1oRsnmn3Ak058NjcRYjx7PE7
 FDrG5W6YhO5M0GA8uZosFz4Kf/nOV2JHgielXQ6HHtERqa/bR0DTybR5KtqcZbVnFTcn4gijw8B
 WpXIzd1fXbknGe5vlF5JK7O3ASGZNTJPorQAIaFbN/TA9c3ZASChhcJSYM30VFbLTw0OLKB/6J1
 /ncLzrwWGGzBcpSIeQV0MMvREIzbbGUGNti2iei3gAFABPr5zG3+/MT1w2Ld3RNcTiPu7aHN+Wx
 9/RwWRB+Z3kr0goRre40Xansd8GaB+r1vNdWSd1TT67hKpvvdPyzx8/L8hpAwd0Bc4wurdLWvlW
 epjdnoyBviuCOk10U0q+m2
X-Received: by 2002:a05:6214:1250:b0:917:bfa7:2598 with SMTP id
 6a1803df08f44-9249fc66c9amr419050986d6.18.1798574431568; 
 Tue, 29 Dec 2026 12:00:31 -0800 (PST)
X-Received: by 2002:a05:6214:1250:b0:917:bfa7:2598 with SMTP id
 6a1803df08f44-9249fc66c9amr419049986d6.18.1798574430848; 
 Tue, 29 Dec 2026 12:00:30 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246edc5b2bsm263246536d6.3.2026.12.29.12.00.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 12:00:30 -0800 (PST)
Message-ID: <b0c64c1a-fcbf-45a2-8059-649fd583dab6@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 17:00:27 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] target/riscv: fix mstatus.FS dirty tracking across
 chained TBs
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Max Chou <max.chou@sifive.com>
References: <20261225-test-riscv-fs-tb-flags-v1-1-716a59b0267a@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261225-test-riscv-fs-tb-flags-v1-1-716a59b0267a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OSBTYWx0ZWRfX11YtRvggjwvj
 xn4w9wdN32hwi9Ms8KjwR6hWZJFB3RGpH7fscpTBS42qkM+9AswBIslBrYStDj9/AlfTjMHhYya
 HnaeWyfnkXsY6cSVbwQvNnZYRoBcjY8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OSBTYWx0ZWRfX+qYefdIqhB2W
 Oc7/9rfRA5N0QsFQ9+eks3fHPMRPfRW9fl9P856gC1I9vbKFh9Ywk3K8dS46HMU1hI1cRHPIYK4
 aPEs/fB5+Q3FcXNBuH9YsD0h45yk5rcgzCbsNVaiCAnO0/6Q9HHEAS/skSEyFeSuKjPGLDQGdH6
 8myvM8mqYNlx6Z8Bhd/FONybJWBYZxXkqu2MJV8AwVYa95xRSfYzZS2qyjp6pwtw+F3wQsDU9Dw
 KNVF6nKINWEJKmRVHOpKmdjQH6NPeN3IZemHQt5wOxaSHnXGAfYPxXA5lvqSPyGxOvzTcpXvMRl
 TqprmnFXXjGA3rdy4I7V8I/VXlJwO2POkaJCvpdIW3E6O+2bto+zZ34GHjZQ1OGv82cArwYl29S
 XlCAhavNbIWzFSF65VfzzTd6ZFAnAfGkRZpHZnDTEbNopXFrixEhkSag+3k0OVHnv54lz1a1ho/
 AIZ3KEDWNoebS+Rcy4g==
X-Proofpoint-ORIG-GUID: pV--To7HKGX2clTVOusEoaAyg9HIFfj2
X-Proofpoint-GUID: pV--To7HKGX2clTVOusEoaAyg9HIFfj2
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b341160 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=GF_k-Ck5usOFIGSh8r0A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290079
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/2026 12:29 AM, WX Chen wrote:
> The mstatus.FS field is part of the TB lookup key. FS can change
> during TB execution in several ways:
> 
>    1. Unconditional dirtying on floating-point register writes.
>    2. Conditional dirtying when new floating-point exception flags
>       are set.
> 
> When a TB contains an instruction that conditionally dirties FS
> and ends with a direct jump, such as JAL, the same exit slot may
> be reached with different FS values across executions.
> 
> For example, run the following code twice. On each run, start TB_A
> with FS = Clean, fflags = 0, ft1 = +0.0 and a0 = 0x3f800000.
> 
>      TB_A:
>          flt.s   t0, ft0, ft1        # may set FS to Dirty
>          j       TB_B                # direct chaining to TB_B
> 
>      TB_B:
>          fmv.w.x ft2, a0
>          csrr    t1, mstatus
> 
> On the first run, ft0 holds a quiet NaN. FLT.S sets NV, making FS
> Dirty. TB_A's exit slot is linked to a translation of TB_B that
> assumes FS is Dirty.
> 
> On the second run, ft0 holds +0.0. FLT.S sets no new flags, so FS
> remains Clean. The direct link reuses the same translation of TB_B
> without rechecking FS.
> 
> This is okay when TB_B assumes that FS is Clean, because in this case,
> mark_fs_dirty() will emit code to set FS to Dirty. The problem is that
> when TB_B assumes that FS is Dirty, mark_fs_dirty() will simply be a
> no-op. As a result, if FS is actually Clean on entry to TB_B, it will
> remain Clean even after FMV.W.X modifies ft2, potentially leading to the
> loss of floating-point state during a context switch.
> 
> Fix this by replacing the FS field in the TB lookup key with a single
> FS_ENABLED bit. This way, runtime changes to FS from Initial or Clean
> to Dirty no longer affect the TB lookup key.
> 
> In system emulation with the F extension, the first call to
> mark_fs_dirty() in each TB now emits code to set FS to Dirty, even
> if FS is already Dirty on entry. Subsequent calls within the same
> TB remain no-ops.
> 
> In system emulation tests, SQLite ran faster and required
> fewer TB translations. However, regressions were also observed. The
> regression was more pronounced in tight loops like the one below:
> 
>      loop:
>          fmv.w.x ft0, a0
>          addi    t0, t0, -1
>          bnez    t0, loop
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Please add a:

Fixes: 055b0d88ee ("target/riscv: Set mstatus.FS dirty when scalar FP raises exceptions")


The patch LGTM:


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


But it would be nice to hear if Max has comments/reservations about it.  Max,
feel free to chime in.


Thanks,
Daniel


> SQLite 3.45.1 (RV64GCV)
>    speedtest1 is a benchmark suite in the official SQLite source tree.
>    speedtest1 --memdb --testset main --size N --verify
>    Host: AMD Ryzen AI 9 H 365, pinned to CPU 3
>    Guest: RV64 Linux 6.11.9, TCG, 1 vCPU, 1 GiB, fresh boot per run
> 
>    Size   Base median (ms)   Patched median (ms)                      %
>       1              493.8                 425.5                -13.83%
>       5             1368.4                1294.8                 -5.38%
>      10             2526.9                2408.3                 -4.69%
>      25             6246.5                6070.8                 -2.81%
>      50            13183.6               13083.5                 -0.76%
>     100            28392.2               27809.8                 -2.05%
> 
> NAS Parallel Benchmarks 3.0 (OpenMP C port, 1 thread)
> 
>    Test   Base median (ms)   Patched median (ms)                      %
>    IS.S               87.1                  85.0                 -2.41%
>    CG.W             1660.4                1691.7                 +1.89%
>    LU.S              291.9                 296.8                 +1.68%
>    FT.S              797.2                 809.5                 +1.54%
>    SP.S              423.3                 427.0                 +0.87%
>    MG.S               75.2                  75.3                 +0.13%
>    EP.S             5477.8                5498.6                 +0.38%
>    BT.S              807.1                 811.2                 +0.51%
> 
> The tight loop shown above and its variants (RV64 bare metal)
>    FS initially Dirty, 100 million iterations, medians of 12 pairs
> 
>    FMV.W.X per iteration   Base (ms)   Patched (ms)        %
>                        1       61.84          80.25  +29.77%
>                        4       80.30          86.02   +7.12%
>                       16      229.11         236.56   +3.25%
> ---
>   target/riscv/cpu.h           |  2 +-
>   target/riscv/tcg/tcg-cpu.c   | 24 +++++++++++++++++-------
>   target/riscv/tcg/translate.c |  3 ++-
>   3 files changed, 20 insertions(+), 9 deletions(-)
> 
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index d0e2a6584d90bfcef35907b92b3ea477e176e8be..b1d67b7961fdba85b163fad582b3a6148ff74c5a 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -754,7 +754,7 @@ void cpu_set_exception_base(int vp_index, uint64_t address);
>   #endif
>   
>   FIELD(TB_FLAGS, MEM_IDX, 0, 3)
> -FIELD(TB_FLAGS, FS, 3, 2)
> +FIELD(TB_FLAGS, FS_ENABLED, 3, 1)
>   /* Vector flags */
>   FIELD(TB_FLAGS, VS, 5, 2)
>   FIELD(TB_FLAGS, LMUL, 7, 3)
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 5834ec1524f1616a8b18a4ce87a46441f8d9a815..93ec9316e956aa6a79dd3a1ca20eaa126eb23f1a 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -103,7 +103,8 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>   {
>       CPURISCVState *env = cpu_env(cs);
>       RISCVCPU *cpu = env_archcpu(env);
> -    RISCVExtStatus fs, vs;
> +    RISCVExtStatus vs;
> +    bool fs_enabled;
>       uint32_t flags = 0;
>       uint64_t ext_flags = 0;
>       bool pm_signext = riscv_cpu_virt_mem_enabled(env, false);
> @@ -156,13 +157,12 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>       }
>   
>   #ifdef CONFIG_USER_ONLY
> -    fs = EXT_STATUS_DIRTY;
> +    fs_enabled = true;
>       vs = EXT_STATUS_DIRTY;
>   #else
>       flags = FIELD_DP32(flags, TB_FLAGS, PRIV, env->priv);
>   
>       flags |= riscv_env_mmu_index(env, 0);
> -    fs = get_field(env->mstatus, MSTATUS_FS);
>       vs = get_field(env->mstatus, MSTATUS_VS);
>   
>       if (env->virt_enabled) {
> @@ -171,14 +171,24 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>            * Merge DISABLED and !DIRTY states using MIN.
>            * We will set both fields when dirtying.
>            */
> -        fs = MIN(fs, get_field(env->mstatus_hs, MSTATUS_FS));
>           vs = MIN(vs, get_field(env->mstatus_hs, MSTATUS_VS));
>       }
>   
>       /* With Zfinx, floating point is enabled/disabled by Smstateen. */
>       if (!riscv_has_ext(env, RVF)) {
> -        fs = (smstateen_acc_ok(env, 0, SMSTATEEN0_FCSR) == RISCV_EXCP_NONE)
> -             ? EXT_STATUS_DIRTY : EXT_STATUS_DISABLED;
> +        fs_enabled =
> +            (smstateen_acc_ok(env, 0, SMSTATEEN0_FCSR) == RISCV_EXCP_NONE);
> +    } else {
> +        /*
> +         * Only track whether FS is enabled (non-Off), not whether it is
> +         * already Dirty.  Instructions that raise FP exceptions can
> +         * conditionally dirty FS at runtime via riscv_cpu_check_fflags(),
> +         * so assuming FS == Dirty across direct TB chaining is unsound.
> +         */
> +        fs_enabled = (env->mstatus & MSTATUS_FS) != 0;
> +        if (env->virt_enabled) {
> +            fs_enabled &= (env->mstatus_hs & MSTATUS_FS) != 0;
> +        }
>       }
>   
>       if ((cpu->cfg.debug || cpu->cfg.ext_sdtrig)
> @@ -187,7 +197,7 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>       }
>   #endif
>   
> -    flags = FIELD_DP32(flags, TB_FLAGS, FS, fs);
> +    flags = FIELD_DP32(flags, TB_FLAGS, FS_ENABLED, fs_enabled);
>       flags = FIELD_DP32(flags, TB_FLAGS, VS, vs);
>       flags = FIELD_DP32(flags, TB_FLAGS, XL, env->xl);
>       flags = FIELD_DP32(flags, TB_FLAGS, AXL, cpu_address_xl(env));
> diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
> index fdf9c39bef64e717c42f6b4723ddb85a6125432e..1b0a665f58f1da846f740ed11bf3ea6e68552033 100644
> --- a/target/riscv/tcg/translate.c
> +++ b/target/riscv/tcg/translate.c
> @@ -1331,7 +1331,8 @@ static void riscv_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
>       ctx->pc_save = ctx->base.pc_first;
>       ctx->priv = FIELD_EX32(tb_flags, TB_FLAGS, PRIV);
>       ctx->mem_idx = FIELD_EX32(tb_flags, TB_FLAGS, MEM_IDX);
> -    ctx->mstatus_fs = FIELD_EX32(tb_flags, TB_FLAGS, FS);
> +    ctx->mstatus_fs = FIELD_EX32(tb_flags, TB_FLAGS, FS_ENABLED)
> +                      ? EXT_STATUS_INITIAL : EXT_STATUS_DISABLED;
>       ctx->mstatus_vs = FIELD_EX32(tb_flags, TB_FLAGS, VS);
>       ctx->priv_ver = env->priv_ver;
>       ctx->virt_enabled = FIELD_EX32(tb_flags, TB_FLAGS, VIRT_ENABLED);
> 
> ---
> base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
> change-id: 20261225-test-riscv-fs-tb-flags-f883693ac466
> 
> Best regards,


