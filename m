Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAC3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=NiBJdsS1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifkx-0008M7-JW; Tue, 29 Dec 2026 17:33:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifkm-0008Hu-QV
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:33:14 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifkk-0007S4-KE
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:33:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798583581; bh=bjfH6Ak/+8+y6fG/jzaskaO5udgMppdd9WxUi67c3nI=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=NiBJdsS1Z5hEZyUUfUlKhGDnXUZxcV6Oyl53jKdGZlbBm44QhlNd5/KWdrGX3fPD/
 rNSiNe9+End/5b7+YBkAqKWJikKM55b0BH1o0DgqPQeobgxGTRomnixotNFS+wHWFw
 /hG3f1m+1k50UT6HySZmgKORmS56IHiwCJC8jhO0=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:33:01 +0100 (CET)
X-EA-Auth: 1no/SJ/bMOl9JyXvk+hg380K0XRQhy4l6o1KGhdvmMPjP2BEdaOHFBInNL8JHY/SYMFK9fqq8m85rxQZhtbLbghasDtqzkz8
Message-ID: <1c1a2010-7748-4786-bb34-646082a0c262@mailo.com>
Date: Tue, 29 Dec 2026 23:33:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 04/56] tcg: Add more tcg_gen_gvec_*_var() variants
Content-Language: en-US
To: Anton Johansson <anjo@rev.ng>, qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 pierrick.bouvier@oss.qualcomm.com, richard.henderson@linaro.org
References: <20261229183312.27880-1-anjo@rev.ng>
 <20261229183312.27880-5-anjo@rev.ng>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261229183312.27880-5-anjo@rev.ng>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 19:32, Anton Johansson via qemu development wrote:
> These are necessary for the vector output of helper-to-tcg which needs
> to support non-env vectors in system mode.
> 
> Signed-off-by: Anton Johansson <anjo@rev.ng>
> ---
>   include/tcg/tcg-op-gvec-common.h |  47 +++++
>   tcg/tcg-op-gvec.c                | 289 ++++++++++++++++++++++---------
>   2 files changed, 255 insertions(+), 81 deletions(-)
> 
> diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
> index 6d3c2bae57..e60a6889c0 100644
> --- a/include/tcg/tcg-op-gvec-common.h
> +++ b/include/tcg/tcg-op-gvec-common.h
> @@ -277,6 +277,16 @@ void tcg_gen_gvec_3i(uint32_t dofs, uint32_t aofs, uint32_t bofs,
>   
>   /*
>    * Depending on op->write_aofs, expand
> + *     (dbase+dofs) = op(abase+aofs, bbase+bofs, cbase+cofs)
> + * or
> + *     (dbase+dofs), (abase+aofs) = op(abase+aofs, bbase+bofs, cbase+cofs)
> + */
> +void tcg_gen_gvec_4_var(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase,
> +                        uint32_t aofs, TCGv_ptr bbase, uint32_t bofs,
> +                        TCGv_ptr cbase, uint32_t cofs, uint32_t oprsz,
> +                        uint32_t maxsz, const GVecGen4 *g);

Nitpicking tcg_gen_gvec_4_var() is a new expander, not a "variant".

> +/*
> + * Similarly, expand
>    *     (env+dofs) = op(env+aofs, env+bofs, env+cofs)
>    * or
>    *     (env+dofs), (env+aofs) = op(env+aofs, env+bofs, env+cofs)
> @@ -324,6 +334,19 @@ void tcg_gen_gvec_mul_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
>                             TCGv_ptr bbase, uint32_t bofs,
>                             uint32_t oprsz, uint32_t maxsz);
>   
> +void tcg_gen_gvec_adds_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
> +                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
> +                           uint32_t oprsz, uint32_t maxsz);
> +void tcg_gen_gvec_subs_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
> +                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
> +                           uint32_t oprsz, uint32_t maxsz);
> +void tcg_gen_gvec_muls_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
> +                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
> +                           uint32_t oprsz, uint32_t maxsz);
> +void tcg_gen_gvec_addi_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
> +                           TCGv_ptr abase, uint32_t aofs, int64_t c,
> +                           uint32_t oprsz, uint32_t maxsz);

I tend to think we should add all tcg_gen_gvec_<op>[s|i|v]_var variants.

And split at least in 3 patches (op: Add/Sub, Mul, And/Or/Xor).

tcg_gen_gvec_muli_var() and tcg_gen_gvec_ori_var() are missing.

I suppose tcg_gen_gvec_subi_var() is not needed by this series
because -tcg_gen_gvec_addi_var() form is emitted by LLVM.

Also missing: tcg_gen_gvec_ands_var(), tcg_gen_gvec_ors_var()
and tcg_gen_gvec_xors_var().

Anyway current patch is correct so:
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>



