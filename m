Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B441E606A31F
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 10:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbj3Sbgh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhlrs-0005tQ-Tm; Sun, 27 Dec 2026 05:52:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xhlrr-0005tC-OF
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 05:52:47 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xhlrq-0006CG-7g
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 05:52:47 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-952643d2dffso620552785a.3
 for <qemu-devel@nongnu.org>; Sun, 27 Dec 2026 02:52:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798368765; cv=none;
 d=google.com; s=arc-20260327;
 b=BUzWC3wf1jKdRZjVCKdbfUiWQRme42MLLXyuZHeW9IY/fNZIdDtJzHyIi2AJ01oFcW
 VO6QVcc+L6S8IVKQ02nePFyRNrh48ocDDqiSWDJiRzj0EgSWD97lHG55MxuRTejdjJNM
 jtPDfXss8tf9jRqYkQtQ8o7GCVb/yhRCCJZqseJlYroidcy/q+0dbLrVgExi2cAsiAlF
 ipS/zyVAOLwL8UjJTZP84aKOnEa9bMnd7aKv8KXYvzAeo9tS3+IVXb7QJNbGD8GS+5hg
 9L6WK6wnmExCpmZJZxLL7RXbAlEPVY+DAIywtqM0pPpFl7p/oF6Vhu7AGQXFCQJuDAT0
 jclA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=oBdfe8rBRhbv/pauy+ptk4CRQXXl//PSRo9VQG/vrmE=;
 fh=j9ios009rtJ/Cw9SVMi0OE+W2V1DpH45QWc8mXkmMCc=;
 b=bgx67R4HdT2Y1umVtnrfvfBJS+0iOb1TYXEZycY+ZWOv12QhxFcwdDgZv94LdcKdA7
 rVda5J/u+dBouCpeZaKrCOGkRmFLzHPB4tcNulDv9aECqKrfQNmPVrVI+MrTPlodd5wP
 0v7QQ6wYvWDrs/VGzQK/YoWHLZ3Q5R/GTLJ1FWcQlA/h8/jjrkxtQL5fCvZv4N9fFNzP
 bSNaW31Pguai/A5OkN2dg7XYkDA0msSPQoRJ49+lXxnf1g3H/3TyJf9y8mCRplox6T63
 TiO3sKTvvwtKKgTn8tYUySCfClwkI6dl2rO2ShUW6KYzze0kRoGgmvp+0NHHfyqQfyoa
 hzag==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798368765; x=1798973565; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oBdfe8rBRhbv/pauy+ptk4CRQXXl//PSRo9VQG/vrmE=;
 b=fbj3SbghIS1U2TCoh/dWosVogtej7MHY4DiOZoCk3JLuKdSQ4tr6yZl9SmJiOR3xDl
 ChiCD//qxHW+Khnf2Vu8/Qwbd41+iqTm0+tUhUJTC4pB/ttImxiYRziodPbKhvkCeXqF
 BLxuMQbsX/H98Uji1ThBInHhKHeDyOmNUknjn6o3eF3S+RU76Bd9cgfNTk6PXfv3sftV
 i/4B5iCmG1eRDyPlwlB627YdKSRqEEstcFckthsQvYvidlGgobqEH0LZJ4SRKbIeGzhV
 9iRr550Iq4fSLQcZNd7Yn/BbOJE0oI5UzCDshPLxb3B7Gy3lZgKb3vquUCUcLuXyG1Na
 rrig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798368765; x=1798973565;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oBdfe8rBRhbv/pauy+ptk4CRQXXl//PSRo9VQG/vrmE=;
 b=pHaxs7f1kgBcGJd/nIq5LntfaUzJl8EklHhUch7PAVDV30adOU9U1yBxI5jOaTlJKS
 xcEu67hv/eDpBKBWKLOuiQCu8uEPFjlIlATxaMPAVfHsxQnxheFyNSkVS2abpJtdGlto
 5jf6WdhRsDCN1q/x3P1xZYBfnsTNfgAbZpuHhEv92AiTcpVE0zcufrXCt/1lCxaflEZW
 dQhwXD4DSYNTX5dB0OdUt0m82ueK4X5x3YbAMQmIxzKVMIokde5iwegxKdpENhm15Cdr
 SUOpfn0UGwkpbdb4OwohQrFTAyvp0XmmU0kcOOkS3N8aMlwlL1pMK55BDiWhcDUiINhB
 uOew==
