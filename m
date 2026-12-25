Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC586606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 14:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=UOQeqrQR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh669-0007jq-3E; Fri, 25 Dec 2026 09:16:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xh665-0007jR-68
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 09:16:41 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xh661-00088w-TM
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 09:16:40 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f76f7542edso25778225ad.1
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 06:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1798208193; x=1798812993; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Iog/w2Sy8YGa3j4CoAUca3vo0lULRoPz0DoFr+w2L6Q=;
 b=UOQeqrQRWbhb41VvO63vOb84cDRvGhFxbMlpGOlVvdbKJYK4oWzNbvQfdh8uy8jpmH
 2Eq3wrKIKdy8ChV6XQMi38PNvcxzqGpqcTktK2ZuHE3kcuqsiiQac1czRzy56DeC7uHM
 tHajUnx33mawhR0v3bCvBnRLnlwwerPLliCLx8bF9v250KP/aYhW/DD9pWeRkKetmoAg
 h7PohQvx+2a1KL9Az42ycfAYoWXGOoMeYswmeP6iV5sWyuETYyY76h4jZe4duo2IEnKP
 4rwBht5v/0lcmxKv915aSjcMQi3WR6zZBVgXB4/EVUAibkXQT54y0UGtJzy12yq3bw9p
 GYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798208193; x=1798812993;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Iog/w2Sy8YGa3j4CoAUca3vo0lULRoPz0DoFr+w2L6Q=;
 b=yWCTZDl3yJx5uX6YpzSd/ZkXY0rGEE5t/yUU/mEGgCo2nzvlPsHetghag5sAwGEhp8
 hk2koExaBjcp+49VB2DV+AJjGGK/BqwzDYD/84lFfJb9rdD1g6KSdeltLHltVIKOjrnt
 O6KvL+MkkQlMIny+6arr2Zc1xkeCrnwKpFhhmh/U4KU400f7Y4ug7CCO9/RpajD3JZAR
 5DEea5pzSDEWP429+5PypseyQJGTwWeeNEVrzihjm64WTeuOWGyu1qKsNS206XrY4zSz
 HXAPDXK9Pti5qTFPgjXLa4/n37pVzgCEw+gAiTHMa/e2M5OVxCi+VHHarpnLjXs1fubr
 +dyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE69ihx8IsBx581Z/zwxQM5ldHow0xKeYjdX+wHwFZfu/Pchplyh93+UT9k1ARXhgkXCoPxZdloq+g9@nongnu.org
X-Gm-Message-State: AB4q+uGhUrqwBiqim/tKLjMQjMRay6KJiVMSs/bJ0uMx6k9gJy0GOvlI
 uE7KbYeFtVU0QY2Dmb+jiGVf0TrK31anwTZtQT6FjXls5aWU2bg0wKvLES3Oi+Alalg=
X-Gm-Gg: AZFdTZfqe32DZEeWwH7RTFVzF7ctl6gyVTthNxlBNmZ63EMYfOyvqRRn4BwU95ukCqi
 CmEwRq0Yi0UtPntd4+UlPELlESAA3b4XpxtzMg3Yoi9bgRiVwrcpBlFdctBjACWzqlpUjeToLiO
 /nNNDlCiJMyDwkj3Ezj+CerIUusz/4gbN/XPH38ki9QSNb5fJYif0m5dmCtJwWW8Sd622FfB2yX
 fWL4Ti/VhuJa1dcZ1KWO+z9nPZfZLQI4HwUWo7XSgxESEGnEbiuzXIft/XFN8bEehzThnS5AamF
 0H8fj88DJ1ND3ruNRz0zYcwi+Mntmsu2xreGy49S5LGq/WG4HDn9+DxtI1lHuoKTuh4lRFBIahA
 zeDhFNv3tCmVmFPowab34Le8Y8PjTdTTIGAzP6I5ZZ6h3rhC/AkS0CP6aFlNG3/RgkGHEEinXr8
 Zq/BKJnT8WgaCAeDMrmmklgc9fwq2d/E8937WdmG8v88j73nUxWQGmiq1vvXbaU7xvU7dmB5iNc
 vinm4OjEYbrTuFF1VsPRkLFzK6eOo/tNUntznbzzRC6s+Yz+Qo15WOU0vvHA1kifE/5pdD9OZ08
 6qSrAOv4o6x1eUZXxdnWASBbyXI7Qwp0ziAyBAAXgArdnR+aLimFCzMqHrjw9lBowR50vMdfeU7
 4aHtV/I4A52tU7BJqIplAgVErsv8Nc4p9fIAQfFZDUAtJeb3unvfuqcyKLfisMHUdGCRFdsLeSF
 6G
