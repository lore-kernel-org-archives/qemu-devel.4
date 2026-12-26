Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8480606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CuzPw5cf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcKP-0008VA-VC; Sat, 26 Dec 2026 19:41:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJw-0006bI-SD
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:05 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJv-0007d4-7J
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:04 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38adbe81e8dso5296644eec.1
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 15:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798328221; x=1798933021; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RuUyacOy0BETODEhVYZQ3oyA+l8BebxO08LqdoVemzI=;
 b=CuzPw5cfUABbi/oyM/HR665B7dsK8E4kUCMcgQqyPgikUt/UNad8WY51fB54J4/oYO
 5wQ9bFiLf2eMZ1BGsm33JTZSdnnZVP6mr2srFPiTP+xrNBAILLtfMDqO7cXbmRuu5wK7
 v8kIPpERwypvMgMV2wHgxPZqtI5EK8Jz3X4zCtrhUBq8EQMe6019vmwQpxTQWTp1Bj3o
 xPNtYW6PRVVpy38m6w5CB5B1YZhKQxRibID3xsUFe5E+XiC/5eetMlF7l8afHL7nh150
 UdnhquXyCt1zvXZvbBJ1+yy2h93gNUoo7Z55HMm8UNCZfu7+4K9+wY8lM+zSxuFaEosp
 jHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328221; x=1798933021;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RuUyacOy0BETODEhVYZQ3oyA+l8BebxO08LqdoVemzI=;
 b=DCAfH87SUSBXy259+0HfDRiZZ0JzGVl9773rV9tDKzTZijSyAtTeTrUJTnJzzq3A6g
 ZLn5QYRJQjnAbpgnfDbbkcSfZQ//7F7Jf3NDlHgLE2oUKL9bjbOVLFcdTeKBBzbgQTSO
 WEkWQyWkwSR5UJs+o3lbnghAXElzvw3QX0Pa5vGw+nYrsuU7JrEBLICdu+mgZMs1JUFw
 y/GcbIFgVdgoeDcG6Gm8rrqK9w0EnNDNNvTTGmib26Texe+Czb/ti3kW0W3PUQyiu6qx
 sIpRPRdws/G7uL0CQXMBAKZv6WqW/7uI7DeI5X08trRfpgf6VBwwVt4Hcv0Xb+HNDo+2
 4rtw==
X-Gm-Message-State: AB4q+uHMzMM5oOdqkSnN9ip5Z8mvMgtQp/if1n9Q8S2d0dLoLkHoZRx+
 O5FiM9pGshnuzBJFXPFGTy04WV+B/LhNvhSLCaCQDm45i/4qhgtYtTzZBu7/GXSG
X-Gm-Gg: AZFdTZeCVWU0YfBpqA0LzuJWm3j/JxUHsNdPN2dT89gpgVfHp8K57p3MNTLNgB8wF4q
 XL1uXI/e1I8tjhZiYhEBojZVzaILSY5J3KQjjsUPVXjLRX6HrS6PcflwPxPLc2GQzojMblufA5R
 LpdaT2GkhEgoP58t0tvXFE6Pk3piIuuAy7cm0B1Gof6+eMVFpU2ls3NOlZkkXu4CfLCkggbRZR0
 mCBwrylXqeNhJ9eC2L02zv+R+/7cw/lQGTwgCofhMda1vLYvW6yj5ShJGdDMZr/mPnZ4mCQS+Sr
 9dI/ByTwYOz2+u0bkwVzJBrTUbODQqT5g1PUnPbNZQ17az1Piy4OPRtNrjiw9m3BljHoijAa6I8
 FSuCK3RWtzG/dwYxWbceFeoW7x2I0pM7oIVGb6aFPdluU4Igw5mfNrUwfEIosyRj7rWH84iAQ8e
 2hqMut4A2epAPesARPoqEszSo0+qR6TXduRdOuvRx+0L/4fi5+X5MPVhPNjajW1xZQN15DjgYm5
 Y1XFbuRCu4n3MhKEmkXDPzjvhfrF9GbW5wgTRci3OcB6CHI8mP5WU67MEpPhNwBi82mXBJ0nXRE
 kapOdd4OVkQTrJW+qiQnOWEpWyx/4cIKTonLck+5cF8lgZ5FXUwfDxgxDpiiD2CKM0z0nv4oSHx
 TF9QyPww6hWYq
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id
 5a478bee46e88-38b277e6468mr25572785eec.14.1798328220920; 
 Sat, 26 Dec 2026 15:37:00 -0800 (PST)
Received: from localhost.localdomain ([47.154.24.103])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm50989921eec.3.2026.12.26.15.37.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 15:37:00 -0800 (PST)
From: Baptiste Coudurier <baptiste.coudurier@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Baptiste Coudurier <baptiste.coudurier@gmail.com>
Subject: [PATCH 0/6] target/mips: Loongson MMI and EXT fixes
Date: Sat, 26 Dec 2026 15:35:51 -0800
Message-ID: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=baptiste.coudurier@gmail.com; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 19:41:27 -0500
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These fix five Loongson emulation bugs, found running FFmpeg's checkasm
for its MMI code with qemu-mips64el. With them the h264dsp and
h264chroma MMI tests pass.

Patch 1 overlaps with the PACKUSHB patch from fxlin0261:
https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg01483.html
It fixes the SATUB/SATUH macros instead, so PSUBUSB and PSUBUSH are
fixed too.

The MMI instructions are described in the Loongson 2F user guide,
appendix C. Patches 4 and 5 are in the Loongson EXT indexed loads and
stores. The last patch adds a TCG test for all of them.

Baptiste Coudurier (6):
  target/mips: Fix Loongson MMI unsigned saturation of negative values
  target/mips: Fix Loongson MMI PMAXUB/PMINUB upper four bytes
  target/mips: Fix Loongson MMI PCMPGTB/PCMPGTH/PCMPGTW signedness
  target/mips: Fix Loongson EXT GSLWXC1/GSLDXC1 loads into $f0
  target/mips: Fix Loongson EXT indexed accesses with $zero as index
  tests/tcg/mips64el: Test Loongson MMI and EXT instructions

 target/mips/tcg/lmmi_helper.c       |  14 ++--
 target/mips/tcg/translate.c         |  24 +-----
 tests/tcg/mips64el/loongson-insns.c | 116 ++++++++++++++++++++++++++++
 tests/tcg/mips64el/meson.build      |  12 ++-
 4 files changed, 137 insertions(+), 29 deletions(-)
 create mode 100644 tests/tcg/mips64el/loongson-insns.c

-- 
2.54.0 (Apple Git-157)


