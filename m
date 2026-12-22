Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB12606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1hf6iQ6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfvAM-0008KZ-GO; Tue, 22 Dec 2026 03:24:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chandragupt.jsr@gmail.com>)
 id 1xfvAE-0008Jv-Hg
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:24:06 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chandragupt.jsr@gmail.com>)
 id 1xfvA8-0006Dd-1J
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:24:05 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso282061f8f.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 00:23:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797927835; cv=none;
 d=google.com; s=arc-20260327;
 b=b3972C3aU+OfBns1m4sZoTJsuKKCpqAftWja0l5KV8BzW5fVwlnhoP8sAnv9fQLzZM
 cYoHe+6jUzS77IjIJrMeW/njOhMf063dpssQKR5JWu66ICp5+VJitZipQ+WucwyNWqMO
 omGOUOsXgXc5ixPOb/c0LT4I4kQgd4DLn5CFMvnNm7jAwyHinamNu1wm+hzjEDrcABVi
 QLB9V7HNJnm9YnMEJnYBTSWGZWqpe1/3biiZtwavjEg579RhWhVObc9pnDcddWMJ8P0n
 3U63G2tjwbzHIDFUuES2S/BoTOhLxLnrQHqpRhD3w9+rwwojDZttiUnhVWbIzcuOJjwM
 ycPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=0H0EdUfWns1Vr7/xz8h1zoRRaQk43eMfxkO6GFiNrWk=;
 fh=XgSF+PceD/3S2nZBXhvzH7AHUefJDBshd6r2xLrEi1E=;
 b=TUUnAVdL9VedqO4N2l6rPDgjfbgGEbFZeKNjOPlpaeGd39D0mgShGAt6Se5EUzfYxf
 57VGroH1oQqvcV5Yo2DKFVAz+UAUE/4xyL8qjLezBU20gGnO9aLtwe3Hm4Q3Kg4tEpM2
 9kjGxvEPF1WVqzo8AcPn15YlWgmov/9Fx0cPwJvx+sINp7AzNrIX+0BsNmX0jFLF03rR
 a7AS4LDr+fqxfe13UV8g39XtZ4ZIPU+wuslg31kCvZiIwadXZixhl4DlPk52g7Mm3lsj
 VXoaH/9TrlRnxd0PCPb04qDcJFGQL52dV3KmdqecWXBli4yP1wj7LHijIiHHGBVn2DwT
 9bNA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797927835; x=1798532635; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0H0EdUfWns1Vr7/xz8h1zoRRaQk43eMfxkO6GFiNrWk=;
 b=u1hf6iQ6x5P5AXO08r/dZHtpVZnJuyq3nMyjb949aVgjE3OV2JcQojEcA2pCFE0kfS
 46qGFJWrnaj71+uZl6Xero0S8E6Ggtnh+rPHkwipGX+NDohflcPxRjYkjDOK4Z5XGDky
 DMKsAN01NlsuXP5L9clckKqkoaIkrwUHNaF0HY23O6gnksg0L8aO8uYPJXZ4t2Bsu8lV
 hFLnwd+ZxYBwDR2oZ+3bhQr3MtmAGzY3jdOfv/re8TBEC+iB7FsOMzqoIDxxGoR1EgDG
 jMzdYjDIHVdZ8PRbl4KHB8KZIILGFoMIYPTG9T3J3HCrt+FFa7PKqlQHuU1bFTLgOkM7
 SWmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797927835; x=1798532635;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0H0EdUfWns1Vr7/xz8h1zoRRaQk43eMfxkO6GFiNrWk=;
 b=DLZrK65GSvPKn5BXv4WOYGMGNbbmudLQSliAK2NwpJLsw7A377mpDkzeR598+yYzbY
 UKBi6hYYkyptbwEnNelIRviDZ2Hgf3R9eMgaSweOwWzBYMZ/lN/+V3nILi9iPAK9Mhb1
 nsUvNWhbG9p9tgZ3CjOMtHogLaBzYLAyXWKLA9qtThhg2MzvWPSjcV0eWWs4mS9PAXMx
 +TH56xHUxf6mmSb7wj+wL+wjlANdlgTOPivKzptGQhURxEBDavmI01zCxpMUUfXQmdBS
 LQJIFQvuuLP9sFwJySStjZmkFOlEoc4a0ryG+QrYCZWUkp+l5DO8NcawXly06A368MeT
 yRYA==
X-Gm-Message-State: AB4q+uGGREGjX4CPYXuHHCm6PDodOvxs2k9v4v1MxWeHMJ62yjblHvgJ
 bBP/5PK7G3XquV9/bGC4jopt4AacnCRx4xTzzAjko3AOg6NhudOCFxgXtQa7RljiTej/Ag8NvC+
 T1Wb+BR7BLzlmP34m5grfI7ZP6tgZjCc=
X-Gm-Gg: AZFdTZdJkKxkn915vXxkd8OJxGAVmH+hwsOp/LiGCWJZHseE4UNGIsZtrn9m5RGrNz4
 Ds6PQY0s7Q06dLrk2qIWF+kvRPZDNizRw9s6EJF0FpkERYS8OTPPsUz3cxw963eY0qO3JVHJqhz
 sEMZBpsCf1c52SNoueNMq2paSdOXdFK0ZzUb7kCt5Mzq7XjDBS+z9grJxi8LBoyUMHv1ivrc3H8
 ZYbFxVFAF6Rh2AGQWZnwVSrOt/FbtDEObjZqaxiUQQnC1XaCFMxUBI+zJ7bTA3amggCo8ZN+bdz
 6LVTmvo2bMZbExU40fn7vIBjo8VPNGgvpoj2333vgYmBK++pMh6/3lKsyiwuyzxdOQBtS9qouCq
 S03XPdu2bGEkQ/rasR0roZ6vRmJ+T6hmuM1dbCdfJ0HZmLhbRUUsggVfK/oEUDNqheAQ2BQhn3F
 Y8c7pQm613LipZyd3DwAgwPb7f00RGDYRKrLDxGLnIcW+NWW9xd2NsBzOilDNHUwqVY7nnRhUYD
 UEhGJkYXIzlMd4CF2SiXxNC9C0jAuxlag==