X-Gm-Message-State: AB4q+uHaEaxQEI4FJAExOT/a40NWBwO76k2eYI1WY8VtKgd+RBN2DEsX
 toHyPusX/mekncsAE6AB9r9r7rw2k4cz1yYyvq71OJ91NKzaSQHit181hEJogrdCUZmDoiF5g2l
 cAokZLUrTar+G4JSDPPeAtRi/FCqMZDg=
X-Gm-Gg: AZFdTZcv34P7Gi/OFUU7j0bV2bW4YumcOvkiNYrfvM6+Ietb1y4d/4VWrscwXeplqCY
 5kTOYo6YQv6pVrr03tDJLlT+1Q70PgZ2Xtf7BBM7dvPfDJRRFYTa+04JgINsNmQLQZT4uLB4RNc
 EXd2MhhZ7MWF7CFCLiBZgVeQGlY+VUcrmMxmOiXG1Ky8EAL++I1dS4JRHitCjZwaciHjn5OwMr4
 NZCr1MbDtqQI+oM7ZPPTVD2BzK6Vn4ewbdg6JdUlp5Pa1vxXKtfHXGJeT7ixRhKNNfyepQDETgG
 qKAcJImLOud15Yt/q26FihfabbNMDa9Uo3kyahrG8H7TZEFQ6eXvJvcu5gyXexlNaHGHIqyG8YJ
 dRVZaka3TRgdeEnEWS5L3lXD6vB9/F4RTgne2ngB/Dz4zG+mJ1XmNXLphZCpjS7gwLVq2ZW7QNL
 nFeIDpiQ8zrGMztOhBjmjHVSRSjx1C49Jcrd3KVVV1aoWtK/QsnCQ7/t0Ap9XKU/0yB7VqRwutA
 fO1
X-Received: by 2002:a05:620a:4546:b0:94e:82c0:d115 with SMTP id
 af79cd13be357-9562b553216mr3129749785a.26.1798368764588; Sun, 27 Dec 2026
 02:52:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119230205.4744-1-philmd@oss.qualcomm.com>
 <20261119230205.4744-2-philmd@oss.qualcomm.com>
In-Reply-To: <20261119230205.4744-2-philmd@oss.qualcomm.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Sun, 27 Dec 2026 02:52:32 -0800
X-Gm-Features: Aa3M54ruXx410gcfHw2Z9mjk5TyVALeAj-s7_aiPPMNM0FIQifRsR4d1mwTGBVM
Message-ID: <CAMo8BfLfgqcvJuqNH=X0-eS8EKq_4E=E+7kpN1v-unPvmjh0eA@mail.gmail.com>
Subject: Re: [PATCH 1/2] target/xtensa: Describe RER and WER register operands
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Laurent Vivier <lvivier@redhat.com>, Fabiano Rosas <farosas@suse.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=jcmvbkbc@gmail.com; helo=mail-qk1-x72d.google.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_LOCAL_NOVOWEL=0.5, HK_RANDOM_ENVFROM=0.016, HK_RANDOM_FROM=0.998,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-1.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 3:02=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> Supply the two register operands missing from the dc233c, lx106
> and dsp3400 ISA tables. RER writes its destination and reads its
> address; WER reads both.
>
> The translator expects these operands and otherwise consumes
> uninitialized arguments when a guest accesses an external register.

There are two issues here: one is that the translator doesn't check how
many arguments the core configuration actually provides for each opcode,
the other is that the specific opcode in the specific cores that are a part=
 of
QEMU actually violate the translator's expectations.

I believe that it's the first issue that is more severe, because it affects=
 the
cores that may be imported by the QEMU users.

Also fixing the second issue by changing the core configuration doesn't
make sense to me: missing arguments in the opcode definitions likely
mean that the opcodes weren't implemented completely, so when
there's a mismatch the translator should issue a diagnostic message
and an invalid opcode exception.

Let me prepare that fix.

--=20
Thanks.
-- Max

