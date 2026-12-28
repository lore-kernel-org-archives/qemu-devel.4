Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10B1606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 18:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyUhpGQY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiFKb-0001hr-LR; Mon, 28 Dec 2026 13:20:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <edgar.iglesias@gmail.com>)
 id 1xiFKB-0001TE-2l
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 13:20:05 -0500
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <edgar.iglesias@gmail.com>)
 id 1xiFK9-0001jQ-DD
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 13:19:58 -0500
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-3ace304021eso53360031fa.2
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 10:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798481993; x=1799086793; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iVorNtE5O5/EvLB7q1niHZiwDUtE1w2QuQF9fVgf8AE=;
 b=LyUhpGQYF8cbf/yt0iFShFG2Hb1+UQJdebjHDZgKUOvG5ARRhzjx051CWpTQElcdMB
 AsM9lpQpcm2vQwYkMV5vlGRrP1SR24bd+ADklRL6yIREDJ/7uQYbWVPaMX+TQEFUc+IX
 QInwFJ2GXo3N9ATHFVIe643vOfxLCgAW4Ky+KaL6pPAfBOjNzk3mV9OM4Jpbj064g7/4
 sLKoPZ6qmz52O5HSGcoEk1fQAHP9Ols+LXZvIqSLHjBuedReP6Fi1zui5+1dqg1I7phe
 TlXwnUXnH3tz6x9XP33/BVLc/k3gOcj+dvK8YuuV6nBNIVKJ6kzoL6GT7wLCK/iZU44d
 IgGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798481993; x=1799086793;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iVorNtE5O5/EvLB7q1niHZiwDUtE1w2QuQF9fVgf8AE=;
 b=inSZ5r0iOObGKDNhiwCQ7apTkf8f3zp/6zCBy7PlmAZowUrolO6c7yDWhJcEKkGEXT
 ZthG9kfk4HaOGIfSUJsw7FbZZJ2FSoX1b7W1RHG8alAtSCH44r9ZH27up7sEX99/v3Td
 BDW9KK5BGgVbmOuTRhpkcK7uTJD6uNDxMtxsMPm6qm3Lmm3TZ2kOSp5fTUFb80Vh2OuE
 1LRCmCYQRSEs6k4/P1aGSPFp5XH+2kIUjIqW4bZkEP6b2jNKtc9SPUnWeReYnVPnyYQz
 WwC7tc7KevlnWXnRB7BSomjBjjAQcjlAOfMNIXNVku+vAFXrD5+9zLZNmPlvT3jnpF8k
 R7gg==
X-Gm-Message-State: AB4q+uEpayImxnhS1mNYtpBTuCudbWYf+xb3yXY6L8UV2hLJYAeeKrzq
 fXneUNRiTkOl3Ij2hzzVT1O4hv4jwjMd8J5K4wZVf6HbdPAvqI63tad7
X-Gm-Gg: AZFdTZfajA7QSPy2JZzhPV5vWtXiyiC3TGIxnfZcCQ1751tXb1HVvyNOzLlu+mxRrKg
 CrZk2w/xuxiOMddBUeZtqOB9ZoVtJrnngfiw7F7V+wKYVhkKh8o/v41AnqgPNn61diLNbqGGxrY
 gW7jc7klG2OjqDPTJq0hCMtkJvzIbhMWGBkxv5g88gSF8MmGtbC3XpqSoCFFZEIgSroYw/cLQo/
 B8+uUGzt6bgW9mrcTEWJ5inr+ggh5RljUptyTWDBXk/DleCIPLf1nbziO6VXLcq/5//gejdE29h
 tq7mwjrmmvloGHG29iKwxcRbhjSuebvE47PYz9kalpLYC9IKwjyInvYyKjO/4cMdIanaqaBBJMW
 PfKS0NGEsgy1QPNx6fYvEx9RSc8xRqJj47Yg05ZTgZpYrHC5fNVaeGlLk3/hmzrZ0uqLGf96q7o
 kzd53eGTFd5wjJgLE2/PQfgSZQraVlU0hk2Joh2V6PxldFi1Mp2tAADDQyWFUxmkP8rrekavX5r
 WBzyo2f4ZgIMphHzImxakIJO51cUBqbQ1aRrPWV5ksTo0TO0IjKJRo4DScmLLPsaiKRFE57N/6/
 WFXt98banYMoqSO7JiPeIG5k6CX3bva9rsQBQCNiLYQ9DEc/P0PqH8DsjjCN35kIA1uW6ZRQ5VX
 T1zCFqTol0mo=
X-Received: by 2002:a2e:b8c3:0:b0:3c5:33f5:e74c with SMTP id
 38308e7fff4ca-3c533f5ea5emr32138891fa.18.1798481993200; 
 Mon, 28 Dec 2026 10:19:53 -0800 (PST)
Received: from gmail.com (213-67-3-247-no600.tbcn.telia.com. [213.67.3.247])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c6a0bf3e2csm28691801fa.29.2026.12.28.10.19.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 10:19:51 -0800 (PST)
From: "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
To: philmd@oss.qualcomm.com, luc.michel@amd.com
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 francisco.iglesias@amd.com, frederic.konrad@amd.com
In-Reply-To: <062de01e-0b9b-486c-920e-27612cdedbfa@oss.qualcomm.com>
References: <20260710072348.3575-1-luc.michel@amd.com>
 <062de01e-0b9b-486c-920e-27612cdedbfa@oss.qualcomm.com>
Subject: Re: [PATCH] target/microblaze/translate: fix reversed load/store
 translation
Date: Mon, 28 Dec 2026 19:19:49 +0100
Message-ID: <179848198923.320994.16103395154096442321@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=edgar.iglesias@gmail.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: 16
X-Spam_score: 1.6
X-Spam_bar: +
X-Spam_report: (1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, FSL_HELO_FAKE=2.696, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Jul 23, 2026 at 10:58:30AM +0200, Philippe Mathieu-Daud=C3=A9 wrote:
> The tests in our CI didn't catch this problem.
> Do you have an image I can use to test your fix?

Hi Phil, Luc,

I just ran into this again while running some of the MicroBlaze
tests in TBM [1]. Looks like this fix never made it upstream.

The failing test is check_reverse_load16() in
testsuite-microblaze/check_ldst_rev.c. The first lhur clobbers
the address register causing the second load to access the
wrong address.

I can reproduce this on current master with both big and little
endian MicroBlaze and the tests pass with Luc's original patch
applied.

Phil, I can send you a prebuilt ELF in a separate email if that
helps.

Perhaps we could pick up Luc's original fix and do the refactoring
separately?

Cheers,
Edgar

[1] https://github.com/edgarigl/tbm#microblaze

