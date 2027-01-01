Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9C9606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 04:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vtazdAaH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjTqy-0001X6-53; Thu, 31 Dec 2026 23:02:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjTqw-0001WY-Gj
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 23:02:54 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjTqv-0004Du-09
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 23:02:54 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso9365503eec.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 20:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798776171; x=1799380971; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vm+orVPmDqJxPViX04AG1Jw3x2sCH+Mzgo8fPyl4SPI=;
 b=vtazdAaHVanpb6OjnhBrlRFWAOc2ysRNsVbyjVSYaK1zKbs54BN/J5TC6uQli8FmrQ
 w31VqbO01r0MfjSkII4SqmBR/oPX0k1Fz79AuZjRDC07fq2X6mCjZAVVnHze+cOWCw1K
 k2Y0Gkgv0LsB4+DAQ6etwDIhBXVT9F+fH9/NJA/ajFN/uvMHRnGRvO8RK3QwOgwKkluL
 tsNDP9jjX1GNNQ5HQkEP0fnzQ5knrJnjTb7x5xH5D5FMc7ctZiOKKdXe24EC4D/nmnQl
 N21ctAPGhtrNQg+X7Hj2LvlBdhzwwh4yg/5hxm5gnnt1XpxE/IYnBO+JSN9pQK+c/JBE
 9ulA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798776171; x=1799380971;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vm+orVPmDqJxPViX04AG1Jw3x2sCH+Mzgo8fPyl4SPI=;
 b=LupfMTIb80VisnTdUm7rqsu4V0XezE1tLCfp0NNE2Zvckv461Dm+sxGWkPG3CsbgRQ
 +xFZUCs0hpdMDNon3EbUaGSN3eF9SWNJ7E6uAjl1nir5y61MxfKPvH//pZp+IO+i0tAo
 M02yZUUTMpy4jhP5MS+yD8DYo/YOGsctvjlL+gHJIheWeFmK6zLE9moZE+JlCyUuhfv4
 903Bg4u5TZkgb9CcpdqRIuQPa7w4pH5Ewyo1rVbhIpX8Nx0gnvfih+kBEOVvzWu9RQoK
 ABHHgs4Zcc/RE9Vi5ys8A/kCWwIHsjOH0yqoDuPET6CzVrRxXSBo0DERvC8aI7eHpDRR
 Wzlg==
X-Gm-Message-State: AB4q+uExH4zBmOssZjrO5N7gfdH8w1+B6aa0ekgAFKvTxNDyji9pLhQ6
 BtjeGwNRkC7DAsWfm6pxZoyfP7lUzufUFBtMRsWoV+BfvrQaq9G3Udfk++WcK1dQhZ35wg8t3xt
 7tz5Pt0U=
X-Gm-Gg: AZFdTZcP8XddtSoy8ZbKi0F0xDmFx7Zc66XkoEYKMSUkodKrfHgsD6i5M1nEA4HshfU
 XMrUs2xDY47lHDfG9ImcCYtT9oP6d4sfP+CpwLagnHfsfTFo+25+bPuT921fJdw8oSXL3pyhfTY
 kPVlbs3AAe58uMkM12Rfq9DK7L34hu1ESwkmo+VGChbzn8chYzLNET6ZmX0UF/tBvG2chIyCG1e
 coL1PkSsEwoQIVQM4lAkNoDWgL9jyzI2C6bS+T8mQ57xTV1diXiJAYTE9trVVdkJayeDkQ3JfKd
 1tffpOHHptJt1ZlkyN9fik+Jkv6JvQcycWFA/2hAkCssDWA7IgF+PMQNEdC3YcxjC7ZfSI1W2i0
 ZHWoN2euNNEAvhaog44h2gDwfw23jbrM/ho4+zv8EnpmEtLaAqEbUzFm9kr5INt9456Rj323xjO
 Ley6YdQKYdtqsCE/4LqHzZ6dKuf1dc3q5q4wIvyTiWwYA5nmLzTM08W3hZ47sRHce4OltSBvREM
 XLRhwmKLKCb+HhORrQ4LC4Vzj7KmtSvoq+U4X6vkZDB7Mvx9uG+uYl0FA18seuGLl8TtRdEtU62
 67xg8woF5Ki7r8FXSBz8nvPwCkh2WfdyyC7874im/K/E2yMfRI77aeM=
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id
 5a478bee46e88-38d15778dfamr38469002eec.12.1798776170991; 
 Thu, 31 Dec 2026 20:02:50 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm103192016eec.15.2026.12.31.20.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 20:02:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Fix GPT_NonSecureOnly test
Date: Fri,  1 Jan 2027 15:02:45 +1100
Message-ID: <20270101040245.948246-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The complex return value is incorrect, as it fails to fill in
the ARMMMUFaultInfo when returning false.

Cc: qemu-stable@nongnu.org
Fixes: ee45f4b4e9e ("target/arm: Implement GPT_NonSecureOnly")
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/ptw.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index df6fb6ec58..868b12d5b6 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -622,11 +622,14 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
         break;
     case 0b1101: /* non-secure only */
         /* aa64_rme_gpc2 was checked in gpccr_write */
-        if (FIELD_EX64(gpccr, GPCCR, NSO)) {
-            return (pspace == ARMSS_NonSecure &&
-                    (ss == ARMSS_NonSecure || ss == ARMSS_Root));
+        if (!FIELD_EX64(gpccr, GPCCR, NSO)) {
+            goto fault_walk;
         }
-        goto fault_walk;
+        if (pspace == ARMSS_NonSecure &&
+            (ss == ARMSS_NonSecure || ss == ARMSS_Root)) {
+            return true;
+        }
+        break;
     default:
         goto fault_walk; /* reserved */
     }
-- 
2.53.0


