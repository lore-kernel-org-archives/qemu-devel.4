Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D1B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOii6Z86
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiZPU-0005G1-GU; Tue, 29 Dec 2026 10:46:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiZPT-0005Fl-Ge
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:46:47 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiZPR-0001Ou-ON
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:46:47 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-33fb4680717so11975811eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 07:46:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798559204; cv=none;
 d=google.com; s=arc-20260327;
 b=MLTbLSg5LRMUM+/OgAvzm6QFTY3WZzG8VSfitTCGni7fsojWywWA1rdbHOErEg7mWS
 jFk3QsTkGDvo5WR0/2GYdHFClvfQssMPl7WtrgDbcWJCtjHyXRQkD2fK3DQMKvRCV9Z/
 bdCw7mcebPpkcDQFY28SYXmJ05Yo+pS07p0iO+cbYMo55eQYY4fA95KenkakGMCnFQF9
 Q3HkjuY1GTn5Hjg9x6mv45svy5fjXGNc+7ouwns9rBSavwoE5ff4rY08ffALlZnZsieW
 UVNuXfacPbeJofb7Zhm6n80KImG6rQJSPIjXkqgRDCSZQqWF2KOpyJHWlpwQR4l5uwma
 i32Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zexDHzr5qQGhUZ5P52/Ull5UxRwB80fs/8YzLl6lJAU=;
 fh=gHf00iq5vRadGsbsQpS52LPov5Bf6joNKbU/cys29Ko=;
 b=OmBd7BA7eRozX9A+rLfckq1XaYCzO0iGmHhgdVWoNIIdlEPCM1CG1VLX5riip11tR0
 q01vy+/XBqHbfo4CTFxu6dY8g6yVMMXCvKce5zaevnp3HSXaLIX1aO1KuGseb3FM6fMe
 bsT5k8KF9XCLpXeOD2LJT696UCp20JCX60LeHn+7qcH5lxd0GEZEuI9iNzDfzD8B6rnz
 EaqcXaRoFVGIZfvJ94JnVQHjddJtiSTjsLPVC346CPI0v207Vdpjcy6LGEdPo4gzG/PL
 Ymm4IANoWCFoUx6nVO2qQGgmWhUpfvfgA0ukw6fe32lhPArpVa4qwp6yNUuuyMAkGm2j
 OpeQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798559204; x=1799164004; darn=nongnu.org;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zexDHzr5qQGhUZ5P52/Ull5UxRwB80fs/8YzLl6lJAU=;
 b=ZOii6Z86HkR5mCNs5QHYJNKzHc+ayv+Wtbq7V/0GFkWnHkIUbnEpQ4ROsyMVG7MUhT
 Sg5xaLV51YupDJxW8SSSbXAhuonSlSv8ifoghIqK8DKrSI8JZm1acoPpWQ2K0/bWmeaW
 TXgsBPgcpoX7Ln5RGgHTycaToOzprqFMqsHqp7sBGKl0Q1lmGuuljlkrLGEfKe7RL8ky
 vlDp8wfMLitLdSaoeFYeqQIVGMe59CMUfLdQQO63t8CJg+AN3tOWvvs9HAByxPVHqZjZ
 AckiFVbLwl4t6bF9u9kfOrmJ1Y6Rphw8PqoRijfRXm4fuyEi8mvlDdFpH6eMY4CQC9DI
 6vTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798559204; x=1799164004;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zexDHzr5qQGhUZ5P52/Ull5UxRwB80fs/8YzLl6lJAU=;
 b=Txqs6iEHwzgVOzsZ8a4hZqeDrBHpAdTwDSEDmmwL+1IbM6Af1OILN8cuk0ixx4S07g
 5EKbSl9RGhcfn2Cmej3JtTAtHUyzA3ML2tzO1RKiwM+j7X0R/Uf/IotbziPEjqJv7hfa
 kJz9bUentzm1V8lWck3sqqAzxEmgwGxbVgOzYG11zn6M4KsIpOqYDzUYBI+N6Rvu6B9S
 NfTosXNFUvuDYGb1UrvsHvyQn7rizCuN1Pdm2hDwAjfADulULzsTxComd7fp8UTe7iQ6
 6uqkNbhtT/aKwJJJMmb9IhyyosyuduKA4O+sJwsY2p3/Vj1ojJ+N2FY39xgBulCxR5bk
 toUw==
