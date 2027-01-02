Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFAE606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G57JcOP5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvag-0002wO-Lj; Sat, 02 Jan 2027 04:39:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZe-0000Ml-6c
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:56 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZb-0006Hl-F4
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:52 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so21710839eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882730; x=1799487530;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i97rutyo60Vpp9+3J/ZL/9x+xRfFmy63jWKYdQtM9nE=;
 b=G57JcOP5aC7XgBKbmEJXj2B1VLHZDi1WJjxXWqEa8p98I0NpdQhxRhDeW5sXDAVyli
 YESHWuDVChxmeVPmTuO/XY6Y7/pREaaCvDMZwuTvk7a6fAmCQsTV3C7/0WrIqZo0NPdx
 DX1/r1Q44ues3thsI9pxT0GOQ8S4ZhBkSrBeEfhpKmHS5oYXSWud5W33DN3Nr19obSRq
 7EwNUYNqbnhJ60a1rdZKFRDOJWpvFNEdrI5OuyZAEypBbvUq7WOLOSXd+6f+yQhmuYos
 Dpy2l18Y3zNS883ZYnqRMJ0k9mPELvA3QNiEdDXreSAoxvgfWSpwv3x2Z9KuPc887bbX
 eRrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882730; x=1799487530;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i97rutyo60Vpp9+3J/ZL/9x+xRfFmy63jWKYdQtM9nE=;
 b=W8FFXUnJdzE+i9zZObAEkN/yTnPBjtYmSXwcIMHw6VsA2XwInYKrBiiIvLL6eSx/up
 JuI7qyPxNVQj3gCTOkcYFl0C3YhH4fzSZfX5fEFlAvV3PzmluTbN7VvT53UGL8h6pW0C
 B8DECQfaAHe7bIxw/63Dsn02/7GzbQ+IxprLhNLoH+M2PVCb5wpwJ4vzXzVPZ/g3J6l4
 UBv1vGqsbl1UNK64hIJep6+y9g/fDRiZfqVSXh2ITaarBfJC2c1FM7kEBqVOMEMqzzA5
 r/kgOkinzQ7o8swhwJkj+7xX9x4KutXCG2kt0CHQKMR0HyLHjIlhqlpXd2sespKMrt4J
 8zKQ==
X-Gm-Message-State: AB4q+uFOZe/S+epyazLOpyb7XgLBQETpBk2wDWihc9Jz90rsfEzOLfeQ
 uub8SI00FHzjL2q6EbJmZxRTlUjmJ7RUNqV9tJwGueDYijpJdoJVNlo2jHr7AyZ2ZscbyuC4wAp
 d7n5/h4o=
X-Gm-Gg: AZFdTZfPKj1RHjhFaVHHlpzKFkVyzKpmCQNsRdgV1h5ALKHCYLDsN4EFIfyuEr880Yh
 kH/PXei7rHDJrBpG/EIuBg/fpJliOaGgwSVpS1yymwypLnNCurfsw+ewZ0anFAp1v+s7vo7XpU7
 LTPfCRw//pFuoiXJMubSKdCXrpPRmzTCYwleo45uq5GjXrgQzgD7k6gLEc0nphYKCeYKTnxOAs/
 Ow4b0QzrFYQ2El6nl8LfnUDlu60fqxFxjXxFXyYBf6zERxwOmEmfvDP3LIMxwQBF9jXrU4Z77sf
 COkqbNM3E1uJQW306IfplnXCWiwxoEwRDdTGsLp0owR3YbpcRKiVSQ05d7GG68b/uECZkQXhdSl
 3C/YjY7pozNGi7lvHo1i2e1On7rj9MU3+LFyWBKiE7g2tpC3bCVckO9dBKBrQ9bn6srhO7Yb8zt
 Uxvzd2OrA8/RRzlJy/G+U4dH7jvojCPaVeRavKRIIPg5Lw+Aes9fL+31z0jorHBX2eFGTngFRIF
 87rCMJo3OAwgFIhV2e6yzPI5cpXj+UrJKukYKtZKcgYLGjvXlBVh8/f4qNEebqVYS92QA3UzG67
 X+4OCqRq4A7VbqoCme+NsF8SFfMhNEwQzcmbGXAlSTyc1LWm9r/nxQw=
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id
 5a478bee46e88-38b278cfbf5mr49819959eec.13.1798882729846; 
 Sat, 02 Jan 2027 01:38:49 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:49 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
	qemu-stable@nongnu.org
Subject: [PATCH v4 75/88] target/arm: Fix GPT_NonSecureOnly test
Date: Sat,  2 Jan 2027 20:32:46 +1100
Message-ID: <20270102093259.2313570-76-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

The complex return value is incorrect, as it fails to fill in
the ARMMMUFaultInfo when returning false.

Cc: qemu-stable@nongnu.org
Fixes: ee45f4b4e9e ("target/arm: Implement GPT_NonSecureOnly")
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/ptw.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 2ce85655a3..00d1e85d91 100644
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
+            goto fault_walk; /* reserved */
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