X-Received: by 2002:a05:6000:2381:b0:4ef:fa41:79e0 with SMTP id
 ffacd0b85a97d-4effe7c2e6bmr2055375f8f.16.1797927834879; Tue, 22 Dec 2026
 00:23:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
 <009a199f-5ab6-4eec-8a38-bd95c6ae87dd@oss.qualcomm.com>
In-Reply-To: <009a199f-5ab6-4eec-8a38-bd95c6ae87dd@oss.qualcomm.com>
From: Chandragupt Sharma <chandragupt.jsr@gmail.com>
Date: Tue, 22 Dec 2026 13:53:41 +0530
X-Gm-Features: Aa3M54rbc2_1YYe95bhCLmubU_OitS1Vz0u0F85inIzQ8fdzIb4oZKkfq0jgWwE
Message-ID: <CADhn-FRWX_zQ2+tV=-JdF8b5LFJJUYYunxW9StCUtdOODG6yWA@mail.gmail.com>
Subject: Re: [PATCH] target/riscv: Fixed byte order in unit-stride vector
 accesses
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, 
 qemu-riscv@nongnu.org, Max Chou <max.chou@sifive.com>
Content-Type: multipart/alternative; boundary="000000000000ee0ebd066334b109"
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=chandragupt.jsr@gmail.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ee0ebd066334b109
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, just wanted to know if I can work on more issues in the meantime :)

