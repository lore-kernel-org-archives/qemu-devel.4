Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FD4606A335
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 20:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y3acewvo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiHfv-00057v-Jn; Mon, 28 Dec 2026 15:50:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexivanov@google.com>)
 id 1xiHfu-00057h-1d
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 15:50:34 -0500
Received: from mail-ua1-x92c.google.com ([2607:f8b0:4864:20::92c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alexivanov@google.com>)
 id 1xiHfs-0002se-4F
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 15:50:33 -0500
Received: by mail-ua1-x92c.google.com with SMTP id
 a1e0cc1a2514c-990703f817fso2673517241.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 12:50:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798491029; cv=none;
 d=google.com; s=arc-20260327;
 b=hNMAHVfAtajegpmsOzNk5/Go+zndDoRhchUPJ0378AqkSuXY9Wsn6HHFPddR/UnGgx
 kp8kRZ3KY4qOgQxHJsW7/dgL6UebozDpenA+XDl2+0X8+Z5FqfN8mq4ht4ZRY2iOkqFj
 NKs8zlhHsUNT3vP7Q7RK6hBiGnM61kfecEDz6EkJIo1wRadIqsrR9TIH+clo+dOxRS9r
 YWbM9FL52e2RmjusKpDC7VScLLmp2GiD+y2B3FVnawfRMnDolPS3FEzps9Pc4NoISz5g
 3BvaCbx8L3ed0t+Wl3zYiBukZ9hVseSsoMTLbQicjihDS8zxwu+SSPMJwq8y1y7XbtLU
 hNcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6GN427bWoMWxiXva5Xgl9Uggm7QFXduR92Frh9gfvjE=;
 fh=Frm9Xvm2yspXdzHeVvD1ewSJ+5Oj/OH8g187cdAAs5U=;
 b=ELd8if1K53ju/MWyTWNsBqu44m+HEmQQv1Sdaz0pPp+SMcNptPsPxY5I4oR1wqKq/K
 JU7Yxmb98buNWsKvPF/mM7XQZKLT5vMRtF66NJs3BoFazIulQcJCADy1uDh7t09GSw5T
 qbn+V55nMCwTgN5DjpGFj0Mr+12hyZSJurBshsuu0F3zEVzV6HBN8ZAtJPD8BsenhzRB
 NRo+a8Eh+0qK0mwLjgKrm4B/iXE6zhAZqPc8uiHmLhbBJXesORtDQolcnB7Xoe2kfbpq
 xG4nTMoFb+RAXp4AUfqqjeMWNc18RDUOvXFbeh56jalk1bmT4Pfw2VulinNrTwOrAgz5
 yolQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798491029; x=1799095829; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6GN427bWoMWxiXva5Xgl9Uggm7QFXduR92Frh9gfvjE=;
 b=Y3acewvoyXsbur7oKqNV3tPlOz3mN3LT9GDs7Oj10SWf4czfARG8t81buYjXflbJw/
 nQNVrawD2+wstZywPKebdozZKSQVI4DGV77qaXRM/n6GIYvpMBFAxkEx+aBLjyUyqyvL
 zYULv2TfP/7/Z3So7F85ee3/XDNYRFG2xhcZMdZHssm6Sz+G5xSnirqsQ+5U/vPfNbDK
 4ReHhFQ46AeFgfKspJtbjgM1e5LAWTIPTa0KhDxm72x3ooqgX4z5uAAAI/MZR6EwNk7J
 xDwRL6BxMVvNgcnmiEZv4qUc0x32U66uMi9QpX2FVS76cnOvkmsjA8fCVfIHrrMe55Yf
 YAKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798491029; x=1799095829;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6GN427bWoMWxiXva5Xgl9Uggm7QFXduR92Frh9gfvjE=;
 b=oyuUJYTZnyWIjh2HWpsyoKMwhZpVux8//OTvGy7i40PaXO6fsnXY5D82JWf5BzNkiw
 34Yn+RGFB1Vum5QxyZtPE+KwK/JarA+OXhNOKNw01IE5+jWOQoFzk919ZU94J53SFSYY
 +bfgc52+h6qcadXyjErQyOquYGfQHxU1WbiYfrTi8IC/YAWEVIIhVaxLyGVAMAbxeeOA
 /KjwnEEh7HzmICniRuJKiQDVt/Y77lN1GkzJg0qfug11lSFtM1CXqFi2lyZx6/q7Rx4e
 32RRuvIfrhk2ptSZ9ybRLjVf9WE4mj0F3Dd6b6pSZvoNMZJLVaAuGdvg4cGcobbgpFKl
 r7VQ==
X-Gm-Message-State: AB4q+uHJl6zSt8WGwa68DS7pNSj8KGM4/ywgBCdrHdf0G1fPQEAVHqhc
 edRGDWuw9b7mOhRvYgMCUmy0OcCOvbcr+O2AG2NNna8Xs+7xe/h2eAcAX1UjH/2xL9KAh8n8O2y
 jLbBlBzlfZrd6vNgVp1O3lbvHsgZrKahvu6HDxtr5
X-Gm-Gg: AZFdTZcTtEL0q81lINCQurfaGVeG53ZTT4F0OyFk8k873EIVM7KSw2kI+hbvwVaKc5A
 huDTMkUa3WCB/wxa5Eo1Hfol65i5jtwvqUqoUviCGttG8b56I2AliCA1rUnUj/SDnh3AaTuFKX4
 B3FYBBqHIiCYBcV7XpI1s7dtB6LzkxCCb3vhsu1lI/Y+Vz0QlTvWMMxfJVI8aB5w7Re3eqKsk3Z
 pRqSwmhvK6oVYiwMxH57+b2n1kP4kK6/akHJwqfbaLR+fv68FqUVAIrObRTSmkhpOoprdEZF9Q3
 m1H/BxxdBtYdlm8dxRxAa8Gm5NwUAPrblwsg2DIxHHKJY32B3QCio1OyPJoYJzsRcMfDttG9Ej0
 uxmwZL4f97sUkEOpLwc/cbB4+J4AqKhOs4VaPmaSIbOMmKHBneF+x4L1ibtLbNuKNqGJ+zBuAFn
 cmrkGM48vODTkKSw==
X-Received: by 2002:a05:6102:292a:b0:7dd:7711:6fd6 with SMTP id
 ada2fe7eead31-7ddc003a82fmr5981899137.24.1798491028851; Mon, 28 Dec 2026
 12:50:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225163135.3822200-1-alexivanov@google.com>
 <875wwhktjp.fsf@draig.linaro.org>
 <CAG+10Pd+ixSECVnBTzRv9KHxQJC7GMPa1_AxCEzuoTVsR+nHWQ@mail.gmail.com>
 <87zetsjogz.fsf@draig.linaro.org>
In-Reply-To: <87zetsjogz.fsf@draig.linaro.org>
From: Alex Ivanov <alexivanov@google.com>
Date: Mon, 28 Dec 2026 12:50:18 -0800
X-Gm-Features: Aa3M54pAe3IJ_geDgh3LOxJm-v5H_TRlvD9xbEOvoCPyozPh3xFkjHVqlG20gG0
Message-ID: <CAG+10PcgoJ4=PNc-_gZNOqnWDrhTVtri2B9HA1E4GrbYXA54ug@mail.gmail.com>
Subject: Re: [PATCH] accel/tcg: fix counter underflow in victim TLB accounting
To: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org, pbonzini@redhat.com, 
 Yubin Zou <yubinz@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::92c;
 envelope-from=alexivanov@google.com; helo=mail-ua1-x92c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

Thanks for pointing me to the IntervalTree implementation.

I tested the same standalone Cortex-M7 reproducer against Richard's
tcg-softmmu and tcg-softmmu-2 branches. Both resolve the performance
issue without my patch.

The results below are median host CPU times in milliseconds across
six runs, using the same guest binaries and QEMU build options.

                                              Conflicting   Non-conflicting
                                            0x2000ec00    0x2000f000
Upstream (096b0687e608)         1330.18       25.85
Upstream + my patch                   25.83          25.23
tcg-softmmu (af59ee4d7bc1)        24.88          25.97
tcg-softmmu-2 (492817956f6a)      25.18          25.00

I also verified that the sequence of MPU register accesses was
identical across all configurations. The maximum TLB capacity
observed with the IntervalTree implementation was 256 entries,
compared to 2,097,152 entries on unmodified upstream.

I tested the tcg-bp branch (aaca5d2bb8c8) as well, which still
contains the victim TLB and exhibits the original slowdown.

Given that the IntervalTree implementation addresses this issue,
would it still make sense to merge the smaller accounting fix for
the benefit of existing stable releases, where backporting the
IntervalTree implementation would be considerably more involved?

Thanks,
Alex


On Sat, Dec 26, 2026 at 3:00=E2=80=AFAM Alex Benn=C3=A9e <alex.bennee@linar=
o.org> wrote:
>
> Alex Ivanov <alexivanov@google.com> writes:
>
> > We have seen this a few times on several simulation workloads. It
> > depends on the code placement.
> >
> > I built and tested this standalone reproducer against upstream QEMU
> > 096b0687e608, with and without the patch.
> > See the workload source in the attachment.
> >
> > Workload details:
> > Machine: QEMU mps2-an500, Cortex-M7, TCG.
> > Dependencies: Clang, LLD and qemu-system-arm. No OS or external firmwar=
e.
> > Operation: Enable the MPU with privileged background access, then
> > repeatedly disable MPU regions 4=E2=80=9315.
> > Iterations: 50 rounds, producing 600 MPU_RASR writes.
> > Variable: Only code placement changes between the two test cases.
> >
> > The key is that the instruction page and MPU registers compete for the
> > same software TLB slot:
> >
> > Address                                         Initial TLB index
> > 0xE000ED90 =E2=80=94 MPU_TYPE        0x3B
> > 0x2000EC00 =E2=80=94 conflicting code   0x3B
> > 0x2000F000 =E2=80=94 control code         0x3C
> >
> > Median host CPU times across six runs:
> > Conflicting code placement: from 1,371.75 ms down to 25.28 ms with the
> > patch (54.3=C3=97 speedup)
> > Non-conflicting: from  25.61 ms to 25.53 ms
> >
> > This independently reproduces the 53.9=C3=97 improvement reported. Than=
ks.
>
> We are hoping to remove the victim TLB this development cycle in favour
> of a full interval tree covering cached translations so it would be
> interesting to see how this test case holds up with the proposal:
>
>   Message-ID: <20261222110135.3769238-1-richard.henderson@linaro.org>
>   Date: Tue, 22 Dec 2026 22:00:43 +1100
>   Subject: [PATCH v4 00/52] accel/tcg: Use IntervalTree for breakpoints a=
nd
>   From: Richard Henderson <richard.henderson@linaro.org>
>
> --
> Alex Benn=C3=A9e
> Virtualisation Tech Lead @ Linaro