X-Received: by 2002:a17:902:ea0e:b0:2f7:551c:349 with SMTP id
 d9443c01a7336-2f77210dab2mr105861305ad.5.1798208193310; 
 Fri, 25 Dec 2026 06:16:33 -0800 (PST)
Received: from sifive.com ([136.226.240.203]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f75509fb9bsm100300905ad.34.2026.12.25.06.16.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:16:32 -0800 (PST)
Date: Fri, 25 Dec 2026 22:16:29 +0800
From: Max Chou <max.chou@sifive.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Chandragupt Sharma <chandragupt.jsr@gmail.com>, qemu-devel@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH] target/riscv: Fixed byte order in unit-stride vector
 accesses
Message-ID: <ay56U8EAZvywHiY4@sifive.com>
References: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
 <009a199f-5ab6-4eec-8a38-bd95c6ae87dd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <009a199f-5ab6-4eec-8a38-bd95c6ae87dd@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x629.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-21 13:38, Daniel Henrique Barboza wrote:
> 
> 
> On 12/19/2026 4:29 PM, Chandragupt Sharma wrote:
> > The direct RAM path used little-endian accessors even when the guest
> > used big-endian data. This reversed the bytes in multibyte vector
> > loads and stores.
> > 
> > Selected the guest byte order before the element loop and kept the
> > direct RAM path. Used plain MO_8 for single-byte accesses.
> > 
> > Added an RV64 regression test that checked the loaded value and the
> > stored bytes independently.
> > 
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5144
> > AI-used-for: tests
> > Signed-off-by: Chandragupt Sharma <chandragupt.jsr@gmail.com>
> > ---
> 
> LGTM but it would be nice is someone more acquainted with the vector code could
> take a look.
> 
> 
> Max, can you please take a look?  Thanks,
> 
> Daniel

Sure.

I agree with Richard's suggestion that classifying endian at translation time,
since the guest endian is fixed at the beginning.

Also, I noticed that some of the function naming in this patch does not follow
the QEMU coding style.

rnax