On Mon, Dec 21, 2026, 10:08=E2=80=AFPM Daniel Henrique Barboza <
daniel.barboza@oss.qualcomm.com> wrote:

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
> LGTM but it would be nice is someone more acquainted with the vector code
> could
> take a look.
>
>
> Max, can you please take a look?  Thanks,
>
> Daniel
>
> >   target/riscv/tcg/vector_helper.c        | 108 +++++++++++++++--------=
-
> >   tests/tcg/riscv64/system/meson.build    |   4 +
> >   tests/tcg/riscv64/test-rvv-endianness.S |  52 ++++++++++++
> >   3 files changed, 122 insertions(+), 42 deletions(-)
> >   create mode 100644 tests/tcg/riscv64/test-rvv-endianness.S
> >
> > diff --git a/target/riscv/tcg/vector_helper.c
> b/target/riscv/tcg/vector_helper.c
> > index 917a48b5..beec7620 100644
> > --- a/target/riscv/tcg/vector_helper.c
> > +++ b/target/riscv/tcg/vector_helper.c
> > @@ -214,7 +214,8 @@ static inline MemOpIdx
> vext_make_memop_idx(CPURISCVState *env, size_t size)
> >   /* elements operations for load and store */
> >   typedef void vext_ldst_elem_fn_tlb(CPURISCVState *env, abi_ptr addr,
> >                                      uint32_t idx, void *vd, uintptr_t
> retaddr);
> > -typedef void vext_ldst_elem_fn_host(void *vd, uint32_t idx, void *host=
);
> > +typedef void VextLdStElemHostFn(void *vd, uint32_t idx, void *host,
> > +                               MemOp endian);
> >
> >   #define GEN_VEXT_TLB_LD_ELEM(NAME, ETYPE, H, LDSUF)         \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > @@ -226,12 +227,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr,
>          \
> >       *cur =3D cpu_##LDSUF##_mmu(env, addr, oi, retaddr);       \
> >   }                                                           \
> >
> > -#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H, LDSUF)        \
> > +#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H)               \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> > +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> > +                 MemOp endian)                              \
> >   {                                                           \
> > -    ETYPE *cur =3D ((ETYPE *)vd + H(idx));                    \
> > -    *cur =3D (ETYPE)LDSUF##_p(host);                          \
> > +    ETYPE *cur =3D (ETYPE *)vd + H(idx);                      \
> > +    MemOp mop =3D sizeof(ETYPE) =3D=3D 1 ? MO_8 :                 \
> > +                size_memop(sizeof(ETYPE)) | endian;         \
> > +                                                            \
> > +    *cur =3D ldm_p(host, mop);                                \
> >   }
> >
> >   GEN_VEXT_TLB_LD_ELEM(lde_b, uint8_t,  H1, ldb)
> > @@ -239,10 +244,10 @@ GEN_VEXT_TLB_LD_ELEM(lde_h, uint16_t, H2, ldw)
> >   GEN_VEXT_TLB_LD_ELEM(lde_w, uint32_t, H4, ldl)
> >   GEN_VEXT_TLB_LD_ELEM(lde_d, uint64_t, H8, ldq)
> >
> > -GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,  H1, ldub)
> > -GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2, lduw_le)
> > -GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4, ldl_le)
> > -GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8, ldq_le)
> > +GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,  H1)
> > +GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2)
> > +GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4)
> > +GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8)
> >
> >   #define GEN_VEXT_TLB_ST_ELEM(NAME, ETYPE, H, STSUF)         \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > @@ -254,12 +259,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr,
>          \
> >       cpu_##STSUF##_mmu(env, addr, data, oi, retaddr);        \
> >   }                                                           \
> >
> > -#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H, STSUF)        \
> > +#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H)               \
> >   static inline QEMU_ALWAYS_INLINE                            \
> > -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> > +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> > +                 MemOp endian)                              \
> >   {                                                           \
> > -    ETYPE data =3D *((ETYPE *)vd + H(idx));                   \
> > -    STSUF##_p(host, data);                                  \
> > +    ETYPE data =3D ((ETYPE *)vd)[H(idx)];                     \
> > +    MemOp mop =3D sizeof(ETYPE) =3D=3D 1 ? MO_8 :                 \
> > +                size_memop(sizeof(ETYPE)) | endian;         \
> > +                                                            \
> > +    stm_p(host, mop, data);                                 \
> >   }
> >
> >   GEN_VEXT_TLB_ST_ELEM(ste_b, uint8_t,  H1, stb)
> > @@ -267,10 +276,10 @@ GEN_VEXT_TLB_ST_ELEM(ste_h, uint16_t, H2, stw)
> >   GEN_VEXT_TLB_ST_ELEM(ste_w, uint32_t, H4, stl)
> >   GEN_VEXT_TLB_ST_ELEM(ste_d, uint64_t, H8, stq)
> >
> > -GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,  H1, stb)
> > -GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2, stw_le)
> > -GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4, stl_le)
> > -GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8, stq_le)
> > +GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,  H1)
> > +GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2)
> > +GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4)
> > +GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8)
> >
> >   static inline QEMU_ALWAYS_INLINE void
> >   vext_continuous_ldst_tlb(CPURISCVState *env, vext_ldst_elem_fn_tlb
> *ldst_tlb,
> > @@ -285,13 +294,13 @@ vext_continuous_ldst_tlb(CPURISCVState *env,
> vext_ldst_elem_fn_tlb *ldst_tlb,
> >   }
> >
> >   static inline QEMU_ALWAYS_INLINE void
> > -vext_continuous_ldst_host(CPURISCVState *env, vext_ldst_elem_fn_host
> *ldst_host,
> > +vext_continuous_ldst_host(CPURISCVState *env, VextLdStElemHostFn
> *ldst_host,
> >                           void *vd, uint32_t evl, uint32_t reg_start,
> void *host,
> > -                        uint32_t esz, bool is_load)
> > +                        uint32_t esz, bool is_load, MemOp endian)
> >   {
> >       if (HOST_BIG_ENDIAN) {
> >           for (; reg_start < evl; reg_start++, host +=3D esz) {
> > -            ldst_host(vd, reg_start, host);
> > +            ldst_host(vd, reg_start, host, endian);
> >           }
> >       } else {
> >           if (esz =3D=3D 1) {
> > @@ -305,7 +314,7 @@ vext_continuous_ldst_host(CPURISCVState *env,
> vext_ldst_elem_fn_host *ldst_host,
> >               }
> >           } else {
> >               for (; reg_start < evl; reg_start++, host +=3D esz) {
> > -                ldst_host(vd, reg_start, host);
> > +                ldst_host(vd, reg_start, host, endian);
> >               }
> >           }
> >       }
> > @@ -399,13 +408,33 @@ GEN_VEXT_ST_STRIDE(vsse64_v, int64_t, ste_d_tlb)
> >    * unit-stride: access elements stored contiguously in memory
> >    */
> >
> > +static inline QEMU_ALWAYS_INLINE void
> > +vext_page_ldst_host(CPURISCVState *env, void *vd, void *host, uint32_t
> evl,
> > +                    uint32_t nf, uint32_t max_elems, uint32_t esz,
> > +                    bool is_load, VextLdStElemHostFn *ldst_host,
> > +                    MemOp endian)
> > +{
> > +    if (nf =3D=3D 1) {
> > +        vext_continuous_ldst_host(env, ldst_host, vd, evl, env->vstart=
,
> > +                                  host, esz, is_load, endian);
> > +    } else {
> > +        for (uint32_t i =3D env->vstart; i < evl; ++i) {
> > +            for (uint32_t k =3D 0; k < nf; ++k) {
> > +                ldst_host(vd, i + k * max_elems, host, endian);
> > +                host +=3D esz;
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
> > @@ -434,18 +463,13 @@ vext_page_ldst_us(CPURISCVState *env, void *vd,
> target_ulong addr,
> >        * Otherwise, we will fall back to the slow TLB-path.
> >        */
> >       if (flags =3D=3D 0 && (riscv_cpu_cfg(env)->ext_zicclsm ||
> !misaligned)) {
> > -        if (nf =3D=3D 1) {
> > -            vext_continuous_ldst_host(env, ldst_host, vd, evl,
> env->vstart,
> > -                                      host, esz, is_load);
> > +        /* Use a constant byte order in the element loop. */
> > +        if (element_endian && log2_esz && mo_endian_env(env) =3D=3D MO=
_BE) {
> > +            vext_page_ldst_host(env, vd, host, evl, nf, max_elems, esz=
,
> > +                                is_load, ldst_host, MO_BE);
> >           } else {
> > -            for (i =3D env->vstart; i < evl; ++i) {
> > -                k =3D 0;
> > -                while (k < nf) {
> > -                    ldst_host(vd, i + k * max_elems, host);
> > -                    host +=3D esz;
> > -                    k++;
> > -                }
> > -            }
> > +            vext_page_ldst_host(env, vd, host, evl, nf, max_elems, esz=
,
> > +                                is_load, ldst_host, MO_LE);
> >           }
> >           env->vstart +=3D elems;
> >       } else {
> > @@ -470,7 +494,7 @@ vext_page_ldst_us(CPURISCVState *env, void *vd,
> target_ulong addr,
> >   static inline QEMU_ALWAYS_INLINE void
> >   vext_ldst_us(void *vd, target_ulong base, CPURISCVState *env, uint32_=
t
> desc,
> >                vext_ldst_elem_fn_tlb *ldst_tlb,
> > -             vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz,
> > +             VextLdStElemHostFn *ldst_host, uint32_t log2_esz,
> >                uint32_t evl, uintptr_t ra, bool is_load)
> >   {
> >       uint32_t k;
> > @@ -511,7 +535,7 @@ vext_ldst_us(void *vd, target_ulong base,
> CPURISCVState *env, uint32_t desc,
> >       /* Load/store elements in the first page */
> >       if (likely(elems)) {
> >           vext_page_ldst_us(env, vd, addr, elems, nf, max_elems,
> log2_esz,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra)=
;
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra,
> true);
> >       }
> >
> >       /* Load/store elements in the second page */
> > @@ -532,7 +556,7 @@ vext_ldst_us(void *vd, target_ulong base,
> CPURISCVState *env, uint32_t desc,
> >
> >           /* Load/store elements in the second page */
> >           vext_page_ldst_us(env, vd, addr, elems, nf, max_elems,
> log2_esz,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra)=
;
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra,
> true);
> >       }
> >
> >       env->vstart =3D 0;
> > @@ -719,7 +743,7 @@ GEN_VEXT_ST_INDEX(vsxei64_64_v, int64_t, idx_d,
> ste_d_tlb)
> >   static inline void
> >   vext_ldff(void *vd, void *v0, target_ulong base, CPURISCVState *env,
> >             uint32_t desc, vext_ldst_elem_fn_tlb *ldst_tlb,
> > -          vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz,
> uintptr_t ra)
> > +          VextLdStElemHostFn *ldst_host, uint32_t log2_esz, uintptr_t
> ra)
> >   {
> >       uint32_t i, k, vl =3D 0, load_vl;
> >       uint32_t nf =3D vext_nf(desc);
> > @@ -800,7 +824,7 @@ ProbeSuccess:
> >                   elems =3D MIN(elems, load_vl - env->vstart);
> >                   vext_page_ldst_us(env, vd, addr, elems, nf, max_elems=
,
> >                                     log2_esz, true, mmu_index, ldst_tlb=
,
> > -                                  ldst_host, ra);
> > +                                  ldst_host, ra, true);
> >               }
> >
> >               /* Load/store elements in the second page */
> > @@ -822,7 +846,7 @@ ProbeSuccess:
> >                   /* Load/store elements in the second page */
> >                   vext_page_ldst_us(env, vd, addr, elems, nf, max_elems=
,
> >                                     log2_esz, true, mmu_index, ldst_tlb=
,
> > -                                  ldst_host, ra);
> > +                                  ldst_host, ra, true);
> >               }
> >           } else {
> >               for (i =3D env->vstart; i < load_vl; i++) {
> > @@ -880,7 +904,7 @@ GEN_VEXT_LDFF(vle64ff_v, int64_t, lde_d_tlb,
> lde_d_host)
> >   static inline QEMU_ALWAYS_INLINE void
> >   vext_ldst_whole(void *vd, target_ulong base, CPURISCVState *env,
> uint32_t desc,
> >                   vext_ldst_elem_fn_tlb *ldst_tlb,
> > -                vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz,
> > +                VextLdStElemHostFn *ldst_host, uint32_t log2_esz,
> >                   uintptr_t ra, bool is_load)
> >   {
> >       target_ulong page_split, elems, addr;
> > @@ -903,7 +927,7 @@ vext_ldst_whole(void *vd, target_ulong base,
> CPURISCVState *env, uint32_t desc,
> >       /* Load/store elements in the first page */
> >       if (likely(elems)) {
> >           vext_page_ldst_us(env, vd, addr, elems, 1, max_elems, log2_es=
z,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra)=
;
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra,
> false);
> >       }
> >
> >       /* Load/store elements in the second page */
> > @@ -921,7 +945,7 @@ vext_ldst_whole(void *vd, target_ulong base,
> CPURISCVState *env, uint32_t desc,
> >
> >           /* Load/store elements in the second page */
> >           vext_page_ldst_us(env, vd, addr, elems, 1, max_elems, log2_es=
z,
> > -                          is_load, mmu_index, ldst_tlb, ldst_host, ra)=
;
> > +                          is_load, mmu_index, ldst_tlb, ldst_host, ra,
> false);
> >       }
> >
> >       env->vstart =3D 0;
> > diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> > index 9edab1fd..52d630ea 100644
> > --- a/tests/tcg/riscv64/system/meson.build
> > +++ b/tests/tcg/riscv64/system/meson.build
> > @@ -57,6 +57,10 @@ tests +=3D {
> >     'test-vle32ff.S': {
> >       'cflags': cflags + ['-march=3Drv64gcv'],
> >       'qemu_args': ['-cpu', 'rv64,v=3Dtrue', qemu_args],
> > +  },
> > +  'test-rvv-endianness.S': {
> > +    'cflags': cflags + ['-march=3Drv64gcv'],
> > +    'qemu_args': ['-cpu', 'rv64,v=3Dtrue,big-endian=3Dtrue', qemu_args=
],
> >     }
> >   }
> >
> > diff --git a/tests/tcg/riscv64/test-rvv-endianness.S
> b/tests/tcg/riscv64/test-rvv-endianness.S
> > new file mode 100644
> > index 00000000..c9180921
> > --- /dev/null
> > +++ b/tests/tcg/riscv64/test-rvv-endianness.S
> > @@ -0,0 +1,52 @@
> > +/* SPDX-License-Identifier: GPL-2.0-or-later */
> > +
> > +     .option norvc
> > +     .option norelax
> > +
> > +     .text
> > +     .globl  _start
> > +_start:
> > +     li      t0, (1 << 9)    /* Set mstatus.VS to Initial. */
> > +     csrs    mstatus, t0
> > +     vsetivli zero, 1, e32, m1, ta, ma
> > +     li      a0, 0
> > +
> > +     /* Check the numeric value loaded from a known byte sequence. */
> > +     lla     t0, input
> > +     li      t1, 0x61626380
> > +     vle32.v v1, (t0)
> > +     vmv.x.s t2, v1
> > +     beq     t1, t2, 1f
> > +     ori     a0, a0, 1
> > +
> > +1:
> > +     /* Store a value independent of the preceding load. */
> > +     lla     t0, output
> > +     li      t1, 0x01020304
> > +     vmv.v.x v1, t1
> > +     vse32.v v1, (t0)
> > +     lwu     t2, 0(t0)
> > +     beq     t1, t2, 2f
> > +     ori     a0, a0, 2
> > +
> > +2:
> > +     /* The virt test finisher expects little-endian values. */
> > +     li      t1, 0x55550000  /* FINISHER_PASS */
> > +     beqz    a0, 3f
> > +     li      t1, 0x33330000  /* FINISHER_FAIL */
> > +     slli    a0, a0, 8
> > +     or      t1, t1, a0
> > +3:
> > +     li      t0, 0x100000
> > +     sw      t1, 0(t0)
> > +     j       .
> > +
> > +     .section .rodata
> > +     .balign 4
> > +input:
> > +     .byte   0x61, 0x62, 0x63, 0x80
> > +
> > +     .bss
> > +     .balign 4
> > +output:
> > +     .space  4
>
>

--000000000000ee0ebd066334b109
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi, just wanted to know if I can work on more issues in t=
he meantime :)</div><br><div class=3D"gmail_quote gmail_quote_container"><d=
iv dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 21, 2026, 10:08=E2=80=AFPM =
Daniel Henrique Barboza &lt;<a href=3D"mailto:daniel.barboza@oss.qualcomm.c=
om">daniel.barboza@oss.qualcomm.com</a>&gt; wrote:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex"><br>
<br>
On 12/19/2026 4:29 PM, Chandragupt Sharma wrote:<br>
&gt; The direct RAM path used little-endian accessors even when the guest<b=
r>
&gt; used big-endian data. This reversed the bytes in multibyte vector<br>
&gt; loads and stores.<br>
&gt; <br>
&gt; Selected the guest byte order before the element loop and kept the<br>
&gt; direct RAM path. Used plain MO_8 for single-byte accesses.<br>
&gt; <br>
&gt; Added an RV64 regression test that checked the loaded value and the<br=
>
&gt; stored bytes independently.<br>
&gt; <br>
&gt; Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/issues/514=
4" rel=3D"noreferrer noreferrer" target=3D"_blank">https://gitlab.com/qemu-=
project/qemu/-/issues/5144</a><br>
&gt; AI-used-for: tests<br>
&gt; Signed-off-by: Chandragupt Sharma &lt;<a href=3D"mailto:chandragupt.js=
r@gmail.com" target=3D"_blank" rel=3D"noreferrer">chandragupt.jsr@gmail.com=
</a>&gt;<br>
&gt; ---<br>
<br>
LGTM but it would be nice is someone more acquainted with the vector code c=
ould<br>
take a look.<br>
<br>
<br>
Max, can you please take a look?=C2=A0 Thanks,<br>
<br>
Daniel<br>
<br>
&gt;=C2=A0 =C2=A0target/riscv/tcg/vector_helper.c=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 108 +++++++++++++++---------<br>
&gt;=C2=A0 =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0 =C2=A0 |=C2=A0 =
=C2=A04 +<br>
&gt;=C2=A0 =C2=A0tests/tcg/riscv64/test-rvv-endianness.S |=C2=A0 52 +++++++=
+++++<br>
&gt;=C2=A0 =C2=A03 files changed, 122 insertions(+), 42 deletions(-)<br>
&gt;=C2=A0 =C2=A0create mode 100644 tests/tcg/riscv64/test-rvv-endianness.S=
<br>
&gt; <br>
&gt; diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vecto=
r_helper.c<br>
&gt; index 917a48b5..beec7620 100644<br>
&gt; --- a/target/riscv/tcg/vector_helper.c<br>
&gt; +++ b/target/riscv/tcg/vector_helper.c<br>
&gt; @@ -214,7 +214,8 @@ static inline MemOpIdx vext_make_memop_idx(CPURISC=
VState *env, size_t size)<br>
&gt;=C2=A0 =C2=A0/* elements operations for load and store */<br>
&gt;=C2=A0 =C2=A0typedef void vext_ldst_elem_fn_tlb(CPURISCVState *env, abi=
_ptr addr,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uint32_t idx=
, void *vd, uintptr_t retaddr);<br>
&gt; -typedef void vext_ldst_elem_fn_host(void *vd, uint32_t idx, void *hos=
t);<br>
&gt; +typedef void VextLdStElemHostFn(void *vd, uint32_t idx, void *host,<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MemOp endian);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0#define GEN_VEXT_TLB_LD_ELEM(NAME, ETYPE, H, LDSUF)=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \=
<br>
&gt; @@ -226,12 +227,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr=
,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0*cur =3D cpu_##LDSUF##_mmu(env, addr, oi, re=
taddr);=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0}=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0\<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H, LDSUF)=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>
&gt; +#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H)=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \=
<br>
&gt; -void NAME##_host(void *vd, uint32_t idx, void *host)=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>
&gt; +void NAME##_host(void *vd, uint32_t idx, void *host,=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MemOp e=
ndian)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt;=C2=A0 =C2=A0{=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0\<br>
&gt; -=C2=A0 =C2=A0 ETYPE *cur =3D ((ETYPE *)vd + H(idx));=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt; -=C2=A0 =C2=A0 *cur =3D (ETYPE)LDSUF##_p(host);=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt; +=C2=A0 =C2=A0 ETYPE *cur =3D (ETYPE *)vd + H(idx);=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt; +=C2=A0 =C2=A0 MemOp mop =3D sizeof(ETYPE) =3D=3D 1 ? MO_8 :=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 size_memop(si=
zeof(ETYPE)) | endian;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt; +=C2=A0 =C2=A0 *cur =3D ldm_p(host, mop);=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0GEN_VEXT_TLB_LD_ELEM(lde_b, uint8_t,=C2=A0 H1, ldb)<br>
&gt; @@ -239,10 +244,10 @@ GEN_VEXT_TLB_LD_ELEM(lde_h, uint16_t, H2, ldw)<b=
r>
&gt;=C2=A0 =C2=A0GEN_VEXT_TLB_LD_ELEM(lde_w, uint32_t, H4, ldl)<br>
&gt;=C2=A0 =C2=A0GEN_VEXT_TLB_LD_ELEM(lde_d, uint64_t, H8, ldq)<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,=C2=A0 H1, ldub)<br>
&gt; -GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2, lduw_le)<br>
&gt; -GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4, ldl_le)<br>
&gt; -GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8, ldq_le)<br>
&gt; +GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,=C2=A0 H1)<br>
&gt; +GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2)<br>
&gt; +GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4)<br>
&gt; +GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8)<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0#define GEN_VEXT_TLB_ST_ELEM(NAME, ETYPE, H, STSUF)=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \=
<br>
&gt; @@ -254,12 +259,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr=
,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0cpu_##STSUF##_mmu(env, addr, data, oi, retad=
dr);=C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt;=C2=A0 =C2=A0}=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0\<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H, STSUF)=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>
&gt; +#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H)=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \=
<br>
&gt; -void NAME##_host(void *vd, uint32_t idx, void *host)=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>
&gt; +void NAME##_host(void *vd, uint32_t idx, void *host,=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MemOp e=
ndian)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt;=C2=A0 =C2=A0{=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0\<br>
&gt; -=C2=A0 =C2=A0 ETYPE data =3D *((ETYPE *)vd + H(idx));=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt; -=C2=A0 =C2=A0 STSUF##_p(host, data);=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 \<br>
&gt; +=C2=A0 =C2=A0 ETYPE data =3D ((ETYPE *)vd)[H(idx)];=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt; +=C2=A0 =C2=A0 MemOp mop =3D sizeof(ETYPE) =3D=3D 1 ? MO_8 :=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 size_memop(si=
zeof(ETYPE)) | endian;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
&gt; +=C2=A0 =C2=A0 stm_p(host, mop, data);=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0GEN_VEXT_TLB_ST_ELEM(ste_b, uint8_t,=C2=A0 H1, stb)<br>
&gt; @@ -267,10 +276,10 @@ GEN_VEXT_TLB_ST_ELEM(ste_h, uint16_t, H2, stw)<b=
r>
&gt;=C2=A0 =C2=A0GEN_VEXT_TLB_ST_ELEM(ste_w, uint32_t, H4, stl)<br>
&gt;=C2=A0 =C2=A0GEN_VEXT_TLB_ST_ELEM(ste_d, uint64_t, H8, stq)<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,=C2=A0 H1, stb)<br>
&gt; -GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2, stw_le)<br>
&gt; -GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4, stl_le)<br>
&gt; -GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8, stq_le)<br>
&gt; +GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,=C2=A0 H1)<br>
&gt; +GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2)<br>
&gt; +GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4)<br>
&gt; +GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8)<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE void<br>
&gt;=C2=A0 =C2=A0vext_continuous_ldst_tlb(CPURISCVState *env, vext_ldst_ele=
m_fn_tlb *ldst_tlb,<br>
&gt; @@ -285,13 +294,13 @@ vext_continuous_ldst_tlb(CPURISCVState *env, vex=
t_ldst_elem_fn_tlb *ldst_tlb,<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE void<br>
&gt; -vext_continuous_ldst_host(CPURISCVState *env, vext_ldst_elem_fn_host =
*ldst_host,<br>
&gt; +vext_continuous_ldst_host(CPURISCVState *env, VextLdStElemHostFn *lds=
t_host,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0void *vd, uint32_t evl, uint32_t reg_start, void=
 *host,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 uint32_t esz, bool is_load)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 uint32_t esz, bool is_load, MemOp endian)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (HOST_BIG_ENDIAN) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (; reg_start &lt; evl; reg=
_start++, host +=3D esz) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host(vd, reg_start, ho=
st);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host(vd, reg_start, ho=
st, endian);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (esz =3D=3D 1) {<br>
&gt; @@ -305,7 +314,7 @@ vext_continuous_ldst_host(CPURISCVState *env, vext=
_ldst_elem_fn_host *ldst_host,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (; reg_start=
 &lt; evl; reg_start++, host +=3D esz) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host(vd,=
 reg_start, host);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host(vd,=
 reg_start, host, endian);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; @@ -399,13 +408,33 @@ GEN_VEXT_ST_STRIDE(vsse64_v, int64_t, ste_d_tlb)=
<br>
&gt;=C2=A0 =C2=A0 * unit-stride: access elements stored contiguously in mem=
ory<br>
&gt;=C2=A0 =C2=A0 */<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +static inline QEMU_ALWAYS_INLINE void<br>
&gt; +vext_page_ldst_host(CPURISCVState *env, void *vd, void *host, uint32_=
t evl,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 uint32_t nf, uint32_t max_elems, uint32_t esz,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 bool is_load, VextLdStElemHostFn *ldst_host,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 MemOp endian)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 if (nf =3D=3D 1) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_continuous_ldst_host(env, ldst_host,=
 vd, evl, env-&gt;vstart,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 host, esz, is_load, endia=
n);<br>
&gt; +=C2=A0 =C2=A0 } else {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 for (uint32_t i =3D env-&gt;vstart; i &lt=
; evl; ++i) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for (uint32_t k =3D 0; k &l=
t; nf; ++k) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host(vd,=
 i + k * max_elems, host, endian);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 host +=3D esz=
;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0/* unmasked unit-stride load and store operation */<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE void<br>
&gt;=C2=A0 =C2=A0vext_page_ldst_us(CPURISCVState *env, void *vd, target_ulo=
ng addr,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0uint32_t elems, uint32_t nf, uint32_t max_elems,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0uint32_t log2_esz, bool is_load, int mmu_index,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0vext_ldst_elem_fn_tlb *ldst_tlb,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_l=
dst_elem_fn_host *ldst_host, uintptr_t ra)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 VextLd=
StElemHostFn *ldst_host, uintptr_t ra,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bool e=
lement_endian)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0void *host;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0int i, k, flags;<br>
&gt; @@ -434,18 +463,13 @@ vext_page_ldst_us(CPURISCVState *env, void *vd, =
target_ulong addr,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Otherwise, we will fall back to the slow =
TLB-path.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (flags =3D=3D 0 &amp;&amp; (riscv_cpu_cfg=
(env)-&gt;ext_zicclsm || !misaligned)) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (nf =3D=3D 1) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_continuous_ldst_host(e=
nv, ldst_host, vd, evl, env-&gt;vstart,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 host, esz, =
is_load);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Use a constant byte order in the eleme=
nt loop. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (element_endian &amp;&amp; log2_esz &a=
mp;&amp; mo_endian_env(env) =3D=3D MO_BE) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_page_ldst_host(env, vd=
, host, evl, nf, max_elems, esz,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 is_load, ldst_host, MO_BE);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for (i =3D env-&gt;vstart; =
i &lt; evl; ++i) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 k =3D 0;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 while (k &lt;=
 nf) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 ldst_host(vd, i + k * max_elems, host);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 host +=3D esz;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 k++;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_page_ldst_host(env, vd=
, host, evl, nf, max_elems, esz,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 is_load, ldst_host, MO_LE);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0env-&gt;vstart +=3D elems;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt; @@ -470,7 +494,7 @@ vext_page_ldst_us(CPURISCVState *env, void *vd, ta=
rget_ulong addr,<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE void<br>
&gt;=C2=A0 =C2=A0vext_ldst_us(void *vd, target_ulong base, CPURISCVState *e=
nv, uint32_t desc,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_ldst_elem_=
fn_tlb *ldst_tlb,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vext_ldst_elem_fn_hos=
t *ldst_host, uint32_t log2_esz,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0VextLdStElemHostFn *l=
dst_host, uint32_t log2_esz,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uint32_t evl, u=
intptr_t ra, bool is_load)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0uint32_t k;<br>
&gt; @@ -511,7 +535,7 @@ vext_ldst_us(void *vd, target_ulong base, CPURISCV=
State *env, uint32_t desc,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Load/store elements in the first page */<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (likely(elems)) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vext_page_ldst_us(env, vd, add=
r, elems, nf, max_elems, log2_esz,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra, true);<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Load/store elements in the second page */=
<br>
&gt; @@ -532,7 +556,7 @@ vext_ldst_us(void *vd, target_ulong base, CPURISCV=
State *env, uint32_t desc,<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Load/store elements in the =
second page */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vext_page_ldst_us(env, vd, add=
r, elems, nf, max_elems, log2_esz,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra, true);<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0env-&gt;vstart =3D 0;<br>
&gt; @@ -719,7 +743,7 @@ GEN_VEXT_ST_INDEX(vsxei64_64_v, int64_t, idx_d, st=
e_d_tlb)<br>
&gt;=C2=A0 =C2=A0static inline void<br>
&gt;=C2=A0 =C2=A0vext_ldff(void *vd, void *v0, target_ulong base, CPURISCVS=
tate *env,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0uint32_t desc, vext_lds=
t_elem_fn_tlb *ldst_tlb,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_ldst_elem_fn_host *ldst_host,=
 uint32_t log2_esz, uintptr_t ra)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 VextLdStElemHostFn *ldst_host, uin=
t32_t log2_esz, uintptr_t ra)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0uint32_t i, k, vl =3D 0, load_vl;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0uint32_t nf =3D vext_nf(desc);<br>
&gt; @@ -800,7 +824,7 @@ ProbeSuccess:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0el=
ems =3D MIN(elems, load_vl - env-&gt;vstart);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ve=
xt_page_ldst_us(env, vd, addr, elems, nf, max_elems,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0log2_esz, tru=
e, mmu_index, ldst_tlb,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host, ra);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host, ra, true);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Load/store el=
ements in the second page */<br>
&gt; @@ -822,7 +846,7 @@ ProbeSuccess:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*=
 Load/store elements in the second page */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ve=
xt_page_ldst_us(env, vd, addr, elems, nf, max_elems,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0log2_esz, tru=
e, mmu_index, ldst_tlb,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host, ra);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ldst_host, ra, true);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D env-&=
gt;vstart; i &lt; load_vl; i++) {<br>
&gt; @@ -880,7 +904,7 @@ GEN_VEXT_LDFF(vle64ff_v, int64_t, lde_d_tlb, lde_d=
_host)<br>
&gt;=C2=A0 =C2=A0static inline QEMU_ALWAYS_INLINE void<br>
&gt;=C2=A0 =C2=A0vext_ldst_whole(void *vd, target_ulong base, CPURISCVState=
 *env, uint32_t desc,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ve=
xt_ldst_elem_fn_tlb *ldst_tlb,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vext_ldst_ele=
m_fn_host *ldst_host, uint32_t log2_esz,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 VextLdStElemH=
ostFn *ldst_host, uint32_t log2_esz,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ui=
ntptr_t ra, bool is_load)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0target_ulong page_split, elems, addr;<br>
&gt; @@ -903,7 +927,7 @@ vext_ldst_whole(void *vd, target_ulong base, CPURI=
SCVState *env, uint32_t desc,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Load/store elements in the first page */<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (likely(elems)) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vext_page_ldst_us(env, vd, add=
r, elems, 1, max_elems, log2_esz,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra, false);<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Load/store elements in the second page */=
<br>
&gt; @@ -921,7 +945,7 @@ vext_ldst_whole(void *vd, target_ulong base, CPURI=
SCVState *env, uint32_t desc,<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Load/store elements in the =
second page */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vext_page_ldst_us(env, vd, add=
r, elems, 1, max_elems, log2_esz,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 is_load, mmu_index, ldst_tlb, ldst_host, ra, false);<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0env-&gt;vstart =3D 0;<br>
&gt; diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/=
system/meson.build<br>
&gt; index 9edab1fd..52d630ea 100644<br>
&gt; --- a/tests/tcg/riscv64/system/meson.build<br>
&gt; +++ b/tests/tcg/riscv64/system/meson.build<br>
&gt; @@ -57,6 +57,10 @@ tests +=3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0&#39;test-vle32ff.S&#39;: {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;cflags&#39;: cflags + [&#39;-march=3Drv=
64gcv&#39;],<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;qemu_args&#39;: [&#39;-cpu&#39;, &#39;r=
v64,v=3Dtrue&#39;, qemu_args],<br>
&gt; +=C2=A0 },<br>
&gt; +=C2=A0 &#39;test-rvv-endianness.S&#39;: {<br>
&gt; +=C2=A0 =C2=A0 &#39;cflags&#39;: cflags + [&#39;-march=3Drv64gcv&#39;]=
,<br>
&gt; +=C2=A0 =C2=A0 &#39;qemu_args&#39;: [&#39;-cpu&#39;, &#39;rv64,v=3Dtru=
e,big-endian=3Dtrue&#39;, qemu_args],<br>
&gt;=C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; diff --git a/tests/tcg/riscv64/test-rvv-endianness.S b/tests/tcg/riscv=
64/test-rvv-endianness.S<br>
&gt; new file mode 100644<br>
&gt; index 00000000..c9180921<br>
&gt; --- /dev/null<br>
&gt; +++ b/tests/tcg/riscv64/test-rvv-endianness.S<br>
&gt; @@ -0,0 +1,52 @@<br>
&gt; +/* SPDX-License-Identifier: GPL-2.0-or-later */<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.option norvc<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.option norelax<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.text<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.globl=C2=A0 _start<br>
&gt; +_start:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0li=C2=A0 =C2=A0 =C2=A0 t0, (1 &lt;&lt; 9)=C2=A0 =
=C2=A0 /* Set mstatus.VS to Initial. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0csrs=C2=A0 =C2=A0 mstatus, t0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vsetivli zero, 1, e32, m1, ta, ma<br>
&gt; +=C2=A0 =C2=A0 =C2=A0li=C2=A0 =C2=A0 =C2=A0 a0, 0<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0/* Check the numeric value loaded from a known by=
te sequence. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0lla=C2=A0 =C2=A0 =C2=A0t0, input<br>
&gt; +=C2=A0 =C2=A0 =C2=A0li=C2=A0 =C2=A0 =C2=A0 t1, 0x61626380<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vle32.v v1, (t0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vmv.x.s t2, v1<br>
&gt; +=C2=A0 =C2=A0 =C2=A0beq=C2=A0 =C2=A0 =C2=A0t1, t2, 1f<br>
&gt; +=C2=A0 =C2=A0 =C2=A0ori=C2=A0 =C2=A0 =C2=A0a0, a0, 1<br>
&gt; +<br>
&gt; +1:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0/* Store a value independent of the preceding loa=
d. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0lla=C2=A0 =C2=A0 =C2=A0t0, output<br>
&gt; +=C2=A0 =C2=A0 =C2=A0li=C2=A0 =C2=A0 =C2=A0 t1, 0x01020304<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vmv.v.x v1, t1<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vse32.v v1, (t0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0lwu=C2=A0 =C2=A0 =C2=A0t2, 0(t0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0beq=C2=A0 =C2=A0 =C2=A0t1, t2, 2f<br>
&gt; +=C2=A0 =C2=A0 =C2=A0ori=C2=A0 =C2=A0 =C2=A0a0, a0, 2<br>
&gt; +<br>
&gt; +2:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0/* The virt test finisher expects little-endian v=
alues. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0li=C2=A0 =C2=A0 =C2=A0 t1, 0x55550000=C2=A0 /* FI=
NISHER_PASS */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0beqz=C2=A0 =C2=A0 a0, 3f<br>
&gt; +=C2=A0 =C2=A0 =C2=A0li=C2=A0 =C2=A0 =C2=A0 t1, 0x33330000=C2=A0 /* FI=
NISHER_FAIL */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0slli=C2=A0 =C2=A0 a0, a0, 8<br>
&gt; +=C2=A0 =C2=A0 =C2=A0or=C2=A0 =C2=A0 =C2=A0 t1, t1, a0<br>
&gt; +3:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0li=C2=A0 =C2=A0 =C2=A0 t0, 0x100000<br>
&gt; +=C2=A0 =C2=A0 =C2=A0sw=C2=A0 =C2=A0 =C2=A0 t1, 0(t0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0j=C2=A0 =C2=A0 =C2=A0 =C2=A0.<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.section .rodata<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.balign 4<br>
&gt; +input:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.byte=C2=A0 =C2=A00x61, 0x62, 0x63, 0x80<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.bss<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.balign 4<br>
&gt; +output:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0.space=C2=A0 4<br>
<br>
</blockquote></div>

--000000000000ee0ebd066334b109--

