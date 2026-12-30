Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E95606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 04:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weYL4k3f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xikpv-0000Md-0h; Tue, 29 Dec 2026 22:58:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpt-0000MA-L5
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:49 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikps-0003Ni-0G
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:49 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1d854b2c2bbso1143709c88.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798603126; x=1799207926; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DgD58iZ172W1ZGP9vYeUJ9FDBnjcowPa2PdpFqFZU84=;
 b=weYL4k3fzddRItB7RGdiC/hR/rH7Js3aVU/pnhYywiJ0pwUXNtp/ZfLecXWqwSSbqa
 oyzwC0F8iXfUr+VnGla6KD7o64dgAz6aVHMY4WD/oDDaR548tmOfOuxJtjK8kpM+qmql
 IO4mnLoElqH0cK/FnWL17LqDkXI83C+2njL1JviJe9JMGrVHsT2KDEDD96KNsSdmRML9
 gdA2ICkEc4m95+NLZVA6gfpbu516V4F7iLa0ljURAQqC7xHXBmCXF5UwPSnHwdmg47Ga
 au/Bi/nXXFu5dHqIvlxLASGJ664X6DwX8XRX+Af7Roxr/8lo94YP5akVBS6kwPFofxnv
 DpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603126; x=1799207926;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DgD58iZ172W1ZGP9vYeUJ9FDBnjcowPa2PdpFqFZU84=;
 b=1OF4EC//sluPC5U6SpBUA9mWV6IzkaN8b9OyQ3hiKyucNKfWZ6br6nSBEdegDk/i4Y
 Fw9TudjJWxemlVporKJsiuZI+EuXpVdJZ642zI9qwaqGsKwzevn3OTU0mTm6nwtK2pkZ
 E6mUygpBv84lHEUOMRux4CEXvn5FNwFhRtJnvhAS0phZtCN/jC6tsYkZbEeWJlXrM1KW
 hCDceS+HbqO9P1m277ce3yf8Ndc8v9hMnjY/XhNVWXmAutBHocoktR2QE2U3LmogeHKD
 d7Gg7ki1dP1g6lmrU4iMx++Lw7HHnBqUOliuC71Dor6W6n2gKtODCMByH6zLTLNtaDo9
 pe0A==
X-Gm-Message-State: AB4q+uGTmdMMtzsQu+9inQMd2moGXussgWdKe6eP0WZapjm9PWPVGTL2
 Gfc/uvrKrDjE2hPzVdOKOtDSgJiIMe/Tgz0mFI/6v42qhmW4nG/+dwT5EIrjtw==
X-Gm-Gg: AZFdTZf118aYpvG2yeMxjlIZgEBcs+mlLDMC0VDqwlhw4apdR3p5oHL472FLqnFkRS9
 GHFnIkMzesB/S1i1tCYC+RxjVU/r/46BV2n/EiuXBWeBy5j1y5GgBLkPM5y44eypcjXrbHIdfb1
 a0TlJxYwGUHsM4p4eZAzZMu/g+hXPRGV3CEmZcDwF9Y3f5plYKb4ARkxZ/yoLTgr3dFd8oA03ZA
 6pnRG0op97h6wngcqVr1VCiuDt+MVNP8SZYhfJ2p2WcHOkrty/5HUzB+91qTLmFYpMramVPFGg+
 OLnRpLwT0axr1ZEK42EEpHPnnzJbhqdj/PXls9ftcK10Q5+3YkSw+ykgvPLfxUDWn2+AJxldaAz
 grXFQge38ITuYL1PMyvwt5lTrC82h91GfpGPAJsTtMY0M3EWo8xG4JuOBPX+B9MSwZWeM2AZg6E
 VGt/G3WayTTttNIJImU5OO5IUo+keVWA6P11i4Hv3BvosL9etsAxJtmkFnphaocU//QLP901i3w
 dPsg+jFImBnTy8EGq3TZZOPC4h/lCtUSqtj/KCm56CDQfZTeOmMyRd5i6d+K5eGS5IigQNS4GaV
 Mdsof0ODsQ5NU5Gif/mff8JTw5rwaXWYFrypaiCKn+pbTddpEbA6SbIeCrOxsw506oo5Zv6l6k6
 0gePuIZgUve5Y24sqhAE5JFn+Rs/ixXfy9GbGlgb+l0JXDbtZpp0R30XDQvQ=
X-Received: by 2002:a05:7023:c9ca:20b0:14a:a6dc:9cbf with SMTP id
 a92af1059eb24-1c9b9c974abmr26463871c88.4.1798603126024; 
 Tue, 29 Dec 2026 19:58:46 -0800 (PST)
Received: from octofox.hsd1.ca.comcast.net
 ([2601:647:4d7e:c9e0:7e96:f111:eed0:93b1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm92819138c88.12.2026.12.29.19.58.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 19:58:45 -0800 (PST)
From: Max Filippov <jcmvbkbc@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 0/5] target/xtensa: verify translator function arguments
Date: Tue, 29 Dec 2026 19:58:11 -0800
Message-ID: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=jcmvbkbc@gmail.com; helo=mail-dl1-x122f.google.com
X-Spam_score_int: 0
X-Spam_score: 0.0
X-Spam_bar: /
X-Spam_report: (0.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_LOCAL_NOVOWEL=0.5, HK_RANDOM_ENVFROM=0.6, HK_RANDOM_FROM=0.999,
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Functions used to generate IR code for xtensa opcodes silently assume
that core configuration provides all expected arguments. This is not
necessarily true because they come from an independent source. An
example of mismatch is provided by the `rer` and `wer` opcodes that have
no operands in non-SMP LX3 and LX4 configurations, but have two operands
in later releases and in SMP-capable configurations.
Record arguments expected by the translator functions in opcode
descriptions, verify that the configuration provides enough and use a
translation function that issues a diagnostic message and throws an
exception otherwise.
Split this change into two parts, one minimal that only covers known
issues with `rer` and `wer` and may be backported, and one for every
other opcode.

Max Filippov (5):
  target/xtensa: fix boolean register use in translate_compare_*
  target/xtensa: constify XtensaOpcodeOps
  target/xtensa: add prototype to the XtensaOpcodeOps
  target/xtensa: add prototypes for all defined opcodes
  tests/tcg/xtensa: add test for external registers

 target/xtensa/cpu.h                   |   8 +-
 target/xtensa/helper.c                |  30 +-
 target/xtensa/translate.c             | 636 +++++++++++++++++++++++++-
 tests/tcg/xtensa/meson.build          |   1 +
 tests/tcg/xtensa/test_external_regs.S |  34 ++
 5 files changed, 699 insertions(+), 10 deletions(-)
 create mode 100644 tests/tcg/xtensa/test_external_regs.S

-- 
2.47.3


