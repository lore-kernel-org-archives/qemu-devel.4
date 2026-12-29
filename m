Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC266606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dayx9fER
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xihaC-0001bL-GN; Tue, 29 Dec 2026 19:30:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xiglA-0005MZ-S0
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 18:37:40 -0500
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xigl8-00060V-8d
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 18:37:40 -0500
Received: by mail-qt1-x836.google.com with SMTP id
 d75a77b69052e-55fd7f75ff2so69528981cf.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 15:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798587457; x=1799192257; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BDViZDGuRAuVeBAt/0kkkRqspYi1fSiG3nIhFp2GWS0=;
 b=Dayx9fERyVyJPWHjkpQHJYW+xueSMJfujOvc4UucQ68t4Fy7QDo2tMm2VXANuQcVWD
 aYzqBVH1pyw4EtFsiVzjpH6DskLBgXsjBAM1p0xK9d9hxaUIMi2dqzMPU/J6K0UAC/It
 6rW1JSAnny14z76cx5/e/6GMtF7d0zLz0TNN/d3B20KJdxVxO3ukKF4h2g1832Cyayw3
 3LsgX9j0oz25/5WNNYT6fCHPm9/+dNTZlc81Do/zVtqXo8JoEHnqTYzKgUZmO23atji9
 OjygoS+1nZ0qJo7465jzbHfKnRx6wTtXetO9XhX1Tamvht7HAxLvWtRAFVWMigccoeaM
 I1Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798587457; x=1799192257;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BDViZDGuRAuVeBAt/0kkkRqspYi1fSiG3nIhFp2GWS0=;
 b=GXVsW8iGAcuzhIDFzOu92Oz7nlyrzS2dct+++o0tPiET29O5m6THOP23vmf+XzGJ+a
 3ixWfkyjr2e5K1xmQEoZcjNuyJHx2CkC4PW8PDpJoKPTCt2jf9GKYOCF4dw+3yfR53iC
 xEDs+ZK/KMFEDPivduy5cL/tQ+8NyS/j7sNOav9ePEkos8KAfrZ4EUNRJilM+POiD8Ll
 YKviej+e8FkIahSoY+XafFoaExQozE2YRjkB5k0+PSxXYzstu9oK7Kp8zG9WbDhYGibz
 6aLAJOfKQNxtoUp0jQJxC2dENy0qofUeCUdpfMv+GtHpHxAtFwtpVGz3yT2PrHxd3gws
 kGxw==
X-Gm-Message-State: AB4q+uFrnVwx8fhqZpL/cG88j1UO7cDJRGDQgc4MVCpIt1ePQGP8naoB
 EvjWaEpnZcI2HcW2K6wY8ICeKsMPqa7tEZdWx6J4NgAxtKobzC/I5xOR3KSLDxVZbqY=
X-Gm-Gg: AZFdTZfsFWfjVtk39WBVltDM2faK7QL6MRE/U0jafnMmcD0jlx8kN/D+QD/G3PYCCEj
 xpk0Cpglrhfpfat7ki2uI2M7pIPximXapN6Hw0YmjX6xYg+wHowcV/n0ObB9TFk0hjDfUDkOiii
 t2WnM3Kd29zT1AorrqxqQMxexepcanK0oCp9mGSk81XXp73LjcAGUJV33KIcm1sXg6Kacv0IkUr
 7kjp816lISNB1gI58X6bGWQUBcVsrF6aWaq9m2gdgycqgA596FsqY2A2hEl5iTXcvVIQGTriKQo
 mm3EBImirWNNeN7qV9NpP1ZpAs2uy06wHkvJ1ep9ZaNOhalhemkAJnEph2+AkZFtkxv0Wp6ebhY
 03fRXgXFCu9b/YCs0jL6UZtk1xht6mCn+YTlTd9ZWTTAx/jhpAz7Xp/gGHIsuWG8lWW6xg/72vD
 GO0uk3amHqOkeiJRW01ebO9y2F833uKYgG3zNGhQkruSsSBtS7wf32XiHig7K3wKAd9zuvPo8FQ
 p2fBJKnAbd9B/9MPKmr7/J7omuJ7+O0qCIMpV2eYiQ2RCQL+YQqzIZZ+ewvEGxBFVzIFuNKIStN
 q8r6+NIiWONkJwAhbR6jpWhJih14YQ/DqsuVt2Ph5TaudhujkujTssoy++uo/60XDp2Rspy1+2W
 LVJzPycbDImbmX/F8zl8cQP+GzgRAnhAUxHSbR1AnzgAgxHJIJDVXawo8gpmwxQviMmsRGMdK2b
 LCrQ==
X-Received: by 2002:ac8:5756:0:b0:55d:8486:8fba with SMTP id
 d75a77b69052e-5608f43f11fmr380109491cf.21.1798587456637; 
 Tue, 29 Dec 2026 15:37:36 -0800 (PST)
Received: from garret-gcp.us-east4-c.c.peppy-appliance-482116-q3.internal
 (99.74.48.34.bc.googleusercontent.com. [34.48.74.99])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a698462sm265122361cf.29.2026.12.29.15.37.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:37:36 -0800 (PST)
From: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
Subject: [PATCH 0/2] target/riscv: Fix VS timer handling in henvcfgh on RV32
Date: Tue, 29 Dec 2026 23:37:11 +0000
Message-ID: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=zhengxiuyuan3@gmail.com; helo=mail-qt1-x836.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.6,
 HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 19:30:22 -0500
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes an issue with VS-mode timer interrupts on RV32.

When vstimecmp is already expired, setting henvcfgh.STCE fails to
raise mip.VSTIP until vstimecmp is written again.

The first patch corrects the STCE enable check in write_henvcfgh().
The second patch adds a regression test covering both enabling and
disabling the VS-mode timer.

Testing:
- Reproduced the issue on RV32 using the original reproducer.
- Verified the expected behavior on both RV32 and RV64.
- All 52 local RISC-V TCG tests passed.
- All 9 RV32 TCG tests passed on GitLab CI.

 target/riscv/tcg/csr.c                 |  2 +-
 tests/tcg/riscv32/system/meson.build   |  5 +++
 tests/tcg/riscv32/test-henvcfgh-stce.S | 45 ++++++++++++++++++++++++++
 3 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv32/test-henvcfgh-stce.S


base-commit: a8576ec53c3204c6335270e7b71270da272bf56a

