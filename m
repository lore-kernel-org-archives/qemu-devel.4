Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6176E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3zLaMlT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiak0-0004HA-Hr; Tue, 29 Dec 2026 12:12:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xiajw-0004GQ-6R
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 12:12:00 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xiaju-0007bq-Kv
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 12:11:59 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f2a3f8942aso1357136b3a.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 09:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798564317; x=1799169117; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PdbhihpYLY0oOUe8plpjLQMEKUu1Zse9zf91DUJwWnc=;
 b=i3zLaMlTM6RXpPPEDcQK5RPAhm6qSCRHXshkYw9BirLlFIafNdSHyH/hzAx0ABVcEg
 qBpruNaTl/u4/ifiRu8TUgkp3wHvOdJun8YNhu5GHBAREpvJVL6RTwrI6JBPKMDCWXFl
 xZm01PKWEgUoOfaC4z0NqcrjYtdnb7sQ1yyWxxCjtbgzTCzenQiqbPMlLlyrQkh8EgMZ
 nEGKMjoXZooImitUbw3U1/lDPTrBEcXmEao7uQUMobLF8EZaFei6H0Sys8wqSsbOOcR4
 pj6/uD445LywRS4zzlIKT3N7/PMBqzP+eaxaljZSQwFjLpdilBN8AeStkFy4NP4W/6nu
 MiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798564317; x=1799169117;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PdbhihpYLY0oOUe8plpjLQMEKUu1Zse9zf91DUJwWnc=;
 b=e9volDEPmM7uoDbp5qCs9uRSsJKuijWmElMuFydxolV/oGhRZ1zsB7hbkfqgJF0oG/
 Pot1OG8OqB1ruSY+qYk4DTePQYZ28SF1aFYg+HiOOX58WsnNEgL2xoQ4IzUiaQqZHpHX
 2RtQyTwzknFGoOyXjzZJORfVLqPHFw++Z5clGP9RU11Vgrg4ScOumBRIpLSRJBd2gcn1
 Z9tfASQzDJeB4c3+0v+H6Jm78T7E7hjfkXVmvJoXceWyx/PsaYr/SQieSdECPWQYDAS1
 rK/l3flpw8b9x7T9B7zOA6Wp9Veb9A06ea/AuwXVOUouSVRRf2jYYs5Hk7TYN9B1a97Y
 tdzQ==
X-Gm-Message-State: AB4q+uGtie2oma0zIYkuCJPT3lGahxcpRFVwjrHyw8bkOvIJ6T0YbeA2
 OQxr9UDoJnBRqctFHCFIGGEFNfSRKE3zisl0tR3mrAm6y+T4DTJJSdLF3rRLHgkB
X-Gm-Gg: AZFdTZcUAAZ01SEIIQVDqyHnqxkJ1mG7P1AEwGP+k8/w0mR/eLzHNEGXxyuKK2d2QeX
 L2i0k6iXZUJPSvyYwm+0R/E1OYZ6FEEDrQBXb4EPHvg9+QTdrg4sTkYll/bbdw/y+o03at+bcns
 hBgxXOHJ+Z1j/sAZjU+q/De8LoH92KnY4S8N6Zn75jaKzM2F1lebxYLk3dR1x9lN2ccDAEvIFwp
 XUMrPo38gtw5dH6f3Z2Dl1pl9bTFssfAy+aeLspTJ4WyUfHdbIAHHvgmeJs4GsSIAvc9/5q3rSr
 FrCa/3MhCHNvpNPbbPwn48POJ7iWTuAIu4l5IwVaFxVapnTW5lmTYlzahS/2AEqOcr64FjrY0U6
 vglbgQKN2yIXTubzV/TQVMrxRKA8HSaQJTLAUJFAjydMXp9qXZfIAZEmDZx6od4dci7lW3N3A/k
 kcYDOeBQDm75p746XI8Bx7uwfvR35FROsCeMXBH7NZDKwav71silCyEkeQDAoPvrH5QwYk2MSCV
 5HBkMDxFHjBUmRW3FoWH17bRVwUjhEnWsrrbFpKDnwaruok5s6oZSQgdjHXPzEiwgc8o20bLPXd
 jDOq64J7CY1Y0IuDCJOk+o12j0cNjLITkCRo1hXC39Ocaug=
X-Received: by 2002:a05:6a00:9504:b0:8e2:1ff5:131b with SMTP id
 d2e1a72fcca58-8f274dd61camr19241398b3a.29.1798564316697; 
 Tue, 29 Dec 2026 09:11:56 -0800 (PST)
Received: from [127.0.1.1] ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628fc32sm22900837b3a.49.2026.12.29.09.11.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:11:56 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org, Michael Tokarev <mjt@tls.msk.ru>
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, Alex Bennée <alex.bennee@linaro.org>, qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PULL v3 00/18] Linux user updates
Date: Wed, 30 Dec 2026 02:11:53 +0900
Message-ID: <179856431368.2535422.894450792550683833@gmail.com>
In-Reply-To: <cb7ad3f2-d074-4a9f-b31b-e24accc383b4@tls.msk.ru>
References: <20261220175217.13751-1-deller@kernel.org>
 <cb7ad3f2-d074-4a9f-b31b-e24accc383b4@tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: kpatch-send.py
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x429.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

Hi Michael,

the two that carry Cc: qemu-stable are the ones where I had checked
which release introduced the bug while writing them: the
getsockopt(SO_RCVTIMEO) regression (08dc3e240fc0) and the 32-bit
msqid_ds layout (9e3df3019d21), both introduced in v11.1.0.

For the rest I had only the Fixes: commit and no release check, and I
did not want to tag on a guess.  I have checked now:

- SIOCGIFCONF (059c2f2cd773) has been broken since v0.15.0 (2011),
  pidfd_send_signal and si_signo (cc054c6f139c) since v7.2.0, and
  mprotect (7bdc1acc249b) and mremap (4c13048e02d9) since v8.1.0.
- The setsockopt filter length check (f57d419241e7) goes back to
  v1.7.0.
- msgsnd, msgrcv and the setsockopt argument check (01b2aaf181d) have
  no Fixes: commit; that code is older than the current releases.  The
  *_STAT_ANY support and the second mremap check (b3046aed21d) are new
  in this pull.

So there is nothing I want to hold back: please pick up whichever ones
you think belong in stable.  That is fine with me.

TAKANO