> 
> >   target/riscv/tcg/vector_helper.c        | 108 +++++++++++++++---------
> >   tests/tcg/riscv64/system/meson.build    |   4 +
> >   tests/tcg/riscv64/test-rvv-endianness.S |  52 ++++++++++++
> >   3 files changed, 122 insertions(+), 42 deletions(-)
> >   create mode 100644 tests/tcg/riscv64/test-rvv-endianness.S
> > 
> > diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
> > index 917a48b5..beec7620 100644
> > --- a/target/riscv/tcg/vector_helper.c
> > +++ b/target/riscv/tcg/vector_helper.c
> > @@ -214,7 +214,8 @@ static inline MemOpIdx vext_make_memop_idx(CPURISCVState *env, size_t size)
> >   /* elements operations for load and store */
> >   typedef void vext_ldst_elem_fn_tlb(CPURISCVState *env, abi_ptr addr,
> >                                      uint32_t idx, void *vd, uintptr_t retaddr);
> > -typedef void vext_ldst_elem_fn_host(void *vd, uint32_t idx, void *host);
> > +typedef void VextLdStElemHostFn(void *vd, uint32_t idx, void *host,
> > +                               MemOp endian);
> >   #define GEN_VEXT_TLB_LD_ELEM(NAME, ETYPE, H, LDSUF)         \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > @@ -226,12 +227,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr,           \
> >       *cur = cpu_##LDSUF##_mmu(env, addr, oi, retaddr);       \
> >   }                                                           \
> > -#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H, LDSUF)        \
> > +#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H)               \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> > +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> > +                 MemOp endian)                              \
> >   {                                                           \
> > -    ETYPE *cur = ((ETYPE *)vd + H(idx));                    \
> > -    *cur = (ETYPE)LDSUF##_p(host);                          \
> > +    ETYPE *cur = (ETYPE *)vd + H(idx);                      \
> > +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> > +                size_memop(sizeof(ETYPE)) | endian;         \
> > +                                                            \
> > +    *cur = ldm_p(host, mop);                                \
> >   }
> >   GEN_VEXT_TLB_LD_ELEM(lde_b, uint8_t,  H1, ldb)
> > @@ -239,10 +244,10 @@ GEN_VEXT_TLB_LD_ELEM(lde_h, uint16_t, H2, ldw)
> >   GEN_VEXT_TLB_LD_ELEM(lde_w, uint32_t, H4, ldl)
> >   GEN_VEXT_TLB_LD_ELEM(lde_d, uint64_t, H8, ldq)
> > -GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,  H1, ldub)
> > -GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2, lduw_le)
> > -GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4, ldl_le)
> > -GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8, ldq_le)
> > +GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,  H1)
> > +GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2)
> > +GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4)
> > +GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8)
> >   #define GEN_VEXT_TLB_ST_ELEM(NAME, ETYPE, H, STSUF)         \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > @@ -254,12 +259,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr,           \
> >       cpu_##STSUF##_mmu(env, addr, data, oi, retaddr);        \
> >   }                                                           \
> > -#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H, STSUF)        \
> > +#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H)               \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> > +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> > +                 MemOp endian)                              \
> >   {                                                           \
> > -    ETYPE data = *((ETYPE *)vd + H(idx));                   \
> > -    STSUF##_p(host, data);                                  \
> > +    ETYPE data = ((ETYPE *)vd)[H(idx)];                     \
> > +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> > +                size_memop(sizeof(ETYPE)) | endian;         \
> > +                                                            \
> > +    stm_p(host, mop, data);                                 \
> >   }
> >   GEN_VEXT_TLB_ST_ELEM(ste_b, uint8_t,  H1, stb)
> > @@ -267,10 +276,10 @@ GEN_VEXT_TLB_ST_ELEM(ste_h, uint16_t, H2, stw)
> >   GEN_VEXT_TLB_ST_ELEM(ste_w, uint32_t, H4, stl)
> >   GEN_VEXT_TLB_ST_ELEM(ste_d, uint64_t, H8, stq)
> > -GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,  H1, stb)
> > -GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2, stw_le)
> > -GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4, stl_le)
> > -GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8, stq_le)
> > +GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,  H1)
> > +GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2)
> > +GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4)
> > +GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8)
> >   static inline QEMU_ALWAYS_INLINE void
> >   vext_continuous_ldst_tlb(CPURISCVState *env, vext_ldst_elem_fn_tlb *ldst_tlb,
> > @@ -285,13 +294,13 @@ vext_continuous_ldst_tlb(CPURISCVState *env, vext_ldst_elem_fn_tlb *ldst_tlb,
> >   }
> >   static inline QEMU_ALWAYS_INLINE void
> > -vext_continuous_ldst_host(CPURISCVState *env, vext_ldst_elem_fn_host *ldst_host,
> > +vext_continuous_ldst_host(CPURISCVState *env, VextLdStElemHostFn *ldst_host,
> >                           void *vd, uint32_t evl, uint32_t reg_start, void *host,
> > -                        uint32_t esz, bool is_load)
> > +                        uint32_t esz, bool is_load, MemOp endian)
> >   {
> >       if (HOST_BIG_ENDIAN) {
> >           for (; reg_start < evl; reg_start++, host += esz) {
> > -            ldst_host(vd, reg_start, host);
> > +            ldst_host(vd, reg_start, host, endian);
> >           }
> >       } else {
> >           if (esz == 1) {
> > @@ -305,7 +314,7 @@ vext_continuous_ldst_host(CPURISCVState *env, vext_ldst_elem_fn_host *ldst_host,
> >               }
> >           } else {
> >               for (; reg_start < evl; reg_start++, host += esz) {
> > -                ldst_host(vd, reg_start, host);
> > +                ldst_host(vd, reg_start, host, endian);
> >               }
> >           }
> >       }
> > @@ -399,13 +408,33 @@ GEN_VEXT_ST_STRIDE(vsse64_v, int64_t, ste_d_tlb)
> >    * unit-stride: access elements stored contiguously in memory
> >    */
> > +static inline QEMU_ALWAYS_INLINE void
> > +vext_page_ldst_host(CPURISCVState *env, void *vd, void *host, uint32_t evl,
> > +                    uint32_t nf, uint32_t max_elems, uint32_t esz,
> > +                    bool is_load, VextLdStElemHostFn *ldst_host,
> > +                    MemOp endian)
> > +{
> > +    if (nf == 1) {
> > +        vext_continuous_ldst_host(env, ldst_host, vd, evl, env->vstart,
> > +                                  host, esz, is_load, endian);
> > +    } else {
> > +        for (uint32_t i = env->vstart; i < evl; ++i) {
> > +            for (uint32_t k = 0; k < nf; ++k) {
> > +                ldst_host(vd, i + k * max_elems, host, endian);
> > +                host += esz;
> > +            }
> > +        }
> > +    }
> > +}
> > +
> >   /* unmasked unit-stride load and store operation */
> >   static inline QEMU_ALWAYS_INLINE void
> >   vext_page_ldst_us(CPURISCVState *env, void *vd, target_ulong addr,
> >                     uint32_t elems, uint32_t nf, uint32_t max_elems,
> >                     uint32_t log2_esz, bool is_load, int mmu_index,
> >                     vext_ldst_elem_fn_tlb *ldst_tlb,
> > -                  vext_ldst_elem_fn_host *ldst_host, uintptr_t ra)
> > +                  VextLdStElemHostFn *ldst_host, uintptr_t ra,
> > +                  bool element_endian)
> >   {
> >       void *host;
> >       int i, k, flags;
> > @@ -434,18 +463,13 @@ vext_page_ldst_us(CPURISCVState *env, void *vd, target_ulong addr,
> >        * Otherwise, we will fall back to the slow TLB-path.
> >        */
> >       if (flags == 0 && (riscv_cpu_cfg(env)->ext_zicclsm || !misaligned)) {
> > -        if (nf == 1) {
> > -            vext_continuous_ldst_host(env, ldst_host, vd, evl, env->vstart,
> > -                                      host, esz, is_load);
> > +        /* Use a constant byte order in the element loop. */
> > +        if (element_endian && log2_esz && mo_endian_env(env) == MO_BE) {
> > +            vext_page_ldst_host(env, vd, host, evl, nf, max_elems, esz,
> > +                                is_load, ldst_host, MO_BE);
> >           } else {
> > -            for (i = env->vstart; i < evl; ++i) {
> > -                k = 0;
> > -                while (k < nf) {
> > -                    ldst_host(vd, i + k * max_elems, host);
> > -                    host += esz;
> > -                    k++;
> > -                }
> > -            }
> > +            vext_page_ldst_host(env, vd, host, evl, nf, max_elems, esz,
> > +                                is_load, ldst_host, MO_LE);
> >           }
> >           env->vstart += elems;
> >       } else {
> > @@ -470,7 +494,7 @@ vext_page_ldst_us(CPURISCVState *env, void *vd, target_ulong addr,
> >   static inline QEMU_ALWAYS_INLINE void
> >   vext_ldst_us(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
> >                vext_ldst_elem_fn_tlb *ldst_tlb,
> > -             vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz,
> > +             VextLdStElemHostFn *ldst_host, uint32_t log2_esz,
> >                uint32_t evl, uintptr_t ra, bool is_load)
> >   {
> >       uint32_t k;
> > @@ -511,7 +535,7 @@ vext_ldst_us(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
> >       /* Load/store elements in the first page */
> >       if (likely(elems)) {
> >           vext_page_ldst_us(env, vd, addr, elems, nf, max_elems, log2_esz,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, true);
> >       }
> >       /* Load/store elements in the second page */
> > @@ -532,7 +556,7 @@ vext_ldst_us(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
> >           /* Load/store elements in the second page */
> >           vext_page_ldst_us(env, vd, addr, elems, nf, max_elems, log2_esz,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, true);
> >       }
> >       env->vstart = 0;
> > @@ -719,7 +743,7 @@ GEN_VEXT_ST_INDEX(vsxei64_64_v, int64_t, idx_d, ste_d_tlb)
> >   static inline void
> >   vext_ldff(void *vd, void *v0, target_ulong base, CPURISCVState *env,
> >             uint32_t desc, vext_ldst_elem_fn_tlb *ldst_tlb,
> > -          vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz, uintptr_t ra)
> > +          VextLdStElemHostFn *ldst_host, uint32_t log2_esz, uintptr_t ra)
> >   {
> >       uint32_t i, k, vl = 0, load_vl;
> >       uint32_t nf = vext_nf(desc);
> > @@ -800,7 +824,7 @@ ProbeSuccess:
> >                   elems = MIN(elems, load_vl - env->vstart);
> >                   vext_page_ldst_us(env, vd, addr, elems, nf, max_elems,
> >                                     log2_esz, true, mmu_index, ldst_tlb,
> > -                                  ldst_host, ra);
> > +                                  ldst_host, ra, true);
> >               }
> >               /* Load/store elements in the second page */
> > @@ -822,7 +846,7 @@ ProbeSuccess:
> >                   /* Load/store elements in the second page */
> >                   vext_page_ldst_us(env, vd, addr, elems, nf, max_elems,
> >                                     log2_esz, true, mmu_index, ldst_tlb,
> > -                                  ldst_host, ra);
> > +                                  ldst_host, ra, true);
> >               }
> >           } else {
> >               for (i = env->vstart; i < load_vl; i++) {
> > @@ -880,7 +904,7 @@ GEN_VEXT_LDFF(vle64ff_v, int64_t, lde_d_tlb, lde_d_host)
> >   static inline QEMU_ALWAYS_INLINE void
> >   vext_ldst_whole(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
> >                   vext_ldst_elem_fn_tlb *ldst_tlb,
> > -                vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz,
> > +                VextLdStElemHostFn *ldst_host, uint32_t log2_esz,
> >                   uintptr_t ra, bool is_load)
> >   {
> >       target_ulong page_split, elems, addr;
> > @@ -903,7 +927,7 @@ vext_ldst_whole(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
> >       /* Load/store elements in the first page */
> >       if (likely(elems)) {
> >           vext_page_ldst_us(env, vd, addr, elems, 1, max_elems, log2_esz,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, false);
> >       }
> >       /* Load/store elements in the second page */
> > @@ -921,7 +945,7 @@ vext_ldst_whole(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
> >           /* Load/store elements in the second page */
> >           vext_page_ldst_us(env, vd, addr, elems, 1, max_elems, log2_esz,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, false);
> >       }
> >       env->vstart = 0;
> > diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> > index 9edab1fd..52d630ea 100644
> > --- a/tests/tcg/riscv64/system/meson.build
> > +++ b/tests/tcg/riscv64/system/meson.build
> > @@ -57,6 +57,10 @@ tests += {
> >     'test-vle32ff.S': {
> >       'cflags': cflags + ['-march=rv64gcv'],
> >       'qemu_args': ['-cpu', 'rv64,v=true', qemu_args],
> > +  },
> > +  'test-rvv-endianness.S': {
> > +    'cflags': cflags + ['-march=rv64gcv'],
> > +    'qemu_args': ['-cpu', 'rv64,v=true,big-endian=true', qemu_args],
> >     }
> >   }
> > diff --git a/tests/tcg/riscv64/test-rvv-endianness.S b/tests/tcg/riscv64/test-rvv-endianness.S
> > new file mode 100644
> > index 00000000..c9180921
> > --- /dev/null
> > +++ b/tests/tcg/riscv64/test-rvv-endianness.S
> > @@ -0,0 +1,52 @@
> > +/* SPDX-License-Identifier: GPL-2.0-or-later */
> > +
> > +	.option	norvc
> > +	.option	norelax
> > +
> > +	.text
> > +	.globl	_start
> > +_start:
> > +	li	t0, (1 << 9)	/* Set mstatus.VS to Initial. */
> > +	csrs	mstatus, t0
> > +	vsetivli zero, 1, e32, m1, ta, ma
> > +	li	a0, 0
> > +
> > +	/* Check the numeric value loaded from a known byte sequence. */
> > +	lla	t0, input
> > +	li	t1, 0x61626380
> > +	vle32.v	v1, (t0)
> > +	vmv.x.s	t2, v1
> > +	beq	t1, t2, 1f
> > +	ori	a0, a0, 1
> > +
> > +1:
> > +	/* Store a value independent of the preceding load. */
> > +	lla	t0, output
> > +	li	t1, 0x01020304
> > +	vmv.v.x	v1, t1
> > +	vse32.v	v1, (t0)
> > +	lwu	t2, 0(t0)
> > +	beq	t1, t2, 2f
> > +	ori	a0, a0, 2
> > +
> > +2:
> > +	/* The virt test finisher expects little-endian values. */
> > +	li	t1, 0x55550000	/* FINISHER_PASS */
> > +	beqz	a0, 3f
> > +	li	t1, 0x33330000	/* FINISHER_FAIL */
> > +	slli	a0, a0, 8
> > +	or	t1, t1, a0
> > +3:
> > +	li	t0, 0x100000
> > +	sw	t1, 0(t0)
> > +	j	.
> > +
> > +	.section .rodata
> > +	.balign	4
> > +input:
> > +	.byte	0x61, 0x62, 0x63, 0x80
> > +
> > +	.bss
> > +	.balign	4
> > +output:
> > +	.space	4
> 