X-Forwarded-Encrypted: i=1;
 AL+hErF+hJsNNCbuPpYuiT9u2As/22ir0NVSLGx09Q4qXIRdFycEn8cLrPI20ehEM3kdKBPHJt9LAsemjqi1@nongnu.org
X-Gm-Message-State: AB4q+uFAOYlJs8rI+bzMown2DXk0AxYt64IsB06g/iq6beamce3ELuIM
 hr7MQbaf2EHk3K6XWLVQyWWFg7yplGrx9VTzVA/Y+X+ZJWTskkC9JnLmycL5ma/yxhHqCSIzDlQ
 lWNZP1kJTQAHdnzkm44zMGmFEt19bOyo=
X-Gm-Gg: AZFdTZcxycWjBO17FqtfRHY0P5psM9ofMnqc7KcBQ60jjIp8friIc0w5P93MDbncGom
 BOldco8TPLmQdd/AchQMUR7aWrtxaNmT21Rn/J0G8q+EaXOOA56eqD09trMfC8g6FTEHyQsZYWM
 EIhXGZnoynLKKvc1AFaLz8wdJrXQNZQTVZEiiS7CMwXn7lKnDBRwF/Asd/nN+2qWjw4uy+PQFin
 Nmvu52w/7z3hlNYn6D58eOmAHHRbN+oZOXNwyqjsnmVTl/Vpgo7WBX2tmEUIliBjNaV1CAYujSj
 5InzWWEsZd4QS4+kRIFf8ahz6e2PvfsrWiR+j3kGMIn4Ew/sAQF4rgC2y58T0m9Q+czLutYAp0J
 QRt35Ju/5D9u7AkixIcJ5ftenz4Zii/zOSfewk/eTulljXCcxIJXgci/CcQWnhJCHS5FrJ0z4Yd
 yUG3CIdQbhFdxh+gnu
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id
 5a478bee46e88-38b27aebe58mr34154465eec.28.1798559203795; Tue, 29 Dec 2026
 07:46:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-qtest-accept-clear-timeout-v1-1-779678a3cc52@gmail.com>
 <azPFHJ1NS2KINL30@tulp>
In-Reply-To: <azPFHJ1NS2KINL30@tulp>
From: Tim Pambor <timpambor@gmail.com>
Date: Tue, 29 Dec 2026 16:46:32 +0100
X-Gm-Features: Aa3M54piTArdmiiWL0090HqJniP9hVaG98HQ6dEg2xfq1WVZy7c1166goCRC5Ds
Message-ID: <CAOX+r5_7p=ZWXg2=oGuSM3S4VdARjpr7PWEhKQbso-epdFCMKw@mail.gmail.com>
Subject: Re: [PATCH] qtest: clear SO_RCVTIMEO on accepted sockets
To: Roman Bogorodskiy <bogorodskiy@gmail.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Tim Pambor <timpambor@gmail.com>, qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=timpambor@gmail.com; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 3:37=E2=80=AFPM Roman Bogorodskiy <bogorodskiy@gmai=
l.com> wrote:
>
> Hi,
>
> I have a similar change in my series which fixes all the test suite on
> FreeBSD [1]. Specifically, that is patch 04/10 of that series.
>
> 1: https://patchew.org/QEMU/20261223145742.35177-1-bogorodskiy@gmail.com/
>

Hi Roman,

I had missed it. It works for me, thanks.

Best regards,
Tim

