Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C23D606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oht7X3h4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcKK-0008Ub-N4; Sat, 26 Dec 2026 19:41:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJy-0006bX-Ev
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:07 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJw-0007of-Rd
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:06 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38aa42d64daso7095230eec.0
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 15:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798328223; x=1798933023; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HTFeH1cSOrZVYWA3MvBRtQJmzJFqvJTzt/AtyHgLU2s=;
 b=oht7X3h4uftSw1Lo23zGHhstKQKbqOCqcRGntDw+Dsfd+FsKa58uHvsUrtQmjX3yfj
 BHDMiDgpd2tqqWFtTKyZUkQGCbOzQz4VE73ckY4OO010fu0WJGi2PiDI17XPMsdQud3F
 lZoOZb7UBNQ84h31aAJcopJLXu9uohg+6fEDk6qxUtuEE/rUctGV+3LX99OCU9ZVktMH
 XD29++VAolTwTLKB9/IBgNfcjlw9RppdVA9p10hZeTx+JIEQF2McjJwfSlFvzbs6MS5Z
 XRAL+QWRNfEPjbBeT9JzhWuCLYBgOM6RuWgKUNw3Q3U9F53bibkcUT/otV7S3PtzwaBy
 jnVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328223; x=1798933023;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HTFeH1cSOrZVYWA3MvBRtQJmzJFqvJTzt/AtyHgLU2s=;
 b=Nwt99rlvgpkH4taxQglfXcdr+JCYFQhDVjHFSYHkJvPZmyBCGwbHtYs6dt2MAJqfq9
 QHpikwcj8bth0YkJ3nAhkOvdi08o2acVXVvi+6RAWAg4JNDQuXzeFe4AzxSUCBOTE2rr
 lPuHvTQntmtfJ7/z0uWqnXV3L5cQEgF85LEPcfuqlZ6eZc7WCZErnIbaFfaC6ucv5GLT
 20FPeXgKVX6tkeXKJAZRSjKaZWZIo1P1jAWWJ3tIYn0EVq5yloSP5Sdnujto53eB27+A
 s/GzCvezDZLlUXuwKaOV3620kkCKuxjJaPH0itkXUtdNwrcX68TSkljyb5C4pyq81ghw
 nKYw==
X-Gm-Message-State: AB4q+uFg9ma5GXIWIg89rYk6C145A2IKWpNED8eBeoaibvP47EXZIyeS
 ppRJRWmdKZeybwU3zLKSh/3Qtf2RSVi1IKj1hD5R4Tcrj81UWZpNa7UEm0zmDIWP
X-Gm-Gg: AZFdTZduLQb5m5e3Hmtjr+lZPYPpW9C79UOsuP5dIVDO1kC04sJlv7baM6iuRkb1h7O
 6cxKcURUbRzqyATOImwaj+HxcbtkMatC7LG/+iAerFVEyb/FNxMqw/KsM/1MMJJa9RXUdkvFkFT
 5pRhP1wqcKnLJ/phJtvPR1goqu8mL4IDES0bESS+fQsuTyMj8AMALMXzDc2Lc/n17ogEp2UBr77
 SSPTUETCPitCBRITZupKOkTyE5KUOOqeAozxJW1APNw0oj+9/718Wxy57zpWKXX/S/gb+JXqR2Z
 V1zlf9Ojku+i0G/fHa7kdg1KVSIEZ3/MFsXdz0NKbq+QotR3z2Il8cH00kBqQEJfmdAAF2mvIsq
 ZPoOdMyILbLmhuVBgIR//ccwTbKyk2hEh3S0PzCHvoYbgpjCYWdtGSEhfAGeCI4IdWJLrSrua5J
 DF+tGrZWsI5MJu/gIYWfSOt0rdA8Atgnj11fZbz+65HGSrD8/QQZGbdP+gGGyz5pKjaxbhoJqRX
 hM8uMwDQa//D/O86/uiKQyZON+RtWWXNXjuoRCUsWbgfEBprFwK2F9iWqV19avwdOgPFkcrTk4o
 YcZ2lF/FG8mL3dK8ci7tKTDi4FlBoJw4qil1T6aV37cBT2FLfg934sFdIEXq7GI3idf3OyhjARk
 FyHBaurjNhfDm4ZoV5XXacz2iXex0b+KZzbM=
X-Received: by 2002:a05:693c:a78e:10b0:38d:4026:f22 with SMTP id
 5a478bee46e88-38d40261122mr2846218eec.11.1798328223247; 
 Sat, 26 Dec 2026 15:37:03 -0800 (PST)
Received: from localhost.localdomain ([47.154.24.103])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm50989921eec.3.2026.12.26.15.37.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 15:37:03 -0800 (PST)
From: Baptiste Coudurier <baptiste.coudurier@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Baptiste Coudurier <baptiste.coudurier@gmail.com>
Subject: [PATCH 4/6] target/mips: Fix Loongson EXT GSLWXC1/GSLDXC1 loads into
 $f0
Date: Sat, 26 Dec 2026 15:35:55 -0800
Message-ID: <20261226233558.17282-5-baptiste.coudurier@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
References: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=baptiste.coudurier@gmail.com; helo=mail-dy1-x1335.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rt is an FPU register here, so rt == 0 is $f0 and not a prefetch.
The load was dropped and $f0 kept its previous value.

Fixes: 90e22a57af97 ("target/mips: Add loongson-ext lsdc2 group of instructions")
AI-used-for: code
Signed-off-by: Baptiste Coudurier <baptiste.coudurier@gmail.com>
---
 target/mips/tcg/translate.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/target/mips/tcg/translate.c b/target/mips/tcg/translate.c
index bbcccbbb46..fe7ddc0aaf 100644
--- a/target/mips/tcg/translate.c
+++ b/target/mips/tcg/translate.c
@@ -4160,10 +4160,6 @@ static void gen_loongson_lsdc2(DisasContext *ctx, int rt,
     case OPC_GSLDXC1:
 #endif
         check_cp1_enabled(ctx);
-        /* prefetch, implement as NOP */
-        if (rt == 0) {
-            return;
-        }
         break;
     case OPC_GSSWXC1:
 #if defined(TARGET_MIPS64)
-- 
2.54.0 (Apple Git-157)


