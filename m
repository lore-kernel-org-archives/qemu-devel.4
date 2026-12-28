Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEE9606A68B
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:04:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiAOH-0003W1-C1; Mon, 28 Dec 2026 08:03:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luyemu@loongson.cn>)
 id 1xi4gE-0002Ox-5z
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 01:58:02 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <luyemu@loongson.cn>) id 1xi4gA-0000W8-QN
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 01:58:01 -0500
Received: from loongson.cn (unknown [10.20.42.40])
 by gateway (Coremail) with SMTP id _____8Cxh7VkCDJr9uEsAA--.14596S3;
 Mon, 28 Dec 2026 14:57:41 +0800 (CST)
Received: from yuno-loong.localnet (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJBxpMxjCDJreC1DAA--.42442S2;
 Mon, 28 Dec 2026 14:57:40 +0800 (CST)
From: Yemu Lu <luyemu@loongson.cn>
To: qemu-devel@nongnu.org
Cc: Bibo Mao <maobibo@loongson.cn>
Subject: Re: [PATCH v3 01/18] target/loongarch: Remove csrrd_cpuid() helper
Date: Mon, 28 Dec 2026 14:56:22 +0800
Message-ID: <g8tJJlyyTpGW0oYbRvEDCQ@loongson.cn>
In-Reply-To: <20261126071440.3293877-2-maobibo@loongson.cn>
References: <20261126071440.3293877-1-maobibo@loongson.cn>
 <20261126071440.3293877-2-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CM-TRANSID: qMiowJBxpMxjCDJreC1DAA--.42442S2
X-CM-SenderInfo: 5ox1vz3x6o00pqjv00gofq/1tbiAgEPB2sx04QCIwABsm
X-Coremail-Antispam: 1Uk129KBj93XoWxGF1fuFWruryxtF48ZFy8tFc_yoW5Xw4rpr
 W7urW7KF48G3ykA3WSgwn8Kw1UZw47Ka12qan3t34I9a13Xrn2qr40qwn29F4DJayUWF1F
 q3WFkr1vyayUX3XCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUyEb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
 6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
 Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE
 14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwI
 xGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480
 Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7
 IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k2
 6cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxV
 AFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU1CPfJUUUUU==
Received-SPF: pass client-ip=114.242.206.163; envelope-from=luyemu@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:03:49 -0500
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026=E5=B9=B411=E6=9C=8826=E6=97=A5=E6=98=9F=E6=9C=9F=E5=9B=9B =E4=B8=AD=
=E5=9B=BD=E6=A0=87=E5=87=86=E6=97=B6=E9=97=B4 15:14:23=EF=BC=8CBibo Mao wro=
te=EF=BC=9A
> CSR_CPUID is initialized to cs->cpu_index at the beginning of
> loongarch_cpu_reset_hold(), so it can be read through the generic CSR
> read path. No special helper is needed.
>=20
> HELPER(csrrd_cpuid) is problematic when the vCPU is in guest mode,
> whereas the generic path works correctly. Remove the csrrd_cpuid()
> helper.
>=20
> Signed-off-by: Bibo Mao <maobibo@loongson.cn>
> ---
>  target/loongarch/tcg/csr_helper.c                      | 10 ----------
>  target/loongarch/tcg/helper.h                          |  1 -
>  target/loongarch/tcg/insn_trans/trans_privileged.c.inc |  1 -
>  3 files changed, 12 deletions(-)
>=20
> diff --git a/target/loongarch/tcg/csr_helper.c b/target/loongarch/tcg/csr=
_helper.c
> index 7cba8035df..07b4b25fbd 100644
> --- a/target/loongarch/tcg/csr_helper.c
> +++ b/target/loongarch/tcg/csr_helper.c
> @@ -60,16 +60,6 @@ target_ulong HELPER(csrrd_pgd)(CPULoongArchState *env)
>      return v;
>  }
> =20
> -target_ulong HELPER(csrrd_cpuid)(CPULoongArchState *env)
> -{
> -    LoongArchCPU *lac =3D env_archcpu(env);
> -    CPUSysState *sys =3D env_sys(env);
> -
> -    sys->CSR_CPUID =3D CPU(lac)->cpu_index;
> -
> -    return sys->CSR_CPUID;
> -}
> -
>  target_ulong HELPER(csrrd_tval)(CPULoongArchState *env)
>  {
>      return cpu_loongarch_get_timer_ticks(env_timer(env));
> diff --git a/target/loongarch/tcg/helper.h b/target/loongarch/tcg/helper.h
> index 7ee655b027..60ebf35d1f 100644
> --- a/target/loongarch/tcg/helper.h
> +++ b/target/loongarch/tcg/helper.h
> @@ -96,7 +96,6 @@ DEF_HELPER_1(rdtime_d, i64, env)
>  #ifndef CONFIG_USER_ONLY
>  /* CSRs helper */
>  DEF_HELPER_1(csrrd_pgd, i64, env)
> -DEF_HELPER_1(csrrd_cpuid, i64, env)
>  DEF_HELPER_1(csrrd_tval, i64, env)
>  DEF_HELPER_1(csrrd_msgir, i64, env)
>  DEF_HELPER_2(csrwr_stlbps, i64, env, tl)
> diff --git a/target/loongarch/tcg/insn_trans/trans_privileged.c.inc b/tar=
get/loongarch/tcg/insn_trans/trans_privileged.c.inc
> index 6728ce5ec9..7d12e06b35 100644
> --- a/target/loongarch/tcg/insn_trans/trans_privileged.c.inc
> +++ b/target/loongarch/tcg/insn_trans/trans_privileged.c.inc
> @@ -80,7 +80,6 @@ void loongarch_csr_translate_init(void)
>      SET_CSR_FUNC(PGD,   gen_helper_csrrd_pgd, NULL);
>      SET_CSR_FUNC(PWCL,  NULL, gen_helper_csrwr_pwcl);
>      SET_CSR_FUNC(PWCH,  NULL, gen_helper_csrwr_pwch);
> -    SET_CSR_FUNC(CPUID, gen_helper_csrrd_cpuid, NULL);
>      SET_CSR_FUNC(TCFG,  NULL, gen_helper_csrwr_tcfg);
>      SET_CSR_FUNC(TVAL,  gen_helper_csrrd_tval, NULL);
>      SET_CSR_FUNC(TICLR, NULL, gen_helper_csrwr_ticlr);
>=20
Reviewed-by: Yemu Lu <luyemu@loongson.cn>

Regards
Yemu Lu



